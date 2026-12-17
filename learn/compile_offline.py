"""Lower the upstream CPU walkthrough's MLIR output to CUBIN. Never load a CUDA module."""
from pathlib import Path
import hashlib
import os
import re
import subprocess
import sys

root = Path(__file__).resolve().parents[1]
base = root / 'outputs' / 'learn'
sys.path.insert(0, str(root))
from kcert.launch import CompiledPipeline

pipeline = CompiledPipeline.from_build(base / "increment/build")
assert pipeline.plan.target == 'a100@v0'
assert pipeline.cubins
for name, path in pipeline.cubins.items():
    data = path.read_bytes()
    assert data.startswith(b'\x7fELF'), path
    report = subprocess.check_output([os.environ["KCERT_CUOBJDUMP"], "--dump-elf", str(path)], text=True)
    header = next(x for x in report.splitlines() if "64bit elf:" in x)
    assert re.search(r"\bsm=80\b", header), header
    print(header)
    print(f'{name} {path.relative_to(base)} size {len(data)} sha256 {hashlib.sha256(data).hexdigest()}')
