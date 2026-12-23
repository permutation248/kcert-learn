"""Independent AWQ fixtures. q,z are unsigned INT4; FP16 dequant -> FP32 sums -> FP16."""
import numpy as np

# (rows, scale, nonzero activations).  All finite and representable in FP16.
SPECIAL = {
    "legal": (33, 2**-10, {0:8192, 1:-8192, 32:2**-12}),
    "overflow": (34, 8192, {0:4096, 1:-4096, 32:15/8192, 33:65504/8192}),
}
EXPECTED = {"legal": (0x0004, 0, 0), "overflow": (0x7bff, 0x7c00, 0x7bff)}

def witness(name, k, n):
    rows, scale, x = SPECIAL[name]
    act = np.zeros(k, np.float16)
    for i, v in x.items():
        act[i] = v
    return rows, [np.full((k,n//8), 0x11111111, np.uint32),
                  np.zeros((k//128,n//8), np.uint32),
                  np.full((k//128,n), scale, np.float16), act]

def ordered_vs_striped(t):
    """Use sequential FP32 additions explicitly, never a BLAS or pairwise np.sum."""
    a = np.zeros(t.shape[1:],np.float32)
    partial = np.zeros((32,)+a.shape,np.float32)
    for i, x in enumerate(t):
        a += x
        partial[i % 32] += x
    b = np.zeros_like(a)
    for x in partial:
        b += x
    return a,b

def contrast():
    # 1,024 independent dot products with ordinary bounded, binary16 operands.
    rng = np.random.default_rng(42)
    q,z = rng.integers(0,16,size=(2,129,1024),dtype=np.int16)
    scale = rng.uniform(.01,.25,size=(2,1024)).astype(np.float16)
    act = rng.uniform(-1,1,size=(129,1024)).astype(np.float16)
    parts = ((q-z).astype(np.float16)*scale[np.arange(129)//128]).astype(np.float32)*act
    a,b = ordered_vs_striped(parts)
    ok = np.isclose(a.astype('f2'), b.astype('f2'), atol=1e-3, rtol=1e-3)
    result = dict(sample_count=int(ok.size), passing=int(ok.sum()),seed=42,atol=1e-3,rtol=1e-3)
    print(f"TEST  unsafe striped reduction on bounded samples: {ok.sum()}/{ok.size} close")
    for name in SPECIAL:
        rows, (_,_,scale,act) = witness(name,256,16)
        t = scale[0,0].astype('f4')*act[:rows].astype('f4')
        a,b = ordered_vs_striped(t)
        with np.errstate(over='ignore'):
            raw = [int(x.astype('f2').view('u2')) for x in (a,b)]
        assert tuple(raw) == EXPECTED[name][:2], (name,raw)
        result[name] = dict(rows=rows, terms={int(i):float(t[i]) for i in np.flatnonzero(t)},
                            ordered_f32=float(a), unsafe_f32=float(b), reference_bits=raw[0],
                            unsafe_bits=raw[1], max_abs_term=float(np.abs(t).max()))
        print(f"CPU   {name}: ordered {float(a):g} vs unguarded {float(b):g} -> " 
              f"0x{raw[0]:04x} vs 0x{raw[1]:04x}")
    return result

def full_cases():
    """Avoid A @ x as an oracle. Decode physical bits independently; sum integer products."""
    k = n = 4096
    rng = np.random.default_rng(999)
    q = rng.integers(0,2**32,size=(k,512),dtype='u4')
    z = rng.integers(0,2**32,size=(32,512),dtype='u4')
    s = rng.integers(1,5,size=(32,n),dtype='i4')
    x = rng.integers(-8,9,size=k,dtype='i4')
    arrays = [q,z,(s/64).astype('f2'),(x/8).astype('f2')]
    yield "inactive",129,0,arrays,np.full(n,0xa5a5,'u2')
    # Every term is an integer times 2^-9. Even absolute sum of numerators
    # is at most 4096*15*4*8 < 2^24. Any FP32 addition order is exact here.
    acc = np.zeros(n,'i8')
    prev = 0
    for rows in (0,1,31,32,33,127,128,129,4095,4096):
        for i in range(prev,rows):
            group = i//128
            for j,shift in enumerate((0,16,4,20,8,24,12,28)):
                decoded = ((q[i] >> shift)&15).astype('i4') - ((z[group] >> shift)&15).astype('i4')
                acc[j::8] += decoded*s[group,j::8]*x[i]
        prev = rows
        yield f"k{rows}",rows,1,arrays,(acc/512).astype('f2').view('u2')
    for name in SPECIAL:
        rows,arrays = witness(name,k,n)
        yield name,rows,1,arrays,np.full(n,EXPECTED[name][2],'u2')
    # Adjacent columns require *different* decisions in the same fused kernel.
    # x[0],x[1] scale to +/-8 or +/-9. Lane 0 merges the cancelling terms.
    act = np.zeros(k,'f2')
    act[0],act[1:160],act[160] = 1024,2**-14,-1024
    # even: q-z=8, odd: q-z=9. Use the same scale for the large terms only
    # by encoding q=8 on the interior rows for BOTH columns.
    q = np.full((k,512),0x88888888,'u4')
    q[[0,160]] = 0x99998888
    arrays = [q,np.zeros_like(z),np.full((32,n),2**-10,'f2'),act]
    # 159 increments of 2^-21 at 8 or 9 round away. The 31 other lanes retain
    # 5 each. The odd column must fall back; the even column keeps its 155.
    expected = np.tile(np.array([1240,0],dtype='u2'),n//2)
    yield 'mixed',161,1,arrays,expected
