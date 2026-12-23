#!/usr/bin/env bash
# Separate, slower check: recompile the repo's actual numerical cap selection.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd -P)
root=$(cd "$here/../.." && pwd -P)
env_dir=${KCERT_ENV_DIR:-$root/temp}
if [[ -f "$env_dir/rocq-env.sh" ]]; then source "$env_dir/rocq-env.sh"; fi
out="$root/outputs/learn/awq/guard"
mkdir -p "$out/src/spec" "$out/src/analyses"
cd "$out"
exec > >(tee guard.log) 2>&1
args=(-q -Q src/spec Kcert.Spec -Q src/analyses Kcert.Analyses)
flocq=${FLOCQ_SRC:-$root/outputs/learn/awq-deps/flocq-4.2.2/src}
if [[ -f "$flocq/Core/Core.vo" ]]; then args+=(-R "$flocq" Flocq); fi
while read -r f; do
  mkdir -p "$(dirname "$f")"
  cp "$root/$f" "$f"
  echo "Checking $f"
  rocq compile "${args[@]}" "$f"
done < "$here/cap-files.txt"
cp "$here/Guard.v" .
rocq compile "${args[@]}" Guard.v
echo 'PASS  Rocq: capacity 4096, cap 8 accepted, 16 refused, headroom proved'
