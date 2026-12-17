#!/usr/bin/env bash
# Run the CPU-only KCert walkthrough in a local toolchain or an activated environment.
set -euo pipefail
mode="${1:-all}"
if (( $# > 1 )) || [[ ! "$mode" =~ ^(replay|proof|compile|all)$ ]]; then
  echo 'Usage: bash learn/run.sh [replay|proof|compile|all]' >&2
  exit 2
fi
root="$(cd "$(dirname "$0")/.." && pwd -P)"
env_dir="${KCERT_ENV_DIR:-$root/temp}"
[[ "$env_dir" == /* ]] || env_dir="$PWD/$env_dir"
out="$root/outputs/learn"
export CUDA_VISIBLE_DEVICES='' OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
export TMPDIR="$out/tmp" XDG_CACHE_HOME="$out/cache"
mkdir -p "$out/logs" "$TMPDIR" "$XDG_CACHE_HOME"

python_tools() {
  local prefix="$env_dir/deps/usr/lib" site
  if [[ -x "$env_dir/venv/bin/python3" ]]; then
    export PATH="$env_dir/venv/bin:$PATH"
  fi
  if [[ -d "$prefix/llvm-22/bin" ]]; then
    export PATH="$prefix/llvm-22/bin:$PATH"
    export LD_LIBRARY_PATH="$prefix/x86_64-linux-gnu:$prefix/llvm-22/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  fi
  site="$(python3 -I -c 'import sysconfig; print(sysconfig.get_path("purelib"))')"
  export KCERT_SOURCE_CORE="${KCERT_SOURCE_CORE:-$site/kcert/_bin/source_core}"
  if [[ ! -x "$KCERT_SOURCE_CORE" ]]; then
    echo 'Missing source_core. Install the KCert wheel or set KCERT_SOURCE_CORE (see learn/README.md).' >&2
    exit 1
  fi
  export PATH="$site/nvidia/cuda_nvcc/bin:$site/nvidia/cu13/bin:$PATH"
  export KCERT_MLIR_OPT="${KCERT_MLIR_OPT:-$(command -v mlir-opt || command -v mlir-opt-22 || true)}"
  if [[ -z "$KCERT_MLIR_OPT" ]]; then
    echo 'Missing mlir-opt. See learn/README.md for LLVM/MLIR 22.' >&2
    exit 1
  fi
  "$KCERT_MLIR_OPT" --version
}

replay() {
  python_tools
  python3 -I -B "$root/learn/vector_add.py"
}

proof() {
  if [[ -f "$env_dir/rocq-env.sh" ]]; then
    source "$env_dir/rocq-env.sh"
  fi
  rocq --version
  mkdir -p "$out/rocq"
  cd "$out/rocq"
  mkdir -p src/spec src/forms
  local file
  for file in src/spec/numerics/PolicySums.v src/forms/collapse_conv_transpose_mean/DepthCollapse.v learn/CheckCollapse.v; do
    mkdir -p "$(dirname "$file")"
    cp "$root/$file" "$file"
    echo "Checking $file"
    rocq compile -q -Q src/spec Kcert.Spec -Q src/forms Kcert.Forms "$file"
  done
  echo 'PASS  Rocq compiled PolicySums, DepthCollapse and checked ct_collapse_mean'
}

compile() {
  python_tools
  export KCERT_LLC="${KCERT_LLC:-$(command -v llc || command -v llc-22)}"
  export KCERT_PTXAS="${KCERT_PTXAS:-$(command -v ptxas)}"
  export KCERT_CUOBJDUMP="${KCERT_CUOBJDUMP:-$(command -v cuobjdump)}"
  for tool in KCERT_LLC KCERT_PTXAS KCERT_CUOBJDUMP; do
    if [[ -z "${!tool}" ]]; then
      echo "Missing tool. Set $tool or check PATH (see learn/README.md)." >&2
      exit 1
    fi
  done
  python3 -I -B "$root/docs/examples/quickstart.py" --target a100@v0 --output "$out/increment"
  python3 -I -B "$root/learn/compile_offline.py"
  echo 'PASS  checked increment for n=0..4, replayed 3 passes and compiled offline'
}

for step in replay proof compile; do
  if [[ "$mode" == all || "$mode" == "$step" ]]; then
    echo "==> $step"
    (cd "$out" && "$step") 2>&1 | tee "$out/logs/$step.log"
  fi
done
