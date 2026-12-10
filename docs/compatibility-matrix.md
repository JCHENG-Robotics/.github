# Cross-repository compatibility matrix

Status: **advisory**, generated from the 2026-12-10 `origin/main` baseline.
Owner: `.github` (policy) · Verifier: `jcheng-ops release compatibility` (read-only).

This matrix records declared compatibility. It does not authorize a version
upgrade and does not replace a runtime test.

## 1. Contract versions

| `jcheng-interfaces` | Tag | `contract_hash` |
|---|---|---|
| 0.1.0 | `v0.1.0` | `sha256:0b8d72ce…` |
| 0.2.0 | `v0.2.0` | `sha256:afca22a4…` |
| 0.3.0 | `v0.3.0` | `sha256:8bc92d18…` |
| 0.5.0 | `v0.5.0` | `sha256:d2185f40…` |
| 0.6.0 | `v0.6.0` | `sha256:60e9afd2…` |
| 0.7.0 | `v0.7.0` | `sha256:6919c437…` |
| 0.8.0 | `v0.8.0` | `sha256:bbaf1edc…` |
| 0.9.0 | `v0.9.0` | `sha256:e2688e93…` |

## 2. Consumers

| Repository | Interfaces range | Declared hash | Runtime IDL | Verdict |
|---|---|---|---|---|
| `jcheng-system` | `>=0.9,<0.10` | `e2688e93…` | full | compatible |
| `jcheng-studio` | `>=0.9,<0.10` | `e2688e93…` | HTTP/WS | compatible |
| `jcheng-applications` | `>=0.9,<0.10` | `e2688e93…` | HTTP/WS | compatible |
| `jcheng-teleop` | `>=0.9,<0.10` | `e2688e93…` | `TeleopCommand` (reserved) | compatible |
| `jcheng-learning` | `>=0.5,<0.6` | `d2185f40…` | `SkillIntent` | pinned-behind, low risk |
| `jcheng-mobile` | `>=0.8,<0.9` | `bbaf1edc…` | none | compatible (intent-only) |
| `jcheng-devices` | `>=0.3,<0.4` | `8bc92d18…` | none | pinned-behind, declarative |
| `jcheng-skills` | `>=0.9,<0.10` | `e2688e93…` | none | compatible (offline candidate) |
| `jcheng-scenarios` | `>=0.3,<0.4` | `8bc92d18…` | none | pinned-behind, declarative |
| `jcheng-simulation` | `>=0.3,<0.4` | `8bc92d18…` | none (domain 43) | pinned-behind, declarative |
| `jcheng-perception` | no pin | — | own messages | known waiver |
| `jcheng-benchmark` | none | — | none | no contract |
| `jcheng-ops` | none | — | HTTP only | no contract |
| `jcheng-research` | none | — | none | no contract |

## 3. System API

`jcheng-system/configs/api.yaml` declares `api_version: "0.1.0"`.

| Consumer | `system_api` | Verdict |
|---|---|---|
| mobile, simulation, learning, studio, applications, teleop | `>=0.1,<0.2` | compatible |
| devices, scenarios | `>=0.1,<0.2` | compatible (C-01 fixed in #14/#13) |

C-01 was fixed on 2026-12-03 (`jcheng-devices` #14, `jcheng-scenarios` #13).
The corrected range is `>=0.1,<0.2`.

## 4. Lockfile (C-02)

`jcheng-system` #162 migrated `configs/contract.yaml` and
`locks/ecosystem.lock.yaml` to interfaces v0.9.0 (`0dc7f73`,
`sha256:e2688e93…`) on 2026-12-07, and `jcheng-applications`, `jcheng-studio`
and `jcheng-teleop` carry `>=0.9,<0.10` in the lock. `tools/verify_lock.py`
reports `LOCK OK` on the recorded system main.

One advisory inconsistency is open: the lock records `jcheng-mobile` at
`>=0.9,<0.10`, while `jcheng-mobile` main still declares `>=0.8,<0.9`
(`bbaf1edc…`) in its `capability.yaml`. Mobile imports no changed message, so
this is a lock/prose mismatch to reconcile, not a runtime break. It is recorded
here rather than fixed outside this documentation change.

## 5. Runtime relationships

| Relationship | State |
|---|---|
| System ↔ Perception | partially verified (single scenario, domain 0) |
| System ↔ Mobile | unverified; motion/navigation absent |
| Studio ↔ System gateway | verified for one supervised `JOINT_STEP` |
| Teleop ↔ System | offline; reserved stream not published |
| Learning ↔ System | mock closed loop only |
| Devices/Scenarios ↔ runtime | declaration only |
| Simulation ↔ Benchmark | offline; benchmark suite unrun |

## 6. Rules

- Compatibility is declared per consumer; the ecosystem does not force a
  uniform interfaces version.
- A `pinned-behind` consumer is not a defect by itself. It becomes one when a
  changed message it imports also changes its ROS 2 type hash.
- Any contract change requires a new `jcheng-interfaces` tag, a regenerated
  `interface_manifest.json`, and matching `configs/contract.yaml` and lock
  updates.
- `jcheng-ops release compatibility` is the reproducible check; this page is the
  human summary.
