"""Replay AWQ schedules, collect rejections, and optionally run validated builds."""
from pathlib import Path
from time import perf_counter
import hashlib
import json
import os
import re
import runpy
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(HERE),str(ROOT)]
from kcert import Session, Rejected
from kcert.launch import CompiledPipeline, check_caller_contract
from bench.quant.awq_gemv.suite import make_caller
from runtime.numerics.dot_contract import result_admitted
from cases import contrast, witness, EXPECTED

BASE = ROOT / 'bench/quant/awq_gemv/kcert/a100'
FULL = BASE / 'full_4096x4096'
P = runpy.run_path(str(FULL/'pipeline.py'))
SRC = (FULL/'source.mlir').read_bytes()
CONTRACT = json.loads((FULL/'contract.json').read_bytes())
OUT = Path.cwd()
STAGE = 'awq_gemv'
POLICY = 'fp16-rounded-dot/v1'
DEVICE = 'awq-lab'
def put(path,data):
    path.write_text(json.dumps(data,ensure_ascii=False,indent=2,allow_nan=False)+'\n')

def sha(raw):
    return hashlib.sha256(raw).hexdigest()

def reject(key, op, codes):
    try:
        op()
    except Rejected as err:
        assert err.code in codes, (key,err.code,str(err))
        print(f"REJECT {key}: {err.code} / {str(err)[:110]}")
        return dict(code=err.code,detail=str(err)[:500])
    raise AssertionError('Unexpected acceptance: '+key)

def concrete(name):
    """Use the extracted interpreter on the same arithmetic with smaller capacity."""
    m = runpy.run_path(str(BASE/'f16_rounded_dot'/'pipeline.py'))['run'](device=DEVICE)
    n,arrays = witness(name,256,16)
    c = make_caller(n)
    for allocation,arr in zip(c['allocations'],arrays):
        assert len(allocation['bytes']) == arr.nbytes+16
        allocation['bytes'][:-16]=list(arr.tobytes())
    def observed(original):
        obs = m.execute(c,original=original)['allocations']
        for a in obs:
            ident=a['identity']
            inp=c['allocations'][ident]['bytes']
            if ident==4:
                assert a['bytes'][-16:]==inp[-16:]
                raw=bytes(a['bytes'][:-16])
                assert len(raw)==32 and raw==raw[:2]*16
            else:
                assert a['bytes']==inp
        return int.from_bytes(raw[:2],'little')
    ref,actual=observed(True),observed(False)
    r,u,a=EXPECTED[name]
    assert (ref,actual)==(r,a)
    receipt=m.output_budgets(STAGE,c)
    put(OUT/(name+'-budget.json'),receipt)
    slots=receipt['slots']
    assert len(slots)==16 and receipt['policy']==POLICY
    for sl in slots:
        charge,limit=int(sl['contribution_units']),int(sl['selected_limit_units'])
        assert sl['unit_exponent']==-24 and 0<=charge<=limit
        assert result_admitted(ref,actual,charge)
        if name=='overflow':
            assert not result_admitted(ref,u,limit)
        else:
            assert not result_admitted(ref,actual,0)
    print(f"CORE  {name}: ref=0x{ref:04x}, checked=0x{actual:04x}, charge={charge}, limit={limit} (x 2^-24)")
    return dict(rows=n,reference=ref,checked=actual,first_slot=slots[0],slots=len(slots))

class Trace:
    """Record the calls made by the repository's unmodified apply() function."""
    def __init__(self,seed,folder):
        self.states=[seed]
        self.steps=[]
        self.folder=folder
    def lower(self,stage,name,**kw):
        t = perf_counter()
        nxt=self.states[-1].lower(stage,name,**kw)
        ms=(perf_counter()-t)*1000
        assert nxt.generation==len(self.states)
        self.states.append(nxt)
        self.steps.append(dict(name=name,arguments=kw,ms=ms))
        if self.folder:
            print(f"ACCEPT {nxt.generation} {name} {kw.get('integers',[])} {ms:.1f} ms")
            (self.folder/f"{nxt.generation:02}-{name}.mlir").write_bytes(nxt.emit_one(STAGE))
        return self

def seed(src):
    return Session(src,CONTRACT,target=P['TARGET'],allowed_policies=P['ALLOWED_POLICIES'],device=DEVICE)

def build(key,s):
    dest=OUT/key
    dest.mkdir(exist_ok=True)
    recipe=s.recipe()
    put(dest/'recipe.json',recipe)
    emitted=s.emit_one(STAGE)
    replay=Session.replay(SRC,CONTRACT,recipe,device=DEVICE)
    assert replay.candidate_identity==s.candidate_identity and replay.emit_one(STAGE)==emitted
    (dest/'optimized.mlir').write_bytes(emitted)
    receipt=replay.build(dest/'build')
    pipe=CompiledPipeline.from_build(receipt.manifest_path)
    binary=pipe.cubins[STAGE]
    header=subprocess.check_output([os.environ['KCERT_CUOBJDUMP'],'--dump-elf',str(binary)],text=True)
    assert re.search(r'\bsm=80\b',header)
    st=pipe.plan.stages[0]
    evidence={word:emitted.count(word.encode()) for word in ['gpu.barrier','gpu.shuffle','add.rn.f16x2','0x41000000','arith.cmpf']}
    assert evidence['gpu.barrier'] and evidence['0x41000000'] and evidence['arith.cmpf']
    if s.generation>=6:
        assert evidence['add.rn.f16x2']
    print(f"BUILD {key} replay matched, sm_80, grid={st.grid[0]}, block={st.block[0]}")
    return pipe,dict(steps=s.generation,candidate=s.candidate_identity,replay_equal=True,
                     grid=st.grid,block=st.block,instructions=evidence,
                     mlir_sha256=sha(emitted),cubin_sha256=sha(binary.read_bytes()))

def main(mode):
    assert mode in ('cpu','gpu')
    report=dict(version=subprocess.check_output(['git','-C',str(ROOT),'rev-parse','HEAD'],text=True).strip(),
                source_sha256=sha(SRC),policy=POLICY,native=mode=='gpu',simulation=contrast())
    report['interpreter']={name:concrete(name) for name in EXPECTED}
    ir=OUT/'stages'
    ir.mkdir(exist_ok=True)
    (ir/'00-source.mlir').write_bytes(SRC)
    put(ir/'contract.json',CONTRACT)
    s=seed(SRC)
    rejected={}
    def dot(start,pol):
        return start.lower(STAGE,'parallel-half-dot-fp16',at=[13,2,8],integers=[32],policy=pol)
    rejected['exact_only']=reject('exact_only',lambda:dot(s,'exact'),{'pass_rejected'})
    trace=P['apply'](Trace(s,ir))
    assert len(trace.steps)==9
    report['passes']=trace.steps
    rejected['repeat']=reject('repeat',lambda:dot(trace.states[1],POLICY),{'premise_missing'})
    # This is a different source layout. The sixth transformation must not
    # assume its second nibble is still 16 bits away. No bad kernel is launched.
    before=b'%sixteen = arith.constant 16 : index'
    assert SRC.count(before)==1
    changed=SRC.replace(before,b'%sixteen = arith.constant 12 : index')
    (ir/'negative-gap12.mlir').write_bytes(changed)
    bad=Trace(seed(changed),None)
    rejected['gap12']=reject('gap12',lambda:P['apply'](bad),{'premise_missing'})
    assert len(bad.steps)==5 and trace.steps[5]['name']=='integer.pack_int4_decode'
    rejected['gap12']['accepted_prefix']=len(bad.steps)
    # Fan out from exactly the same accepted prefix. 16 would need 2048 threads.
    prefix=trace.states[8]
    def regroup(g):
        return prefix.lower(STAGE,'gpu.coalesce_workgroups',at=[],integers=[g],policy=POLICY)
    rejected['group16']=reject('group16',lambda:regroup(16),{'premise_missing','pass_rejected'})
    variants={'group4':regroup(4),'group8':trace.states[9]}
    assert prefix.generation==8
    pipes,report['builds']={},{}
    for key,candidate in variants.items():
        pipes[key],report['builds'][key]=build(key,candidate)
    plan=pipes['group8'].plan
    for name,buf,sc in [('alias',{3:4096,4:4096},{5:34,6:1}),('too_many_rows',{}, {5:4097,6:1})]:
        rejected[name]=reject(name,lambda:check_caller_contract(plan,buf,sc),{'caller_contract_violation'})
    report['rejections']=rejected
    if mode=='gpu':
        import native
        report['gpu']=native.run(pipes)
        put(OUT/'selected.json',variants[report['gpu']['best']].recipe())
    put(OUT/'result.tmp',report)
    (OUT/'result.tmp').replace(OUT/'result.json')
    print(f"PASS  AWQ 4096x4096: 9 passes, {len(rejected)} rejections, {len(pipes)} replays + CUBINs, native={mode=='gpu'}")
    print(OUT/'result.json')

if __name__=='__main__':
    main(sys.argv[1])
