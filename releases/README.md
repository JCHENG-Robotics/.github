# Ecosystem releases

This directory is the machine-readable release registry for the JCHENG ecosystem.
It is the **second layer** of versioning:

1. Each repository owns its own `VERSION`, `CHANGELOG.md` and Git tag.
2. An ecosystem release records the exact cross-repository combination that was
   validated together. It never overrides a repository version.

The registry replaces no existing fact source. It cites the repository tags and
commits and extends the frozen Baseline 1 record in
[`docs/baseline1/42-baseline1-manifest.md`](../docs/baseline1/42-baseline1-manifest.md),
which stays as the historical 2026-11-28 evidence snapshot.

## Files

| Path | Purpose |
|---|---|
| `schema/ecosystem-release.v1.schema.json` | JSON Schema (draft 2020-12) |
| `ecosystem-<version>.json` | One manifest per recorded ecosystem release |
| `ecosystem-<version>.md` | Human-readable release notes for the same manifest |
| `corrections/<version>.original.json` | Preserved pre-correction manifest (historical evidence) |
| `corrections/<version>.correction.json` | Correction record: downgrades, missing evidence, reviewer status, re-upgrade requirements |

## Channels

| Channel | Purpose | Hardware allowed |
|---|---|---|
| `development` | Daily integration, contract experiments | No |
| `experimental` | Single-feature validation | No |
| `release-candidate` | Cross-repository acceptance | Supervised only |
| `stable` | Frozen deployment baseline | Yes, per runbook |

A manifest is created only after the corresponding repositories have their own
tags and evidence. A repository version is never inferred from the ecosystem
version.

## Current records

| Ecosystem version | Channel | Date | Status |
|---|---|---|---|
| `0.4.0-rc.1` | release-candidate | 2026-12-17 | **Corrected 2026-12-19**: `partially_verified`; offline verified, integration/hardware **not verified** (no primary E09-E11 records), reviewer pending; every entry partially verified, deployment NOT ready; no tag or GitHub Release |
| `0.3.0-rc.1` | release-candidate | 2026-12-03 | Partially verified; deployment NOT ready |

There is **no stable ecosystem release** and **no v1.0**. The ecosystem has no
production claim.

## Correction record (0.4.0-rc.1)

The original `ecosystem-0.4.0-rc.1.json` claimed
`validation_summary.status: verified`, `integration_verified: true` and
`hardware_verified: true` without primary E09/E10/E11 records or reviewer
sign-off, and asserted benchmark E11 hardware / provisional-signed thresholds
that the pinned `jcheng-benchmark` repository contradicts (Audit V2 P0 F2-0002,
F2-0003). The original is preserved byte-for-byte at
[`corrections/ecosystem-0.4.0-rc.1.original.json`](corrections/ecosystem-0.4.0-rc.1.original.json)
and is the verifier negative case. The correction record is
[`corrections/ecosystem-0.4.0-rc.1.correction.json`](corrections/ecosystem-0.4.0-rc.1.correction.json).

The corrected manifest sets `status: partially_verified`,
`integration_verified: false`, `hardware_verified: false`, keeps offline
verification only, and lists the missing E09-E11 items, the pending reviewer
status and the benchmark draft/no-hardware contradiction. Re-upgrading to
`verified` requires checkable primary records (path, commit, SHA-256) and
approved reviewer sign-off; the validator derives the summary from evidence and
rejects any stronger hand-entered claim.

## Validation

```bash
# Structural validation (requires jsonschema)
python3 - <<'PY'
import json, jsonschema
schema = json.load(open("releases/schema/ecosystem-release.v1.schema.json"))
data = json.load(open("releases/ecosystem-0.4.0-rc.1.json"))
jsonschema.validate(data, schema)
print("valid")
PY

# Summary derived from evidence + semantic checks (schema, paths, reviewer,
# hardware/integration claims). The preserved original must fail.
bash scripts/check_release_manifests.sh
bash scripts/check_release_manifests.sh --manifest releases/corrections/ecosystem-0.4.0-rc.1.original.json
bash scripts/check_release_manifests.sh --derive-summary --manifest releases/ecosystem-0.4.0-rc.1.json
bash scripts/test_check_release_manifests.sh
```

`scripts/check_release_manifests.sh` is read-only and derives
`validation_summary` from top-level evidence references, repository entry
statuses and the dated acceptance reviewer record; it is run by
`scripts/check_org_files.sh`. Commit/tag/contract verification against trusted
Git facts is additionally performed by `jcheng-ops`:

```bash
python3 -m engineering release verify --manifest releases/ecosystem-0.4.0-rc.1.json
```

The verifiers are read-only. They never create a tag, a GitHub Release or a push.

## Status vocabulary

`validation_status` uses the repository vocabulary: `verified`,
`partially_verified`, `unverified`, `unknown`. It always describes the
**declared scope** of that repository, not the ecosystem. A `verified` offline
declaration does not imply hardware or deployment readiness.

`deployment_readiness` is one of `ready`, `not_ready`, `not_applicable`,
`unknown`. Only an approved stable manifest may carry `ready`.
