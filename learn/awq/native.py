"""Launch only compiler-accepted CUBINs. All pointers are owned by this process."""
import ctypes as ct
import hashlib
import os
import statistics
import numpy as np
from runtime.launch.launch_wrapper import cuda, check_cuda as check, CudaDeviceManager
from cases import full_cases

def timing(launch):
    """Median CUDA-event latency on a resident input, without H2D or D2H."""
    P = ct.c_void_p
    events = []
    times = []
    cuda.cuEventCreate.argtypes = [ct.POINTER(P),ct.c_uint]
    cuda.cuEventRecord.argtypes = [P,P]
    cuda.cuEventSynchronize.argtypes = [P]
    cuda.cuEventElapsedTime.argtypes = [ct.POINTER(ct.c_float),P,P]
    cuda.cuEventDestroy_v2.argtypes = [P]
    try:
        for _ in range(2):
            event = P()
            check(cuda.cuEventCreate(ct.byref(event),0),"create")
            events.append(event)
        start, stop = events
        for _ in range(3):
            launch()
        for _ in range(9):
            check(cuda.cuEventRecord(start,None),"start")
            for _ in range(8):
                launch()
            check(cuda.cuEventRecord(stop,None),"stop")
            check(cuda.cuEventSynchronize(stop),"finish")
            ms = ct.c_float()
            check(cuda.cuEventElapsedTime(ct.byref(ms),start,stop),"elapsed")
            times.append(ms.value*1000/8)
    finally:
        for event in events:
            cuda.cuEventDestroy_v2(event)
    return {"samples_us":times, "median_us":statistics.median(times), "batch":8}

def run(pipes):
    if not cuda or not os.environ.get("CUDA_VISIBLE_DEVICES"):
        raise RuntimeError("Use CUDA_VISIBLE_DEVICES=<your A100> bash learn/awq/run.sh gpu")
    device = CudaDeviceManager(0)
    name = ct.create_string_buffer(128)
    check(cuda.cuDeviceGetName(name,len(name),device.device),"device name")
    assert b"A100" in name.value, name.value
    print("GPU  ", name.value.decode(), "CUDA_VISIBLE_DEVICES="+os.environ["CUDA_VISIBLE_DEVICES"])
    tests = {key:{} for key in pipes}
    ptrs = {}
    sizes = [8388608,65536,262144,8192,8192]
    try:
        for pipe in pipes.values():
            pipe.load()
        for i,size in enumerate(sizes):
            ptr = ct.c_uint64()
            check(cuda.cuMemAlloc_v2(ct.byref(ptr), size+512),"allocate")
            ptrs[i]=ptr.value
        buffers = {i:p+256 for i,p in ptrs.items()}
        for case,rows,vectors,arrays,expected in full_cases():
            for i,arr in enumerate(arrays):
                assert arr.nbytes == sizes[i] and arr.flags.c_contiguous
                check(cuda.cuMemcpyHtoD_v2(buffers[i],arr.ctypes.data,arr.nbytes),"copy input")
            for key,pipe in pipes.items():
                init=np.full(4096+256,0xa5a5,'u2')
                check(cuda.cuMemcpyHtoD_v2(ptrs[4],init.ctypes.data,init.nbytes),"fill")
                pipe.launch(buffers,{5:rows,6:vectors})
                check(cuda.cuCtxSynchronize(),"kernel")
                got = np.empty_like(init)
                check(cuda.cuMemcpyDtoH_v2(got.ctypes.data,ptrs[4],got.nbytes),"read back")
                assert np.array_equal(got[:128],init[:128]) and np.array_equal(got[-128:],init[-128:]), "output canary"
                y = got[128:-128]
                mismatch = np.flatnonzero(y!=expected)
                if mismatch.size:
                    i=int(mismatch[0])
                    raise AssertionError((key,case,len(mismatch),i,hex(int(y[i])),hex(int(expected[i]))))
                tests[key][case]=dict(rows=rows,vectors=vectors,words=len(y),mismatches=0,
                                      first_two=[hex(int(v)) for v in y[:2]],guards_ok=True,
                                      sha256=hashlib.sha256(y.tobytes()).hexdigest())
            print(f"PASS  {case:9}  {len(pipes)} x 4096 words + output guards; first two: {y[0]:04x} {y[1]:04x}")
            if case=="k4096":
                resident=arrays
        # Never time an unchecked candidate; repeat with the same resident full-size input.
        for i,arr in enumerate(resident):
            check(cuda.cuMemcpyHtoD_v2(buffers[i],arr.ctypes.data,arr.nbytes),"resident input")
        latencies = {k:timing(p.prepare(buffers,{5:4096,6:1}).launch) for k,p in pipes.items()}
        best = min(latencies,key=lambda k:latencies[k]["median_us"])
        print("GPU   median us", {k:round(v["median_us"],3) for k,v in latencies.items()}, "selected",best)
        return dict(device=name.value.decode(),visible=os.environ["CUDA_VISIBLE_DEVICES"],tests=tests,
                    timings=latencies,best=best)
    finally:
        for p in ptrs.values():
            cuda.cuMemFree_v2(p)
        for pipe in pipes.values():
            pipe.close()
