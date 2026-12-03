# JCHENG Ecosystem 0.3.0-rc.1

- **Channel:** release-candidate
- **Date:** 2026-12-03
- **Manifest:** [`ecosystem-0.3.0-rc.1.json`](ecosystem-0.3.0-rc.1.json)
- **Predecessor:** Baseline 1 offline integration (2026-11-28)
- **Deployment readiness:** **NOT READY**

This is the first machine-readable ecosystem release record. It does not create
or move a Git tag, and it does not publish a GitHub Release. It records the
cross-repository combination that the release audit evaluated.

## Post-merge rebind (2026-12-03)

The manifest is rebound to the merged `origin/main` SHAs after the governance,
tooling, declaration, lock and devices-candidate merges: `.github` `5ecd5b9`,
`jcheng-ops` `f94e93c`, `jcheng-interfaces` `be465b5`, `jcheng-devices`
`d5ec428` (0.2.0), `jcheng-scenarios` `56b4075`, `jcheng-system` `bdd5c9e`,
`jcheng-perception` `a5a0fc9`. `release verify` reports 0 errors.

The system lock refresh (#142) closes C-02. `jcheng-devices` 0.2.0 is tagged
`v0.2.0` at `d5ec428`; `jcheng-scenarios` 0.1.1 is tagged `v0.1.1` at `370b5a5`,
with the catalog version still `0.1.0` (B-15 decoupled). Both have draft GitHub
Releases with `SHA256SUMS`; neither is published.

## What this candidate contains

| Layer | Repositories | Version |
|---|---|---|
| L1 contracts | `jcheng-interfaces` | 0.8.0 (`v0.8.0`) |
| L2 runtime | `jcheng-system` | 0.3.0 |
| L3 capabilities | perception 0.2.0, mobile 0.1.0, teleop 0.4.0, learning 0.3.0, devices 0.2.0, manipulation 1.0.0 (frozen) | mixed |
| L4 applications | studio 0.11.0, applications 0.2.0 | mixed |
| Side planes | scenarios 0.1.1, simulation 0.2.0, benchmark 0.2.0, research 0.1.0, ops 0.1.0 | mixed |

The ecosystem version is deliberately **not** the maximum or minimum of the
repository versions. It follows the roadmap phase: 0.3.0 is "initial hardware
integration and data loop", which is in progress, hence `rc.1`.

## Verified scope

- Offline and mock integration: complete for the Baseline 1 scope.
- Contracts: `jcheng-interfaces` 0.8.0 tagged with a reproducible manifest hash.
- Hardware: single-session, platform-scoped evidence on ArmPi Ultra and PiPER X
  (one supervised pick/place, 10/10 hover, five SERVO sessions, one fused run,
  one Studio `JOINT_STEP`).
- CI: all 16 repositories have workflows; recent default-branch runs are green.

## Wave C/D rebind (2026-12-03)

Wave C and D release candidates merged: `jcheng-studio` 0.11.0,
`jcheng-teleop` 0.4.0, `jcheng-applications` 0.2.0, `jcheng-benchmark` 0.2.0,
`jcheng-system` 0.3.0, `jcheng-perception` 0.2.0. `jcheng-learning` 0.3.0 and
`jcheng-simulation` 0.2.0 remain open PRs. No tag or Release was created for
these versions; the manifest pins the current main commits.

## Tags recorded (2026-12-03)

| Repository | Tag | Commit |
|---|---|---|
| `jcheng-devices` | `v0.2.0` | `d5ec428` |
| `jcheng-scenarios` | `v0.1.1` | `370b5a5` |
| `jcheng-benchmark` | `v0.2.0` | `db281be` |
| `jcheng-applications` | `v0.2.0` | `b3f1bca` |
| `jcheng-teleop` | `v0.4.0` | `b696eac` |
| `jcheng-learning` | `v0.3.0` | `5c31ed3` |
| `jcheng-simulation` | `v0.2.0` | `faf7e12` |
| `jcheng-studio` | `v0.11.0` | `89e32ef` |
| `jcheng-system` | `v0.3.0` | `4e33e69` |
| `jcheng-perception` | `v0.2.0` | `5966847` |

Each tag has a draft GitHub Release with `SHA256SUMS`; none is published.
The main branches carry post-tag commits (studio 3, system 5, perception 12,
learning 2, devices 1 at this writing); the manifest pins main and records the
tag as the rollback reference, so a tag citation must state its commit.

## Known limitations (release blockers)

1. No cross-repository release QA; every repository acceptance is self-assessed
   with `Reviewer: pending`.
2. ~~`jcheng-system` lockfile module SHAs are stale.~~ Closed on 2026-12-03 by
   #142; `verify_lock` reports `LOCK OK`.
3. Hardware evidence is single-run; stop latency, seating and repeatability are
   unmeasured.
4. Perception carries an explicit interfaces contract waiver.
5. Five consumers pin an older interfaces release (0.3 or 0.5).
6. ~~`jcheng-devices` and `jcheng-scenarios` declare a `system_api` range that
   excludes the current API `0.1.0`.~~ Fixed on 2026-12-03.
7. Mobile and research remain untagged. Perception is tagged with an explicit interfaces waiver (owner decision, 2026-12-03).

## Promotion rule

`0.3.0-rc.1` becomes `stable` only after: a regenerated system lock, an
independent cross-repository QA pass, hardware repeatability evidence for the
named scenarios, and owner approval. Until then, deployment remains not ready.
