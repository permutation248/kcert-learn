"""Vector-add example from section 2 of UT-InfraAI/kcert's README, with a replay receipt."""
from pathlib import Path
import hashlib
import json
import kcert

from kcert import Session

MLIR = """
module attributes {kcert.schema = "kcert.program/v1"} {
  func.func @pipeline(%a: memref<256xf32>, %b: memref<256xf32>, %out: memref<256xf32>, %n: index) {
    func.call @add(%a, %b, %out, %n) {kcert.stage = "add"}
      : (memref<256xf32>, memref<256xf32>, memref<256xf32>, index) -> ()
    return
  }
  func.func @add(%a: memref<256xf32>, %b: memref<256xf32>, %out: memref<256xf32>, %n: index) {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    scf.for %i = %c0 to %n step %c1 {
      %x = memref.load %a[%i] : memref<256xf32>
      %y = memref.load %b[%i] : memref<256xf32>
      %z = arith.addf %x, %y : f32
      memref.store %z, %out[%i] : memref<256xf32>
    }
    return
  }
}
"""

CONTRACT = {
    "schema": "kcert.program-contract/v1",
    "buffers": [
        {"argument": 0, "role": "input", "alignment": 4, "readable": True, "writable": False,
         "initialized": [{"start": ["view_offset", 0], "length": ["constant", 1024]}]},
        {"argument": 1, "role": "input", "alignment": 4, "readable": True, "writable": False,
         "initialized": [{"start": ["view_offset", 1], "length": ["constant", 1024]}]},
        {"argument": 2, "role": "output", "alignment": 4, "readable": False, "writable": True, "initialized": []},
    ],
    "scalars": [{"argument": 3, "lower": 0, "upper": 256}],
    "separations": [[0, 2], [1, 2]],
}

s = Session(MLIR, CONTRACT, target="a100@v0")
s = s.lower("add", "loop.parallelize", at=[2], integers=[65535, 256])
s = s.lower("add", "loop.vectorize", at=[9], integers=[4])

emitted = s.mlir()
recipe = s.recipe()
assert Session.replay(MLIR, CONTRACT, recipe).mlir() == emitted

assert s.generation == 2
out = Path(__file__).resolve().parents[1] / 'outputs' / 'learn' / 'vector-add'
out.mkdir(parents=True, exist_ok=True)
(out / 'source.mlir').write_text(MLIR)
(out / 'contract.json').write_text(json.dumps(CONTRACT, indent=2) + '\n')
(out / 'recipe.json').write_text(json.dumps(recipe, indent=2) + '\n')
raw = emitted.encode() if isinstance(emitted, str) else emitted
(out / 'optimized.mlir').write_bytes(raw)
print('KCert', kcert.__version__, kcert.__file__)
print('target a100@v0   steps:', s.generation, 'loop.parallelize -> loop.vectorize')
print('optimized MLIR size:', len(raw), 'bytes; sha256:', hashlib.sha256(raw).hexdigest())
print('PASS  Session.replay produced identical MLIR')
