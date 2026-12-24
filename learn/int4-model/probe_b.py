"""Check and run the model-generated sequential INT4 dequantization."""

import argparse
import csv
import ctypes as ct
import difflib
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from time import perf_counter

STAGE = "awq_dequantize"
DEVICE = "int4-model-dequant"


def grouped_pair_sites(mlir):
    """Get adjacent casts within B's single grid-stride loop from emitted IR."""
    prefix, body = [], []
    in_function = in_loop = False
    for raw in mlir.splitlines():
        line = raw.strip()
        if line.startswith('"gpu.func"('):
            in_function = True
            continue
        if not in_function or '%__kcert_' in line or '"llvm.intr.assume"' in line:
            continue
        if in_loop and line.startswith('})'):
            break
        op = re.match(r'(?:%[^=]+ = )?"([\w.]+)"\(', line)
        if not op:
            continue
        if op[1] == 'scf.for' and not in_loop:
            in_loop = True
        elif in_loop:
            body.append(op[1])
        else:
            prefix.append(op[1])
    sites = [[len(prefix), i] for i, (first, second) in enumerate(zip(body, body[1:]))
             if first == second == 'arith.sitofp']
    if len(sites) != 4:
        raise ValueError(f'Expected four independent cast pairs, got {sites}')
    return sites


def native(pipes, fixture):
    from runtime.launch.launch_wrapper import CudaDeviceManager, check_cuda, cuda

    device = CudaDeviceManager(0)
    name = ct.create_string_buffer(128)
    check_cuda(cuda.cuDeviceGetName(name, len(name), device.device), "device name")
    assert b"A100" in name.value, name.value
    print(f"GPU {name.value.decode()} visible={os.environ['CUDA_VISIBLE_DEVICES']}")
    guard = b"Z" * 256
    initial = guard + fixture.SENTINEL * 2048 + guard
    addresses, results = {}, {}
    try:
        for index, size in enumerate((1024, 8, 32, len(initial))):
            pointer = ct.c_uint64()
            check_cuda(cuda.cuMemAlloc_v2(ct.byref(pointer), size), "allocate")
            addresses[index] = pointer.value
        buffers = {**addresses, 3: addresses[3] + len(guard)}
        for label, (pipe, legacy) in pipes.items():
            pipe.load()
            results[label] = []
            for index, payload in enumerate(fixture.dequant_payloads(legacy=legacy)):
                data = ct.create_string_buffer(payload)
                check_cuda(cuda.cuMemcpyHtoD_v2(addresses[index], data, len(payload)), "copy input")
            data = ct.create_string_buffer(initial)
            back = ct.create_string_buffer(len(initial))
            for rows in fixture.DEQUANT_ROWS:
                check_cuda(cuda.cuMemcpyHtoD_v2(addresses[3], data, len(initial)), "initialize output")
                pipe.launch(buffers=buffers, scalars={4: rows})
                check_cuda(cuda.cuCtxSynchronize(), "launch")
                check_cuda(cuda.cuMemcpyDtoH_v2(back, addresses[3], len(initial)), "read output")
                expected = guard + fixture.dequant_expected(rows) + guard
                if back.raw != expected:
                    offset = next(i for i, (got, want) in enumerate(zip(back.raw, expected)) if got != want)
                    raise AssertionError(f"{label} rows={rows} differs at byte {offset}")
                results[label].append({"rows": rows, "fp16_slots": 2048, "guard_bytes": 512})
                print(f"PASS GPU {label} rows={rows} all 2048 slots + guards")
    finally:
        for pipe, _ in pipes.values():
            pipe.close()
        for address in addresses.values():
            check_cuda(cuda.cuMemFree_v2(address), "free")
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("root", "inputs", "out"):
        parser.add_argument("--" + name, type=Path, required=True)
    parser.add_argument("--packet", action="store_true", help="Check the proved packet as explicit integer IR")
    parser.add_argument("--grouped-probe", action="store_true", help="Probe the old pack after GPU partitioning")
    args = parser.parse_args()
    root, inputs, out = (path.resolve() for path in (args.root, args.inputs, args.out))
    out.mkdir(parents=True)
    sys.path.insert(0, str(root))
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import kcert_int4_case as fixture
    from kcert import Rejected, Session
    from kcert.launch import CompiledPipeline

    executable = Path(os.environ["KCERT_SOURCE_CORE"]).resolve()
    attempts, candidates, pipes = [], {}, {}
    baseline = root / "evidence" / "baseline.txt"
    if baseline.is_file():
        commit, *initial_changes = baseline.read_text(encoding="utf-8").splitlines()
    else:
        commit = subprocess.check_output(
            ["git", "-C", str(root), "rev-parse", "HEAD"], text=True
        ).strip()
        initial_changes = subprocess.check_output(
            ["git", "-C", str(root), "status", "--porcelain"], text=True
        ).splitlines()
    report = {"target": "a100@v0", "policy": "exact", "source_core": str(executable),
              "source_core_sha256": hashlib.sha256(executable.read_bytes()).hexdigest(),
              "baseline_commit": commit, "initial_changes": initial_changes,
              "candidates": candidates, "attempts": attempts}

    def put(path, value):
        path.write_text(json.dumps(value, indent=2, ensure_ascii=False) + "\n")

    def save():
        put(out / "result.json", report)
        fields = ["candidate", "pass_name", "version", "site", "parameters", "accepted",
                  "code", "reason", "check_ms", "ir_before", "ir_after", "diff", "recipe"]
        with (out / "passes.csv").open("w", newline="") as stream:
            writer = csv.DictWriter(stream, fields, extrasaction="ignore")
            writer.writeheader()
            writer.writerows(attempts)

    def lower(directory, session, name, site, integers):
        count = len(attempts) + 1
        before = directory / f"{count:02}-before.mlir"
        before.write_bytes(session.emit_one(STAGE))
        row = {"candidate": directory.name, "pass_name": name, "version": 1, "site": site,
               "parameters": {"integers": integers, "policy": "exact"},
               "ir_before": str(before.relative_to(out))}
        attempts.append(row)
        started = perf_counter()
        try:
            result = session.lower(STAGE, name, at=site, integers=integers, policy="exact")
        except Rejected as error:
            row.update(accepted=False, code=error.code, reason=str(error), diagnostic=error.diagnostic)
            assert session.emit_one(STAGE) == before.read_bytes()
            print(f"REJECT {directory.name} {name} at={site} {error.code}: {error}")
            result = None
        else:
            after = directory / f"{count:02}-after.mlir"
            after.write_bytes(result.emit_one(STAGE))
            diff = directory / f"{count:02}.diff"
            diff.write_text("".join(difflib.unified_diff(before.read_text().splitlines(keepends=True),
                after.read_text().splitlines(keepends=True), before.name, after.name)))
            recipe = directory / f"{count:02}-recipe.json"
            put(recipe, result.recipe())
            row.update(accepted=True, ir_after=str(after.relative_to(out)),
                       diff=str(diff.relative_to(out)), recipe=str(recipe.relative_to(out)))
            print(f"ACCEPT {directory.name} {name} at={site} integers={integers}")
        row["check_ms"] = round((perf_counter() - started) * 1000, 3)
        save()
        return result

    if args.grouped_probe:
        schedules = [("packet-grouped-pair", False, False)] if args.packet else [
            ("sequential-grouped-pair", False, False), ("legacy-grouped-pair", True, False)]
    else:
        schedules = [("proof-packet", False, False)] if args.packet else [
            ("sequential-scalar", False, False), ("sequential-pair-probe", False, True),
            ("legacy-pair-control", True, True)]
    for label, legacy, probe in schedules:
        package = inputs if args.packet else inputs / ("controls/dequant" if legacy else "dequant")
        directory = out / label
        directory.mkdir()
        source = (package / "source.mlir").read_bytes()
        contract = json.loads((package / "contract.json").read_text())
        (directory / "source.mlir").write_bytes(source)
        put(directory / "contract.json", contract)
        status = {"legacy_layout": legacy, "pair_rewrites": 0, "modeled": []}
        candidates[label] = status
        session = Session(source, contract, target="a100@v0", device=DEVICE,
                          allowed_policies=("exact",), executable=executable)
        if probe:
            # Visit from the end so a successful rewrite cannot move earlier sites.
            for at in reversed([15, 37, 59, 81]):
                selected = lower(directory, session, "integer.pack_int4_decode", [21, at], [])
                if selected is not None:
                    session = selected
                    status["pair_rewrites"] += 1
        selected = lower(directory, session, "loop.output-group", [21], [4, 64])
        if selected is None:
            status["status"] = "no launchable schedule"
            save()
            continue
        if args.grouped_probe:
            for site in reversed(grouped_pair_sites(selected.emit_one(STAGE).decode())):
                revised = lower(directory, selected, "integer.pack_int4_decode", site, [])
                if revised is not None:
                    selected = revised
                    status["pair_rewrites"] += 1
        recipe = selected.recipe()
        replay = Session.replay(source, contract, recipe, device=DEVICE, executable=executable)
        optimized = selected.emit_one(STAGE)
        assert replay.emit_one(STAGE) == optimized and replay.candidate_identity == selected.candidate_identity
        put(directory / "recipe.json", recipe)
        (directory / "optimized.mlir").write_bytes(optimized)
        status.update(replay_matched=True, half2_sites=optimized.count(b"add.rn.f16x2"))
        for rows in (0, 1, 129):
            caller = fixture.dequant_caller(rows, legacy=legacy)
            expected = fixture.dequant_expected(rows) + bytes([0xd3]) * 16
            for original in (True, False):
                for allocation in replay.execute(caller, original=original)["allocations"]:
                    index = allocation["identity"]
                    wanted = expected if index == 3 else bytes(caller["allocations"][index]["bytes"])
                    assert bytes(allocation["bytes"]) == wanted, (label, rows, original, index)
            status["modeled"].append(rows)
        receipt = replay.build(directory / "build")
        pipe = CompiledPipeline.from_build(receipt.manifest_path)
        pipes[label] = (pipe, legacy)
        status["status"] = "built"
        status["cubin_sha256"] = hashlib.sha256(pipe.cubins[STAGE].read_bytes()).hexdigest()
        print(f"BUILD {label} replay matched, half2={status['half2_sites']}; 3 modeled cases passed")
        save()
    if os.environ.get("CUDA_VISIBLE_DEVICES"):
        report["native"] = native(pipes, fixture)
        save()
    expected = {label for label, _, _ in schedules}
    assert pipes.keys() == expected, f"Missing dequantization builds: {expected - pipes.keys()}"
    print(f"PASS B {', '.join(pipes)} dequantization with exact output policy")


if __name__ == "__main__":
    main()
