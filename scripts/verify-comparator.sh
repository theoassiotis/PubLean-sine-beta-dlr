#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
case "${1:-}" in
  "") config=comparators/comparator.json; options=() ;;
  --independent) config=comparators/lean4lean.json; options=() ;;
  --paranoid) config=comparators/comparator.json; options=(--paranoid) ;;
  *) echo "Usage: $0 [--independent|--paranoid]" >&2; exit 2 ;;
esac
[[ $# -le 1 ]] || exit 2
python3 verification/check.py
exec lake comparator --config "$config" "${options[@]}"
