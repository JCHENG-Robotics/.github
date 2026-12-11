#!/usr/bin/env bash
# Advisory feature-registry and evidence check for the JCHENG ecosystem.
#
# Read-only. Reuses jcheng-ops maturity/release tooling; adds no new governance
# engine. Exits non-zero only on hard errors so it can be advisory in CI.
#
# Usage:
#   features/verify.sh <workspace-root> [as-of-date]
set -euo pipefail

WS="${1:?usage: features/verify.sh <workspace-root> [as-of-date]}"
AS_OF="${2:-}"

run() { echo "+ $*"; "$@"; }

# 1. Maturity semantic validation over the governed registry set.
run python3 -m engineering maturity verify \
  --workspace "$WS" \
  --registry-dir "$WS/.github/features/registries" \
  --schema "$WS/.github/schemas/feature-registry.v1.schema.json" \
  --output "$WS/.github/features/reports/maturity-report.json"

# 2. Waiver expiry + lock integrity (only if the system checkout is present).
if [ -f "$WS/jcheng-system/tools/verify_lock.py" ]; then
  if [ -n "$AS_OF" ]; then
    run python3 "$WS/jcheng-system/tools/verify_lock.py" --as-of "$AS_OF" --module-root "$WS"
  else
    run python3 "$WS/jcheng-system/tools/verify_lock.py" --module-root "$WS"
  fi
fi

# 3. Historical release manifest verification (read-only).
if [ -f "$WS/.github/releases/ecosystem-0.3.0-rc.1.json" ]; then
  run python3 -m engineering release verify \
    --manifest "$WS/.github/releases/ecosystem-0.3.0-rc.1.json" --root "$WS"
fi

echo "feature registry checks complete"
