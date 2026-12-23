#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd -P)
root=$(cd "$here/../.." && pwd -P)
out="$root/outputs/learn/awq/rocq"
env_dir=${KCERT_ENV_DIR:-$root/temp}
if [[ -f "$env_dir/rocq-env.sh" ]]; then source "$env_dir/rocq-env.sh"; fi
mkdir -p "$out"
cd "$out"
rocq --version
flags=(-Q src/spec Kcert.Spec -Q src/analyses Kcert.Analyses)
mkdir -p src/spec src/analyses
check_file() {
  local f=$1
  mkdir -p "$(dirname "$f")"
  if [[ $f == src/* ]]; then cp "$root/$f" "$f"; else cp "$here/$f" "$f"; fi
  echo "Checking $f"
  rocq compile -q "${flags[@]}" "$f"
}
for f in src/spec/ir/{AccumulationBudget,FloatingBits,FloatingResult,FloatingNumericalBudget}.v \
  src/spec/problem/NumericalProfiles.v src/analyses/base/{RoundedReductionTree,StridedReductionPartition}.v \
  src/analyses/execution/StridedReductionIteration.v Checks.v AwqLayout.v Counterexample.v; do
  check_file "$f"
done
echo 'PASS  Rocq: coverage, rounded reduction, policy, layout and witnesses'
flocq=${FLOCQ_SRC:-$root/outputs/learn/awq-deps/flocq-4.2.2/src}
if [[ -f "$flocq/Core/Core.vo" ]]; then
  flags+=(-R "$flocq" Flocq)
else
  printf 'From Flocq.Core Require Import Core.\n' > HasFlocq.v
  if ! rocq compile -q HasFlocq.v > flocq-detect.log 2>&1; then
    echo 'SKIP  optional Flocq-dependent packed arithmetic (see README)'
    exit 0
  fi
fi
for f in src/spec/ir/{ExecutionOutcome,Scalar,FloatingMode,ScalarOps,FloatingValue,ScalarSemantics,FloatingCompute,FloatingConversions}.v \
  src/spec/target/PackedHalfLanes.v src/analyses/vector/PackedHalfArithmetic.v \
  src/analyses/int4/{PackedInt4Decode,PackedInt4SourceBits}.v Packed.v; do
  check_file "$f"
done
echo 'PASS  Rocq: packed INT4 arithmetic with Flocq'
