#!/usr/bin/env bash
# Tests for scripts/check_release_manifests.sh.
# The preserved original 0.4.0-rc.1 manifest is the negative case; the
# corrected manifest is the positive case; re-upgrading requires checkable
# hardware evidence and reviewer sign-off.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CHECK="$ROOT/scripts/check_release_manifests.sh"
ORIGINAL="$ROOT/releases/corrections/ecosystem-0.4.0-rc.1.original.json"
CORRECTED="$ROOT/releases/ecosystem-0.4.0-rc.1.json"
CORRECTION="$ROOT/releases/corrections/ecosystem-0.4.0-rc.1.correction.json"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# Pending-review root isolates tests from the live acceptance record.
pending_root="$tmp/pending-root"
mkdir -p "$pending_root/acceptance" "$pending_root/dev" \
  "$pending_root/releases/corrections" "$pending_root/releases/schema"
cp "$ROOT/dev/piper-fixed-cell-offline.sh" "$pending_root/dev/"
cp "$ROOT/releases/corrections/"*.json "$pending_root/releases/corrections/"
cp "$ROOT/releases/schema/"* "$pending_root/releases/schema/"
printf '{"reviewer":"pending","result":"inconclusive"}\n' >"$pending_root/acceptance/ecosystem-2026-12-17.json"
printf '{"reviewer":"pending","result":"inconclusive"}\n' >"$pending_root/acceptance/ecosystem-2026-12-03.json"

pass=0
fail=0

# 1. Corrected manifest is accepted.
set +e
bash "$CHECK" --manifest "$CORRECTED" --root "$pending_root" >"$tmp/corrected.out" 2>&1
code=$?
set -e
if [[ "$code" -eq 0 ]] && grep -q "status=partially_verified" "$tmp/corrected.out"; then
  echo "PASS: corrected manifest accepted"
  pass=$((pass + 1))
else
  echo "FAIL: corrected manifest rejected (exit $code)"
  sed 's/^/  /' "$tmp/corrected.out"
  fail=$((fail + 1))
fi

# 2. Preserved original contradictory manifest is rejected.
set +e
bash "$CHECK" --manifest "$ORIGINAL" --root "$pending_root" >"$tmp/original.out" 2>&1
code=$?
set -e
if [[ "$code" -ne 0 ]] && grep -q "SUMMARY-OVERCLAIM-STATUS" "$tmp/original.out" \
    && grep -q "SUMMARY-OVERCLAIM-HARDWARE_VERIFIED" "$tmp/original.out" \
    && grep -q "SUMMARY-VERIFIED-NO-REVIEWER-SIGNOFF" "$tmp/original.out" \
    && grep -q "SUMMARY-UNSUPPORTED-HARDWARE-CLAIM" "$tmp/original.out"; then
  echo "PASS: original manifest rejected (exit $code)"
  pass=$((pass + 1))
else
  echo "FAIL: original manifest was not rejected as expected (exit $code)"
  sed 's/^/  /' "$tmp/original.out"
  fail=$((fail + 1))
fi

# 3. Previous 0.3.0-rc.1 manifest remains accepted when its external
#    hardware/integration/mock references are checkable in a workspace.
legacy_ws="$tmp/legacy-workspace"
mkdir -p "$legacy_ws/jcheng-system/deploy/piper-cell/evidence/20261201_pick_place" \
  "$legacy_ws/jcheng-perception/evidence/servo_fusion_20261202" \
  "$legacy_ws/jcheng-learning/evidence/20261130_m3-closed-loop" \
  "$legacy_ws/jcheng-studio/evidence/20261201_piper_m4"
for path in \
  "$legacy_ws/jcheng-system/deploy/piper-cell/evidence/20261201_pick_place/trial.jsonl" \
  "$legacy_ws/jcheng-perception/evidence/servo_fusion_20261202/report.json" \
  "$legacy_ws/jcheng-learning/evidence/20261130_m3-closed-loop/report.json" \
  "$legacy_ws/jcheng-studio/evidence/20261201_piper_m4/report.json"; do
  echo '{"trial_id":"trial-001","success":true}' >"$path"
done
set +e
bash "$CHECK" --manifest "$ROOT/releases/ecosystem-0.3.0-rc.1.json" \
  --root "$ROOT" --workspace "$legacy_ws" >"$tmp/legacy.out" 2>&1
code=$?
set -e
if [[ "$code" -eq 0 ]]; then
  echo "PASS: 0.3.0-rc.1 manifest accepted"
  pass=$((pass + 1))
else
  echo "FAIL: 0.3.0-rc.1 manifest rejected (exit $code)"
  sed 's/^/  /' "$tmp/legacy.out"
  fail=$((fail + 1))
fi

# 4. Derivation reports the unverified scope for the corrected manifest.
bash "$CHECK" --derive-summary --manifest "$CORRECTED" --root "$pending_root" >"$tmp/derived.json" 2>&1
set +e
python3 - "$tmp/derived.json" <<'PY'
import json, sys
payload = json.load(open(sys.argv[1]))
derived = payload["derived"]
assert derived["status"] == "partially_verified", derived
assert derived["offline_verified"] is True, derived
assert derived["integration_verified"] is False, derived
assert derived["hardware_verified"] is False, derived
assert payload["reviewer"]["reviewer"] == "pending", payload["reviewer"]
assert payload["reviewer"]["approved"] is False, payload["reviewer"]
PY
code=$?
set -e
if [[ "$code" -eq 0 ]]; then
  echo "PASS: derive-summary reports partially_verified and hardware=false"
  pass=$((pass + 1))
else
  echo "FAIL: derive-summary mismatch"
  fail=$((fail + 1))
fi

# 5. Correction record preserves hashes and lists missing E09-E11 evidence.
set +e
python3 - "$ORIGINAL" "$CORRECTED" "$CORRECTION" <<'PY'
import hashlib, json, sys
from pathlib import Path
def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()
original, corrected, correction = sys.argv[1:4]
record = json.loads(Path(correction).read_text(encoding="utf-8"))
assert record["original"]["sha256"] == sha(original)
assert record["corrected"]["sha256"] == sha(corrected)
missing_text = json.dumps(record["missing_evidence"])
for item in ("E09", "E10", "E11", "site pilot runner"):
    assert item.lower() in missing_text.lower(), item
assert record["reviewer"]["status"] == "pending"
assert record["corrected"]["validation_summary"] == {
    "status": "partially_verified",
    "offline_verified": True,
    "integration_verified": False,
    "hardware_verified": False,
}
PY
code=$?
set -e
if [[ "$code" -eq 0 ]]; then
  echo "PASS: correction record hashes, missing items and reviewer status"
  pass=$((pass + 1))
else
  echo "FAIL: correction record check"
  fail=$((fail + 1))
fi

# 6. A re-upgrade with hand-edited verified flags but no primary evidence /
#    sign-off is rejected even if repository entries are all marked verified.
python3 - "$CORRECTED" "$tmp/overclaim.json" <<'PY'
import json, sys
data = json.load(open(sys.argv[1]))
data["validation_summary"]["status"] = "verified"
data["validation_summary"]["integration_verified"] = True
data["validation_summary"]["hardware_verified"] = True
for repo in data["repositories"]:
    repo["validation_status"] = "verified"
json.dump(data, open(sys.argv[2], "w"), indent=2)
PY
set +e
bash "$CHECK" --manifest "$tmp/overclaim.json" --root "$pending_root" >"$tmp/overclaim.out" 2>&1
code=$?
set -e
if [[ "$code" -ne 0 ]] && grep -q "SUMMARY-VERIFIED-NO-HARDWARE-EVIDENCE" "$tmp/overclaim.out" \
    && grep -q "SUMMARY-VERIFIED-NO-REVIEWER-SIGNOFF" "$tmp/overclaim.out"; then
  echo "PASS: hand-edited verified upgrade rejected"
  pass=$((pass + 1))
else
  echo "FAIL: hand-edited verified upgrade not rejected (exit $code)"
  sed 's/^/  /' "$tmp/overclaim.out"
  fail=$((fail + 1))
fi

# 7. Re-upgrade succeeds only with an existing primary hardware record and an
#    approved reviewer acceptance record in a checkable root.
up_root="$tmp/upgrade-root"
mkdir -p "$up_root/dev" "$up_root/acceptance" "$up_root/releases/evidence"
cp "$ROOT/dev/piper-fixed-cell-offline.sh" "$up_root/dev/piper-fixed-cell-offline.sh"
echo '{"trial_id":"trial-001","raw":true}' >"$up_root/releases/evidence/e11-raw.jsonl"
echo '{"integration":"mock-chain","checked":true}' >"$up_root/releases/evidence/integration.json"
echo '{"reviewer":"independent-qa","result":"pass"}' >"$up_root/acceptance/ecosystem-2026-12-17.json"
python3 - "$CORRECTED" "$up_root/releases/upgraded.json" <<'PY'
import json, sys
data = json.load(open(sys.argv[1]))
data["validation_summary"]["status"] = "verified"
data["validation_summary"]["integration_verified"] = True
data["validation_summary"]["hardware_verified"] = True
for repo in data["repositories"]:
    repo["validation_status"] = "verified"
data["evidence_references"] = [
    {"repository": ".github", "path": "dev/piper-fixed-cell-offline.sh", "kind": "offline"},
    {"repository": ".github", "path": "releases/evidence/integration.json", "kind": "integration"},
    {"repository": ".github", "path": "releases/evidence/e11-raw.jsonl", "kind": "hardware"},
    {"repository": ".github", "path": "acceptance/ecosystem-2026-12-17.json", "kind": "report"},
]
data["validation_summary"]["notes"] = ["Re-upgrade fixture with raw evidence and approved reviewer."]
data["known_limitations"] = ["Re-upgrade fixture with a raw hardware record and approved reviewer."]
json.dump(data, open(sys.argv[2], "w"), indent=2)
PY
set +e
bash "$CHECK" --manifest "$up_root/releases/upgraded.json" --root "$up_root" >"$tmp/upgraded.out" 2>&1
code=$?
set -e
if [[ "$code" -eq 0 ]] && grep -q "status=verified" "$tmp/upgraded.out"; then
  echo "PASS: upgrade accepted with checkable primary record and reviewer sign-off"
  pass=$((pass + 1))
else
  echo "FAIL: valid upgrade rejected (exit $code)"
  sed 's/^/  /' "$tmp/upgraded.out"
  fail=$((fail + 1))
fi

# 8. Same upgrade with a missing hardware record is rejected.
rm "$up_root/releases/evidence/e11-raw.jsonl"
set +e
bash "$CHECK" --manifest "$up_root/releases/upgraded.json" --root "$up_root" >"$tmp/upgraded-missing.out" 2>&1
code=$?
set -e
if [[ "$code" -ne 0 ]] && grep -q "EVIDENCE-PATH-MISSING" "$tmp/upgraded-missing.out"; then
  echo "PASS: upgrade rejected when primary hardware record is missing"
  pass=$((pass + 1))
else
  echo "FAIL: missing hardware record not rejected (exit $code)"
  sed 's/^/  /' "$tmp/upgraded-missing.out"
  fail=$((fail + 1))
fi

# 9. An external unchecked hardware reference must not derive hardware_verified.
python3 - "$CORRECTED" "$tmp/external-hardware.json" <<'PY'
import json, sys
data = json.load(open(sys.argv[1]))
data["validation_summary"]["hardware_verified"] = True
data["evidence_references"].append(
    {"repository": "jcheng-system", "path": "nonexistent-e11.jsonl", "kind": "hardware"}
)
json.dump(data, open(sys.argv[2], "w"), indent=2)
PY
set +e
bash "$CHECK" --manifest "$tmp/external-hardware.json" --root "$pending_root" >"$tmp/external-hardware.out" 2>&1
code=$?
set -e
if [[ "$code" -ne 0 ]] && grep -q "SUMMARY-OVERCLAIM-HARDWARE_VERIFIED" "$tmp/external-hardware.out"; then
  echo "PASS: unchecked external hardware reference cannot derive hardware_verified"
  pass=$((pass + 1))
else
  echo "FAIL: unchecked external hardware reference accepted (exit $code)"
  sed 's/^/  /' "$tmp/external-hardware.out"
  fail=$((fail + 1))
fi

# 10. A non-primary script path cannot satisfy hardware evidence, and the
#     default release selection follows semantic version ordering.
python3 - "$CORRECTED" "$tmp/script-hardware.json" <<'PY'
import json, sys
data = json.load(open(sys.argv[1]))
data["validation_summary"]["hardware_verified"] = True
data["evidence_references"].append(
    {"repository": ".github", "path": "dev/piper-fixed-cell-offline.sh", "kind": "hardware"}
)
json.dump(data, open(sys.argv[2], "w"), indent=2)
PY
set +e
bash "$CHECK" --manifest "$tmp/script-hardware.json" --root "$pending_root" >"$tmp/script-hardware.out" 2>&1
code=$?
set -e
if [[ "$code" -ne 0 ]] && grep -q "HARDWARE-EVIDENCE-NOT-PRIMARY" "$tmp/script-hardware.out" \
    && grep -q "SUMMARY-OVERCLAIM-HARDWARE_VERIFIED" "$tmp/script-hardware.out"; then
  echo "PASS: script evidence rejected as non-primary hardware evidence"
  pass=$((pass + 1))
else
  echo "FAIL: script evidence accepted as hardware evidence (exit $code)"
  sed 's/^/  /' "$tmp/script-hardware.out"
  fail=$((fail + 1))
fi

sem_root="$tmp/semver-root"
mkdir -p "$sem_root/releases/corrections" "$sem_root/releases/schema" "$sem_root/dev" "$sem_root/acceptance"
cp "$pending_root/dev/piper-fixed-cell-offline.sh" "$sem_root/dev/"
cp "$pending_root/releases/corrections/"*.json "$sem_root/releases/corrections/"
cp "$pending_root/releases/schema/"* "$sem_root/releases/schema/"
cp "$pending_root/acceptance/ecosystem-2026-12-17.json" "$sem_root/acceptance/"
cp "$CORRECTED" "$sem_root/releases/ecosystem-0.4.0-rc.1.json"
python3 - "$CORRECTED" "$sem_root/releases/ecosystem-0.10.0-rc.9.json" \
  "$sem_root/releases/ecosystem-0.10.0-rc.10.json" <<'PY'
import json, sys
base = json.load(open(sys.argv[1]))
json.dump(base, open(sys.argv[2], "w"), indent=2)
bad = json.loads(json.dumps(base))
bad["validation_summary"]["hardware_verified"] = True
json.dump(bad, open(sys.argv[3], "w"), indent=2)
PY
set +e
bash "$CHECK" --root "$sem_root" >"$tmp/semver.out" 2>&1
code=$?
set -e
if [[ "$code" -ne 0 ]] && grep -q "ecosystem-0.10.0-rc.10.json" "$tmp/semver.out" \
    && grep -q "SUMMARY-OVERCLAIM-HARDWARE_VERIFIED" "$tmp/semver.out"; then
  echo "PASS: default validator selects highest semantic version numerically"
  pass=$((pass + 1))
else
  echo "FAIL: semantic version selection failed (exit $code)"
  sed 's/^/  /' "$tmp/semver.out"
  fail=$((fail + 1))
fi

echo "release manifest verification tests: $pass passed, $fail failed"
[[ "$fail" -eq 0 ]]
