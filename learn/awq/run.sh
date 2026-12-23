#!/usr/bin/env bash
# Default mode is CPU-only. GPU mode uses the first explicitly visible A100.
set -euo pipefail
mode=${1:-cpu}
if (( $# > 1 )) || [[ ! $mode =~ ^(cpu|gpu|proof)$ ]]; then
  echo 'Usage: bash learn/awq/run.sh [cpu|gpu|proof]' >&2; exit 2
fi
if [[ $mode == gpu && -z ${CUDA_VISIBLE_DEVICES:-} ]]; then
  echo 'Set CUDA_VISIBLE_DEVICES to an available A100 first.' >&2; exit 2
fi
if [[ $mode != gpu ]]; then export CUDA_VISIBLE_DEVICES=''; fi
root=$(cd "$(dirname "$0")/../.." && pwd -P)
env_dir=${KCERT_ENV_DIR:-$root/temp}
export KCERT_ENV_DIR=$(cd "$env_dir" && pwd -P)
env_dir=$KCERT_ENV_DIR
out="$root/outputs/learn/awq"
export TMPDIR="$out/tmp" XDG_CACHE_HOME="$out/cache" OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
mkdir -p "$TMPDIR" "$XDG_CACHE_HOME" "$out/$mode"
cd "$root"
bash learn/awq/proof.sh 2>&1 | tee "$out/$mode/proof.log"
if [[ $mode == proof ]]; then exit 0; fi
prefix="$env_dir/deps/usr/lib"
export PATH="$env_dir/venv/bin:$prefix/llvm-22/bin:$PATH"
export LD_LIBRARY_PATH="$prefix/x86_64-linux-gnu:$prefix/llvm-22/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
site=$(python3 -I -c 'import sysconfig; print(sysconfig.get_path("purelib"))')
export PATH="$site/nvidia/cuda_nvcc/bin:$site/nvidia/cu13/bin:$PATH"
export KCERT_SOURCE_CORE=${KCERT_SOURCE_CORE:-$site/kcert/_bin/source_core}
export KCERT_MLIR_OPT=${KCERT_MLIR_OPT:-$(command -v mlir-opt || command -v mlir-opt-22)}
export KCERT_LLC=${KCERT_LLC:-$(command -v llc || command -v llc-22)}
export KCERT_PTXAS=${KCERT_PTXAS:-$(command -v ptxas)}
export KCERT_CUOBJDUMP=${KCERT_CUOBJDUMP:-$(command -v cuobjdump)}
for tool in "$KCERT_SOURCE_CORE" "$KCERT_MLIR_OPT" "$KCERT_LLC" "$KCERT_PTXAS" "$KCERT_CUOBJDUMP"; do
  if [[ ! -x "$tool" ]]; then echo "Missing tool: $tool" >&2; exit 1; fi
done
cd "$out/$mode"
python3 -I -B -u "$root/learn/awq/demo.py" "$mode" 2>&1 | tee run.log
