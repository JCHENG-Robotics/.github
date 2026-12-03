# Release Management Policy

Status: **Active (advisory)** · Owner: JCHENG-Robotics · Applies to: all repositories

This policy extends [`release-train.md`](release-train.md) and the Controlled Git
Operations policy in [`controlled-git-operations.md`](controlled-git-operations.md).
It adds repository-level release preparation and the ecosystem release registry in
[`releases/`](../releases/README.md). It does not relax any existing gate.

## 1. Two-layer versioning

| Layer | Owner | Fact source | Cadence |
|---|---|---|---|
| Repository | each repository | `VERSION`, `CHANGELOG.md`, Git tag | independent |
| Ecosystem | `.github` + `jcheng-ops` | `releases/ecosystem-<version>.json` | per validated baseline |

The ecosystem version is not the maximum or minimum of repository versions and
must never force a repository bump. A repository with no substantive change does
not release.

## 2. Repository release rules

- SemVer 2.0.0 + Keep a Changelog 1.1.0. `VERSION` is the only machine-readable
  version source; `pyproject.toml`, `package.xml`, `capability.yaml` and
  `interface_manifest.json` must agree with it.
- `0.y.z`: a new capability or a changed contract hash bumps `y`; fixes and docs
  bump `z`; a removal or semantic break bumps `y` and is recorded in
  `CHANGELOG.md` under **Changed** with a migration note.
- `>=1.0.0`: a removal or semantic break bumps the major version.
- A release updates `VERSION`, `CHANGELOG.md`, `README.md` version claims and
  the tag together. The tag is created only after the preparation PR is merged.
- Tags are immutable. Never move, delete or re-create a tag.
- A GitHub Release is created only from a tag, through the existing
  `reusable-release.yml` path, and only after owner authorization.

## 3. Release readiness states

Every release preparation records exactly one state per repository:

| State | Meaning |
|---|---|
| `Development Complete` | Code merged; no release claim |
| `Offline Verified` | Offline/mock/simulation evidence linked |
| `Integration Verified` | Cross-component integration evidence linked |
| `Hardware Verified` | Named scope passed on named hardware, with evidence path and date |
| `Release Ready` | Version declarations consistent, CHANGELOG complete, CI green, independent QA recorded |
| `Deployment Ready` | Approved stable manifest plus runbook and rollback drill |

States are cumulative but never inferred. `Hardware Verified` does not imply
`Release Ready`; `Release Ready` does not imply `Deployment Ready`.

## 4. Every substantive PR

The PR template must answer:

- Does this change the version? If yes, which bump and why.
- Does it change a cross-repository contract or runtime behaviour?
- Does it require a CHANGELOG entry?
- Does it add or invalidate verification evidence?
- Does it change the ecosystem release manifest?
- Does it introduce a release blocker?

Documentation-only, test-only and CI-only PRs may answer "no" to all six.

## 5. Release preparation checklist

Before a Release Preparation PR:

1. Classify every Unreleased entry (feat, fix, breaking, security, contract,
   refactor, performance, test, docs, data, experimental).
2. Choose the next version from the classification, not from commit count.
3. Update `VERSION` and every duplicate declaration.
4. Rewrite `CHANGELOG.md` with the released version and date.
5. Update `README.md`, `ROADMAP.md`, `ACCEPTANCE.md` claims.
6. Run the repository gate and the cross-repository compatibility check.
7. Record evidence paths and dates; mark unknown states as `Unknown`.

The PR does not create the tag. Tagging follows merge and independent QA.

## 6. Ecosystem manifest rules

An ecosystem manifest may be generated at any time in dry-run mode. It may be
merged only when:

- every entry has a real `commit_sha` equal to `origin/main` or a tag;
- every `contract_hash` matches the tagged `interface_manifest.json`;
- every evidence path exists in the named repository;
- `deployment_readiness` is `not_ready` unless a stable release was approved.

A manifest records what was verified. It never promotes an unverified repository
to `verified`.

## 7. Tooling rollout

`jcheng-ops release` commands are read-only and advisory:

| Phase | Behaviour |
|---|---|
| Now | Reports and warnings only; no CI failure |
| After one release cycle | Warning annotations on PRs |
| After two clean cycles | Required consistency check on release PRs only |

No release command may create a tag, publish a Release, push, or touch hardware,
ROS, DDS or a device. A red consistency report blocks a release PR, not normal
development.

## 8. Ownership and exceptions

- `.github` owns this policy and the ecosystem registry schema.
- `jcheng-ops` owns the read-only audit tooling.
- Each repository owner approves its own Release Preparation PR.
- Contract changes still require the `jcheng-interfaces` review process.
- An exception is recorded in the release notes with an owner, scope and expiry.
  It is never silent.

## 9. What this policy does not authorize

It does not authorize merging a PR, creating a tag or Release, changing branch
protection, deploying to hardware, or claiming `Deployment Ready`. Those remain
Board decisions under Controlled Git Operations.
