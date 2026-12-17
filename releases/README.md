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
| `0.4.0-rc.1` | release-candidate | 2026-12-17 | Candidate scope per summary; every entry partially verified, deployment NOT ready; no tag or GitHub Release |
| `0.3.0-rc.1` | release-candidate | 2026-12-03 | Partially verified; deployment NOT ready |

There is **no stable ecosystem release** and **no v1.0**. The ecosystem has no
production claim.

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
```

Semantic verification (commit SHA, tag, contract hash, evidence paths) is
performed by `jcheng-ops`:

```bash
python3 -m engineering release verify --manifest releases/ecosystem-0.4.0-rc.1.json
```

The verifier is read-only. It never creates a tag, a GitHub Release or a push.

## Status vocabulary

`validation_status` uses the repository vocabulary: `verified`,
`partially_verified`, `unverified`, `unknown`. It always describes the
**declared scope** of that repository, not the ecosystem. A `verified` offline
declaration does not imply hardware or deployment readiness.

`deployment_readiness` is one of `ready`, `not_ready`, `not_applicable`,
`unknown`. Only an approved stable manifest may carry `ready`.
