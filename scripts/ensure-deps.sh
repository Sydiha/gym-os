#!/usr/bin/env bash
# Run `npm ci` only when node_modules is missing or out of date.
set -euo pipefail
cd "$(dirname "$0")/.."
stamp=node_modules/.deps-stamp
want="$(node -v) $(sha256sum package-lock.json | cut -d' ' -f1)"
if [[ -f $stamp && "$(<"$stamp")" == "$want" ]]; then
  echo "Dependencies up to date."
  exit 0
fi
npm ci --no-audit --no-fund
printf '%s\n' "$want" > "$stamp"
