#!/usr/bin/env bash
set -euo pipefail

experiment=$(cd "$(dirname "$0")" && pwd -P)
if [[ -n ${KCERT_ROOT:-} ]]; then
    root=$(cd "$KCERT_ROOT" && pwd -P)
elif [[ -d "$experiment/../../learn/awq" ]]; then
    root=$(cd "$experiment/../.." && pwd -P)
else
    root=$(cd "$experiment/.." && pwd -P)
fi
mode=${1:?usage: bash run.sh proof|proof-dequant|inputs|a|a-gpu|a-packet|b|b-packet|b-grouped|b-packet-grouped|environment [new-output-directory]}
run_root=${KCERT_INT4_RUN_ROOT:-$root/outputs/learn/int4-model}
out=${2:-$run_root/$mode}
input_root=${KCERT_INT4_INPUTS:-$experiment/inputs}
mkdir -p "$out"
out=$(cd "$out" && pwd -P)

env_dir=$(cd "${KCERT_ENV_DIR:-$root/temp}" && pwd -P)
export KCERT_ENV_DIR="$env_dir"
prefix="$env_dir/deps/usr/lib"
export PATH="$env_dir/venv/bin:$prefix/llvm-22/bin:$PATH"
export LD_LIBRARY_PATH="$prefix/x86_64-linux-gnu:$prefix/llvm-22/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
site=$(python3 -I -c 'import sysconfig; print(sysconfig.get_path("purelib"))')
export PATH="$site/nvidia/cuda_nvcc/bin:$site/nvidia/cu13/bin:$PATH"
export KCERT_SOURCE_CORE=${KCERT_SOURCE_CORE:-$site/kcert/_bin/source_core}
export KCERT_MLIR_OPT=${KCERT_MLIR_OPT:-$(command -v mlir-opt || command -v mlir-opt-22)}
export KCERT_LLC=${KCERT_LLC:-$(command -v llc || command -v llc-22)}
export KCERT_PTXAS=${KCERT_PTXAS:-$(command -v ptxas)}
export KCERT_CUOBJDUMP=${KCERT_CUOBJDUMP:-$(command -v cuobjdump)}
cd "$root"

case $mode in
    environment)
        {
            printf 'UTC  '; date -u +%FT%TZ
            if [[ -f "$root/evidence/baseline.txt" ]]; then
                cat "$root/evidence/baseline.txt"
            else
                git rev-parse HEAD
                git status --porcelain
            fi
            python3 --version
            python3 -I -c 'from importlib.metadata import version; print("KCert package", version("kcert")); print("NumPy", version("numpy"))'
            "$KCERT_MLIR_OPT" --version
            "$KCERT_PTXAS" --version
            sha256sum "$KCERT_SOURCE_CORE" "$KCERT_MLIR_OPT" "$KCERT_LLC" "$KCERT_PTXAS" "$KCERT_CUOBJDUMP"
            nvidia-smi --query-gpu=index,name,driver_version,memory.used,utilization.gpu --format=csv
        } | tee "$out/environment.log"
        ;;
    proof)
        source "$env_dir/rocq-env.sh"
        proof_dir="$root/outputs/learn/awq/rocq"
        if [[ ! -f "$proof_dir/Packed.vo" ]]; then
            bash learn/awq/proof.sh 2>&1 | tee "$out/dependencies.log"
        fi
        flocq=${FLOCQ_SRC:-$root/outputs/learn/awq-deps/flocq-4.2.2/src}
        cd "$proof_dir"
        cp "${KCERT_INT4_PROOF:-$experiment/AdjacentInt4.v}" "$out/AdjacentInt4.v"
        {
            rocq --version
            rocq compile -q -Q src/spec Kcert.Spec -Q src/analyses Kcert.Analyses \
                -R "$flocq" Flocq "$out/AdjacentInt4.v"
            printf 'PASS  AdjacentInt4 source checked by Rocq\n'
        } 2>&1 | tee "$out/proof.log"
        ;;
    proof-dequant)
        source "$env_dir/rocq-env.sh"
        cd "$root/outputs/learn/awq/rocq"
        base="${KCERT_INT4_PROVED:-$run_root/proof}"
        test -f "$base/AdjacentInt4.vo"
        flocq=${FLOCQ_SRC:-$root/outputs/learn/awq-deps/flocq-4.2.2/src}
        cp "$experiment/AdjacentDequant.v" "$out/AdjacentDequant.v"
        {
            rocq --version
            rocq compile -q -Q src/spec Kcert.Spec -Q src/analyses Kcert.Analyses \
                -R "$flocq" Flocq -Q "$base" '' "$out/AdjacentDequant.v"
            printf 'PASS  AdjacentDequant pair outputs checked by Rocq\n'
        } 2>&1 | tee "$out/proof.log"
        ;;
    inputs)
        rmdir "$out"
        python3 -I -B "$experiment/kcert_int4_case.py" --root "$root" --out "$out"
        ;;
    a|b)
        if [[ $mode == a ]]; then
            script=probe_a.py
        else
            script=probe_b.py
        fi
        python3 -I -B -u "$experiment/$script" --root "$root" \
            --inputs "$input_root" --out "$out/candidates" 2>&1 | tee "$out/run.log"
        ;;
    a-gpu)
        : "${CUDA_VISIBLE_DEVICES:?Select an available A100}"
        python3 -I -B -u "$experiment/native_a.py" --root "$root" \
            --candidates "${KCERT_INT4_A_RUN:-$run_root/a/candidates}" \
            --out "$out/candidates" 2>&1 | tee "$out/run.log"
        ;;
    a-packet)
        python3 -I -B "$experiment/packet_a.py" \
            --input "$input_root/gemv" \
            --out "$out/input"
        python3 -I -B -u "$experiment/probe_a.py" --root "$root" --inputs "$out/input" \
            --out "$out/candidates" --packet 2>&1 | tee "$out/run.log"
        ;;
    b-packet)
        python3 -I -B "$experiment/packet_b.py" \
            --input "$input_root/dequant" \
            --out "$out/input"
        python3 -I -B -u "$experiment/probe_b.py" --root "$root" --inputs "$out/input" \
            --out "$out/candidates" --packet 2>&1 | tee "$out/run.log"
        ;;
    b-grouped|b-packet-grouped)
        input="$input_root"
        arguments=(--grouped-probe)
        if [[ $mode == b-packet-grouped ]]; then
            input="${KCERT_INT4_B_PACKET:-$run_root/b-packet/input}"
            arguments+=(--packet)
        fi
        python3 -I -B -u "$experiment/probe_b.py" --root "$root" --inputs "$input" \
            --out "$out/candidates" "${arguments[@]}" 2>&1 | tee "$out/run.log"
        ;;
    *)
        printf 'Unknown mode %s\n' "$mode" >&2
        exit 2
        ;;
esac
