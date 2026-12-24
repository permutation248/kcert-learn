"""Probe the existing KCert AWQ schedule on the original and sequential INT4 layouts."""

from __future__ import annotations

import argparse
import csv
import difflib
import hashlib
import json
from pathlib import Path
import runpy
import subprocess
import sys
from time import perf_counter
import traceback


AWQ = Path("bench/quant/awq_gemv/kcert/a100/full_4096x4096")
STAGE = "awq_gemv"
PACKED_DECODE = "integer.pack_int4_decode"
DEVICE = "awq-int4-model-e0"


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def save_diff(before, after, destination):
    old = before.read_text(encoding="utf-8").splitlines(keepends=True)
    new = after.read_text(encoding="utf-8").splitlines(keepends=True)
    diff = difflib.unified_diff(old, new, fromfile=str(before), tofile=str(after))
    destination.write_text("".join(diff), encoding="utf-8")


class ScheduleRecorder:
    def __init__(self):
        self.steps = []

    def lower(self, stage, name, **parameters):
        if stage != STAGE:
            raise ValueError(f"Unexpected stage {stage!r} in the reference schedule")
        self.steps.append((name, parameters))
        return self


def main():
    arguments = argparse.ArgumentParser(description=__doc__)
    arguments.add_argument("--root", type=Path, required=True, help="KCert repository root")
    arguments.add_argument("--inputs", type=Path, required=True, help="Fixture directory containing gemv/")
    arguments.add_argument("--out", type=Path, required=True, help="A new directory for this run")
    arguments.add_argument("--executable", type=Path, help="Explicit path to source_core")
    arguments.add_argument("--baseline", type=Path, help="Git HEAD then initial status, for an archive snapshot")
    arguments.add_argument("--skip-build", action="store_true", help="Run admission, passes and replay only")
    arguments.add_argument("--packet", action="store_true", help="Only probe explicit packetization candidates")
    args = arguments.parse_args()
    root, inputs, output = (path.resolve() for path in (args.root, args.inputs, args.out))
    output.mkdir(parents=True, exist_ok=False)

    sys.path.insert(0, str(root))
    from kcert import Rejected, Session
    from kcert.launch import CompiledPipeline
    from kcert.session import DEFAULT_CORE

    executable = (args.executable or DEFAULT_CORE).resolve()
    package = root / AWQ
    pipeline = runpy.run_path(str(package / "pipeline.py"))
    recorder = ScheduleRecorder()
    pipeline["apply"](recorder)
    reference_steps = list(enumerate(recorder.steps, start=1))
    if sum(name == PACKED_DECODE for name, _ in recorder.steps) != 1:
        raise ValueError("Expected one packed-decode request in the reference schedule")

    baseline = args.baseline or root / "evidence/baseline.txt"
    if baseline.is_file():
        version, *initial_changes = baseline.read_text(encoding="utf-8").splitlines()
        provenance = str(baseline)
    else:
        version = subprocess.check_output(["git", "-C", str(root), "rev-parse", "HEAD"], text=True).strip()
        initial_changes = subprocess.check_output(
            ["git", "-C", str(root), "status", "--porcelain"], text=True
        ).splitlines()
        provenance = "Git checkout"
    report = {
        "repository_commit": version,
        "repository_provenance": provenance,
        "initial_git_status": initial_changes,
        "source_core": str(executable),
        "source_core_sha256": sha256(executable.read_bytes()),
        "target": pipeline["TARGET"],
        "allowed_policies": pipeline["ALLOWED_POLICIES"],
        "search_method": "Fixed Codex-authored schedule proposals; execute each once; stop at first refusal",
        "native_timing": "Not measured by this probe",
        "candidates": {},
    }
    print(f"E0 {version} source_core={executable} sha256={report['source_core_sha256']}", flush=True)
    all_passes = []

    def save_report():
        write_json(output / "result.json", report)
        with (output / "passes.csv").open("w", newline="", encoding="utf-8") as stream:
            fields = ["stage", "operator", "candidate", "pass_name", "version", "site", "parameters",
                      "accepted", "reason", "ir_before", "ir_after", "recipe"]
            writer = csv.DictWriter(stream, fieldnames=fields)
            writer.writeheader()
            for row in all_passes:
                writer.writerow({key: row.get(key, "") for key in fields})

    def run(name, fixture, steps, hypothesis):
        directory = output / name
        directory.mkdir()
        source = (fixture / "source.mlir").read_bytes()
        contract = json.loads((fixture / "contract.json").read_text(encoding="utf-8"))
        candidate_source = directory / "source.mlir"
        candidate_source.write_bytes(source)
        write_json(directory / "contract.json", contract)
        save_diff(package / "source.mlir", candidate_source, directory / "source-vs-original.diff")
        record = {
            "iteration": len(report["candidates"]) + 1,
            "hypothesis": hypothesis,
            "source_sha256": sha256(source),
            "proposal": [{"step": index, "name": pass_name, **params}
                         for index, (pass_name, params) in steps],
            "admission": None,
            "steps": [],
            "first_rejection": None,
            "replay": None,
            "build": None,
        }
        report["candidates"][name] = record
        write_json(directory / "proposal.json", record["proposal"])
        save_report()

        def log_failure(phase, error):
            record[phase] = {"status": "failed", "type": type(error).__name__, "reason": str(error)}
            (directory / f"{phase}-error.txt").write_text(traceback.format_exc(), encoding="utf-8")
            print(f"FAIL {name} {phase}: {error}", flush=True)

        try:
            session = Session(source, contract, target=pipeline["TARGET"], device=DEVICE,
                              allowed_policies=pipeline["ALLOWED_POLICIES"], executable=executable)
            before = directory / "00-admitted.mlir"
            before.write_bytes(session.emit_one(STAGE))
            record["admission"] = {"status": "accepted"}
            print(f"ADMIT {name}", flush=True)
        except Rejected as error:
            record["admission"] = {"status": "rejected", "code": error.code, "reason": str(error),
                                   "diagnostic": error.diagnostic}
            print(f"REJECT {name} admission {error.code}: {error}", flush=True)
            save_report()
            return
        except Exception as error:
            log_failure("admission", error)
            save_report()
            return

        for position, (pass_name, parameters) in steps:
            row = {
                "stage": "E0",
                "operator": STAGE,
                "candidate": name,
                "step": position,
                "pass_name": pass_name,
                "version": parameters.get("version", 1),
                "site": parameters.get("at", []),
                "parameters": {key: value for key, value in parameters.items() if key != "at"},
                "ir_before": str(before.relative_to(output)),
            }
            record["steps"].append(row)
            all_passes.append(row)
            started = perf_counter()
            try:
                next_session = session.lower(STAGE, pass_name, **parameters)
            except Rejected as error:
                row.update(accepted=False, code=error.code, reason=str(error), diagnostic=error.diagnostic,
                           check_ms=(perf_counter() - started) * 1000)
                record["first_rejection"] = row
                row["unchanged_on_rejection"] = session.emit_one(STAGE) == before.read_bytes()
                if not row["unchanged_on_rejection"]:
                    raise ValueError("Rejected request changed the parent session emission")
                print(f"REJECT {name} {position} {pass_name} site={row['site']} {error.code}: {error}", flush=True)
                save_report()
                break
            except Exception as error:
                log_failure("pass_execution", error)
                row["reason"] = str(error)
                break
            row["check_ms"] = (perf_counter() - started) * 1000
            try:
                after = directory / f"{position:02d}-{pass_name}.mlir"
                after.write_bytes(next_session.emit_one(STAGE))
                diff = after.with_suffix(".diff")
                save_diff(before, after, diff)
            except Exception as error:
                log_failure("emission", error)
                row.update(accepted=True, reason=f"accepted but emission failed: {error}")
                break
            before, session = after, next_session
            row.update(accepted=True, ir_after=str(after.relative_to(output)),
                       ir_diff=str(diff.relative_to(output)))
            print(f"ACCEPT {name} {position} {pass_name} {row['check_ms']:.1f} ms", flush=True)
            save_report()

        recipe = directory / "recipe.json"
        write_json(recipe, session.recipe())
        for row in record["steps"]:
            row["recipe"] = str(recipe.relative_to(output))
        record["accepted_generation"] = session.generation
        record["final_ir"] = str(before.relative_to(output))
        try:
            replay = Session.replay(source, contract, recipe, device=DEVICE, executable=executable)
            if replay.candidate_identity != session.candidate_identity or replay.emit_one(STAGE) != before.read_bytes():
                raise ValueError("Replay changed the candidate identity or emitted MLIR")
            record["replay"] = {"status": "matched", "candidate": replay.candidate_identity,
                                "emission_sha256": sha256(before.read_bytes())}
            print(f"REPLAY {name} matched generation={session.generation}", flush=True)
        except Exception as error:
            log_failure("replay", error)
            save_report()
            return

        if args.skip_build:
            record["build"] = {"status": "skipped"}
        else:
            try:
                allow_serial = session.generation == 0
                receipt = replay.build(directory / "build", allow_serial=allow_serial)
                compiled = CompiledPipeline.from_build(receipt.manifest_path, allow_serial=allow_serial)
                cubin = compiled.cubins[STAGE]
                launch = compiled.plan.stages[0]
                record["build"] = {"status": "compiled", "cubin": str(cubin.relative_to(output)),
                                   "cubin_sha256": sha256(cubin.read_bytes()), "grid": launch.grid,
                                   "block": launch.block, "manifest": str(receipt.manifest_path.relative_to(output))}
                print(f"BUILD {name} grid={launch.grid} block={launch.block} CUBIN={cubin.name}", flush=True)
            except Exception as error:
                log_failure("build", error)
        save_report()

    scalar_steps = [(index, (name, parameters)) for index, (name, parameters) in reference_steps
                    if name != PACKED_DECODE]
    sequential = inputs / "gemv"
    if args.packet:
        run("packet_serial", sequential, [], "Port the proved packet operations to GEMV without changing accumulation order.")
        run("packet_scalar_schedule", sequential, scalar_steps,
            "Reuse the existing scalar schedule after porting the packet source to GEMV.")
    else:
        run("original", package, reference_steps,
            "Control: the repository's original layout should accept the published schedule.")
        run("sequential_serial", sequential, [],
            "Isolate source admission for the new, sequential scalar layout.")
        run("sequential_old_pack", sequential, reference_steps,
            "Apply the unchanged existing schedule to locate the first layout-dependent rejection.")
        run("sequential_scalar", sequential, scalar_steps,
            "Keep scalar decoding and test whether the remaining original pass sites still apply.")
        index, (last_name, last_parameters) = scalar_steps[-1]
        if last_name == "gpu.coalesce_workgroups" and last_parameters.get("integers") == [8]:
            group4 = index, (last_name, {**last_parameters, "integers": [4]})
            run("sequential_scalar_group4", sequential, [*scalar_steps[:-1], group4],
                "Keep scalar decoding and try the smaller final workgroup coalescing factor.")
    write_json(output / "proposals.json", {name: candidate["proposal"]
                for name, candidate in report["candidates"].items()})
    save_report()
    print(f"E0 report {output / 'result.json'}", flush=True)


if __name__ == "__main__":
    main()
