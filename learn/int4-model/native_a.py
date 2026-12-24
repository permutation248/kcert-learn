"""Verify and time the compiled E0 GEMV candidates on one assigned A100."""

from __future__ import annotations

import argparse
import ctypes as ct
import hashlib
import json
import os
from pathlib import Path
import runpy
import sys
import traceback


STAGE = "awq_gemv"
GUARD = bytes([0xD3]) * 256
SENTINEL = b"\xa5\xa5" * 4096


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, required=True, help="KCert snapshot root")
    parser.add_argument("--candidates", type=Path, required=True, help="E0 probe output directory")
    parser.add_argument("--out", type=Path, required=True, help="New native-report directory")
    args = parser.parse_args()
    root, candidates, output = (path.resolve() for path in (args.root, args.candidates, args.out))
    visible = os.environ.get("CUDA_VISIBLE_DEVICES")
    if not visible:
        parser.error("Set CUDA_VISIBLE_DEVICES to the assigned A100")
    output.mkdir(parents=True, exist_ok=False)
    sys.path.insert(0, str(root))
    from kcert.launch import CompiledPipeline
    from runtime.launch.launch_wrapper import CudaDeviceManager, check_cuda, cuda

    if cuda is None:
        raise RuntimeError("CUDA driver library is unavailable")
    device = CudaDeviceManager(0)
    name = ct.create_string_buffer(128)
    check_cuda(cuda.cuDeviceGetName(name, len(name), device.device), "cuDeviceGetName")
    device_name = name.value.decode()
    if "A100" not in device_name:
        raise RuntimeError(f"This experiment targets A100, selected device is {device_name}")
    print(f"GPU {device_name} CUDA_VISIBLE_DEVICES={visible}", flush=True)

    awq = root / "learn/awq"
    sys.path.insert(1, str(awq))
    timing = runpy.run_path(str(awq / "native.py"))["timing"]
    fixtures = runpy.run_path(str(Path(__file__).with_name("kcert_int4_case.py")))
    cases = [(129, 0), *((rows, 1) for rows in fixtures["GEMV_ROWS"])]
    expected = {(rows, vectors): fixtures["gemv_expected"](rows, vectors=vectors) for rows, vectors in cases}
    route = {False: fixtures["gemv_payloads"](), True: fixtures["gemv_payloads"](legacy=True)}
    evidence = json.loads((candidates / "result.json").read_text(encoding="utf-8"))
    report = {
        "device": device_name,
        "CUDA_VISIBLE_DEVICES": visible,
        "repository_commit": evidence["repository_commit"],
        "source_core_sha256": evidence["source_core_sha256"],
        "timing_scope": "One fixed resident full-size input; scope is the compiled E0 variants only",
        "candidates": {},
    }
    devices = {}
    tested_layout_binary = {}

    def save_report():
        (output / "native.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")

    def benchmark(candidate, record):
        build = candidate["build"]
        manifest = candidates / build["manifest"]
        cubin = candidates / build["cubin"]
        if sha256(cubin.read_bytes()) != build["cubin_sha256"]:
            raise ValueError(f"CUBIN digest changed: {cubin}")
        planned = CompiledPipeline.from_build(manifest, compile_cubins=False,
                                             allow_serial=candidate["accepted_generation"] == 0)
        compiled = CompiledPipeline(planned.plan, cubins={STAGE: cubin})
        initialized = GUARD + SENTINEL + GUARD
        init = ct.create_string_buffer(initialized, len(initialized))
        readback = ct.create_string_buffer(len(initialized))
        public_ptrs = {**devices, 4: devices[4] + len(GUARD)}
        try:
            compiled.load()
            for index, blob in enumerate(route[record["legacy_layout"]]):
                host = ct.create_string_buffer(blob, len(blob))
                check_cuda(cuda.cuMemcpyHtoD_v2(devices[index], host, len(blob)), f"copy input {index}")
            for rows, vectors in cases:
                key = f"rows={rows},vectors={vectors}"
                check_cuda(cuda.cuMemcpyHtoD_v2(devices[4], init, len(initialized)), "reset output")
                compiled.launch(public_ptrs, {5: rows, 6: vectors})
                check_cuda(cuda.cuCtxSynchronize(), "wait for GEMV")
                check_cuda(cuda.cuMemcpyDtoH_v2(readback, devices[4], len(initialized)), "read output")
                data = readback.raw
                guarded = data[:len(GUARD)] == GUARD and data[-len(GUARD):] == GUARD
                actual = data[len(GUARD):-len(GUARD)]
                want = expected[(rows, vectors)]
                mismatches = sum(actual[i:i+2] != want[i:i+2] for i in range(0, len(want), 2))
                record["cases"][key] = {"mismatches": mismatches, "output_guards_ok": guarded,
                                        "sha256": sha256(actual), "expected_sha256": sha256(want)}
                if mismatches or not guarded:
                    raise ValueError(f"{key}: {mismatches} FP16 mismatches, output guards intact={guarded}")
            record["correctness"] = "passed"
            if candidate["accepted_generation"]:
                prepared = compiled.prepare(public_ptrs, {5: 4096, 6: 1})
                record["timing"] = timing(prepared.launch)
            else:
                record["timing"] = {"status": "skipped for one-thread serial control"}
        finally:
            compiled.close()

    try:
        for index, size in enumerate([*map(len, route[False]), len(SENTINEL) + 2 * len(GUARD)]):
            pointer = ct.c_uint64()
            check_cuda(cuda.cuMemAlloc_v2(ct.byref(pointer), size), f"allocate buffer {index}")
            devices[index] = pointer.value
        for label, candidate in evidence["candidates"].items():
            record = {"legacy_layout": label == "original", "generation": candidate.get("accepted_generation"),
                      "schedule_rejected": candidate["first_rejection"] is not None, "cases": {}}
            report["candidates"][label] = record
            build = candidate.get("build") or {}
            if build.get("status") != "compiled":
                record["correctness"] = "unavailable without compiled CUBIN"
                continue
            identity = record["legacy_layout"], build["cubin_sha256"], tuple(build["grid"]), tuple(build["block"])
            if identity in tested_layout_binary:
                record["correctness"] = "duplicate binary and launch"
                record["same_binary_and_launch_as"] = tested_layout_binary[identity]
                continue
            try:
                benchmark(candidate, record)
            except Exception as error:
                phase = "timing" if record.get("correctness") == "passed" else "correctness"
                record[phase] = {"status": "failed", "reason": str(error)}
                (output / f"{label}-error.txt").write_text(traceback.format_exc(), encoding="utf-8")
                print(f"FAIL {label} {phase}: {error}", flush=True)
            else:
                tested_layout_binary[identity] = label
                print(f"PASS {label} {len(record['cases'])} cases median_us={record['timing'].get('median_us')}", flush=True)
            save_report()
    finally:
        for pointer in devices.values():
            cuda.cuMemFree_v2(pointer)
        save_report()
    print(output / "native.json", flush=True)
    if not any(record.get("correctness") == "passed" for record in report["candidates"].values()):
        raise SystemExit("No compiled candidate completed GPU correctness checks")


if __name__ == "__main__":
    main()
