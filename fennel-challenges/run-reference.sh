#!/usr/bin/env bash
# Usage:
#   ./run-reference.sh 1        — run reference for day 1
#   ./run-reference.sh 1 3 7    — run reference for days 1, 3, and 7
#   ./run-reference.sh all      — run reference for every day that exists
#
# Your solution.fnl files are NEVER touched.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HELPER="${ROOT}/helper.lua"

run_day() {
  local day_num="$1"
  local day_dir
  day_dir="$(printf '%s/day%02d' "$ROOT" "$day_num")"

  if [[ ! -d "$day_dir" ]]; then
    echo "ERROR: $day_dir does not exist" >&2
    return 1
  fi

  if [[ ! -f "$day_dir/reference.fnl" ]]; then
    echo "ERROR: $day_dir/reference.fnl not found" >&2
    return 1
  fi
  if [[ ! -f "$day_dir/spec_test.fnl" ]]; then
    echo "ERROR: $day_dir/spec_test.fnl not found" >&2
    return 1
  fi

  local tmp_dir
  tmp_dir="$(mktemp -d)"
  trap 'rm -rf "$tmp_dir"' RETURN

  cp "$day_dir/spec_test.fnl" "$tmp_dir/"
  cp "$day_dir/reference.fnl" "$tmp_dir/solution.fnl"
  cp "$HELPER" "$tmp_dir/helper.lua"

  # Create .busted in temp dir with local helper path
  cat > "$tmp_dir/.busted" << BUSTEDCFG
return {
  default = {
    ROOT = {"."},
    loaders = {"lua", "fennel"},
    pattern = {"spec_test%.fnl\$"},
    helper = "helper.lua",
  },
}
BUSTEDCFG

  echo ""
  echo "=== Day ${day_num} — reference implementation ==="
  (cd "$tmp_dir" && busted)
}

if [[ $# -eq 0 ]]; then
  echo "Usage: $0 <day> [day ...] | all"
  exit 1
fi

if [[ "$1" == "all" ]]; then
  for dir in "$ROOT"/day*/; do
    day_num="${dir##*day}"
    day_num="${day_num%/}"
    run_day "$((10#$day_num))"
  done
else
  for arg in "$@"; do
    run_day "$arg"
  done
fi
