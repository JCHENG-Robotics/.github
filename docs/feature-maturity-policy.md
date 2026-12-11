# Feature maturity policy

> Status: **advisory proposal** (ESS-20261211-G1) · Owner: `.github` ·
> Applies to: every repository with user-visible capability.
> This policy **extends** [`../docs/evidence.md`](evidence.md) and
> [`release-management-policy.md`](release-management-policy.md). It does not
> replace repository `ACCEPTANCE.md`, the release registry, or any safety gate.
> Where this document and an existing rule disagree, the stricter rule wins.

## 1. Why a feature-level dimension

The organization status vocabulary mixes four different questions: how far a
capability is delivered, how mature it is, what was actually measured, and
whether it is safe to deploy. A single repository-level `Experimental` label
therefore cannot describe a repository that ships a mature offline validator
next to an unvalidated hardware path.

This policy adds a **feature-level maturity** dimension as an orthogonal field.
It does **not** reinterpret the existing labels in historical records. Existing
`Frozen`, `Hardware verified`, `Offline verified`, `Experimental`, `Planned`,
`Dormant`, `Conditional`, `Not ready`, `Inconclusive` and `Legacy` claims keep
their original meaning and remain historical evidence. A new `stable` claim is
never inferred from an old `Offline verified` label.

## 2. Orthogonal fields

Every registered feature records these fields independently:

| Field | Values | Meaning |
|---|---|---|
| `delivery_status` | `not_started`, `planned`, `in_progress`, `complete` | How far the implementation is. |
| `maturity` | `experimental`, `alpha`, `beta`, `release_candidate`, `stable`, `null` | Software maturity **for a named scope and revision**. |
| `verification_status` | `verified`, `partially_verified`, `unverified`, `inconclusive`, `unknown` | What the evidence supports. |
| `support_status` | `proposed`, `active`, `frozen`, `deprecated`, `retired`, `dormant`, `unknown` | Owner support and compatibility intent. |
| `release_status` | existing release vocabulary | Fact of a tag/manifest; not readiness. |
| `deployment_readiness` | existing `ready`/`not_ready`/`not_applicable`/`unknown` | Deployment gate; offline features are usually `not_applicable`. |
| `scope` | mode, platforms, environment, included, excluded | What the claim covers. |
| `evidence` | list of L0–L5 records | What was measured, where, with which result. |

`maturity` is `null` for capabilities that do not exist yet
(`delivery_status` `not_started`/`planned`). `stable` is not a synonym for
`Frozen`; `Frozen` is a support/release state.

## 3. Maturity ladder

| State | Outward meaning | Minimum requirements (all for the declared scope) |
|---|---|---|
| `experimental` | Exploratory; API/behaviour may change | Entry point or design exists; limitations stated; must not present as usable. |
| `alpha` | Runnable in a development environment | Real implementation, minimal user path, basic positive/negative tests, usage note. |
| `beta` | Feature is substantially complete in scope | Public interface clear; error handling, dependencies, install and representative integration tests pass; known limits listed. |
| `release_candidate` | Stable candidate; scope frozen | All `beta` requirements; no open in-scope P0/P1 blocker; locked version and test config; regression, compatibility and clean-environment acceptance pass; approval or independent review pending. |
| `stable` | Supported and repeatable for a version, scope and environment | All `release_candidate` requirements; independent review; maintenance and compatibility promise; reproduction record; scope-relevant evidence; owner approval bound to an immutable approved artifact/version. |

A feature with sufficient evidence may advance through several levels at once,
but every intermediate gate must still be satisfied. Coverage numbers, a higher
version number, or a label alone never justify advancement.

## 4. Evidence

Evidence keeps the existing L0–L5 definitions from
[`evidence.md`](evidence.md). Evidence levels are **not** a cumulative ladder:
an L5 record does not prove L1/L2. Each evidence record names its level, method,
scope mode, outcome, tested commit, environment, reproduction command, and a
path or artifact URI (with `sha256` when a file is cited).

Rules:

1. Non-pass outcomes (`fail`, `inconclusive`, `not_run`) are recorded, never
   deleted.
2. A `stable` offline feature needs at least one passing L0/L1/L2 record.
   L5 hardware evidence alone cannot make an offline feature `stable`.
3. Evidence from one platform, revision, or scope is never borrowed for
   another. Cross-scope use is a verification error.
4. Historical evidence stays as written; new evidence is added.

## 5. Advancement gates (G0–G9)

G0–G9 extend, and never relax, `ACCEPTANCE.md`. Each gate records
`PASS`/`FAIL`/`BLOCKED`/`NOT_RUN`/`NOT_APPLICABLE`. `NOT_APPLICABLE` requires a
non-empty reason and review. G9 (hardware/safety) applies only to physical
platforms and cannot be self-approved under ESS-20261211-G1.

## 6. Approval

`stable` requires `approval.decision == approved` with a non-null
`owner_approval_ref` bound to a revision and scope, plus an independent
`review.decision == approved`. These are records, not booleans. The
`jcheng-ops maturity` auditor is advisory and read-only; it can flag a missing
approval but can never grant one.

## 7. Compatibility

`capability.yaml`, the release schema and consumer pins remain the contract
authority. This policy adds a separate registry and does not reload the existing
`status` field. Any breaking change to an existing schema requires an ADR, a
migrator, dual-read compatibility tests and consumer acceptance before it is
adopted.

## 8. Migration of historical labels

Old labels remain legacy claims. A feature may cite them as context but must
re-earn `maturity` under this policy. No automated mapping from `Offline
verified` to `stable` exists, and none is added here.
