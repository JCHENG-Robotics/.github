# Ecosystem changelog

All notable ecosystem-level changes are recorded here. Format based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); the ecosystem follows
[Semantic Versioning](https://semver.org/) per repository.
Repository-local changes stay in their own `CHANGELOG.md`; this file records
events that cross repository boundaries or change the ecosystem baseline.
The ecosystem has no stable version and makes no v1.0 claim. Dated entries
record cross-repository events; candidate ecosystem releases are recorded as
manifests under [`releases/`](releases/README.md) and are not product versions.

## [Unreleased]

- **2027-01-01.** Governance matches a one-person organization: a pull request
  needs its required checks, not a second approver. The organization gate drops
  its file list and the Python allowlist, the never-failing
  `feature-registry-advisory` workflow and the weekly `org-health` schedule are
  removed, and `reusable-security` no longer forbids `LICENSE` by default.

- **2026-12-19.** [Scenarios #17](https://github.com/JCHENG-Robotics/jcheng-scenarios/pull/17) merged the progress and acceptance documents for the `fixed_cell_transfer` 0.1.0 draft. The offline catalog gate reported four registered scenarios (three admitted and one draft), 24 profiles and zero errors on December 17. Site identifiers remain unconfirmed, and scenario parameters and thresholds remain unverified.

- **2026-12-19 (Audit V2 P0 correction).** Corrected [`releases/ecosystem-0.4.0-rc.1.json`](releases/ecosystem-0.4.0-rc.1.json) for findings F2-0002/F2-0003: `validation_summary.status` downgraded from `verified` to `partially_verified`, `integration_verified` and `hardware_verified` set to `false` (offline verified only), E09/E10/E11 site claims marked unverified with missing primary records/sign-off listed, and the benchmark E11 hardware/provisional-signed threshold claim withdrawn because the pinned benchmark suite is draft L3/mock with no hardware run. The original overclaim is preserved byte-for-byte at [`releases/corrections/ecosystem-0.4.0-rc.1.original.json`](releases/corrections/ecosystem-0.4.0-rc.1.original.json) with [`releases/corrections/ecosystem-0.4.0-rc.1.correction.json`](releases/corrections/ecosystem-0.4.0-rc.1.correction.json). Added `scripts/check_release_manifests.sh` (+8 tests) which derives the summary from evidence/reviewer status, rejects the original as the negative case, and is run by `scripts/check_org_files.sh`.

- **2026-12-17.** **Studio component release.** [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) was published on 2026-12-17 from the annotated tag at `fef50a69`, which is also pinned by the ecosystem candidate. ST-15, ST-16 and ST-22 closed within the Studio-side offline and mock verification scope. The December 16 supervised single-arm replay remains the Studio hardware evidence for this release. Ecosystem deployment remains not ready.

- **2026-12-17.** Recorded the ecosystem release-candidate manifest [`releases/ecosystem-0.4.0-rc.1.json`](releases/ecosystem-0.4.0-rc.1.json) ([.github #75](https://github.com/JCHENG-Robotics/.github/pull/75), [#76](https://github.com/JCHENG-Robotics/.github/pull/76), [#77](https://github.com/JCHENG-Robotics/.github/pull/77)): eight repository entries bound to merged default-branch commits, channel `release-candidate`, predecessor `0.3.0-rc.1`, interfaces v0.9.0. Every entry stays `partially_verified` and `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`); there is no stable release, tag or GitHub Release for it, and reviewer sign-off remains pending. Added the mock-only PiPER fixed-cell offline acceptance entry (`dev/piper-fixed-cell-offline.sh`, E08). Recorded E09 site admission (site arm H-V1.2-1 / S-V1.9-1, DexHand firmware 27143; hand-eye 1.1 mm / 0.23 deg, D435i base extrinsic, table plane RMS 2.05 mm; provisional identifiers/tolerances). Bound E10 stop special test (N=10, `ui_to_physical_stop` max 30.66 ms / p95 29.81 ms vs 100 ms bound, post-stop displacement <=0.03 deg) and E11 formal supervised batch (10/10 slot->tape, zero edge_only/slipped/unknown/safety_abort, DexHand camera second view) as single-session supervised site results with provisional tolerances, settle override 0.8 deg, 0 N touch force and no independent metrology; DexHand021 S-T is outside the 0.9.0 gateway contract. Studio's offline full check passed on candidate commit `fef50a69`. Deployment remains not ready.

- **2026-12-16.** [Studio v0.13.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v0.13.0) was published on 2026-12-16. [Studio #81](https://github.com/JCHENG-Robotics/jcheng-studio/pull/81) records one supervised PiPER X follower-arm session on the v0.9.0 gateway after the failed preflight. One eight-second replay completed with bus verification. A separate run aborted on the software stop. Physical e-stop, gripper or payload and UNKNOWN recovery remain outside the verified scope. Ecosystem production deployment remains blocked. [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) records a same-platform offline reimport of 179 historical episodes. It preserved 115,989 source rows and recovered 4,345 rows. Formal training admission remains pending independent review, calibration binding and action acknowledgement.

- **2026-12-16.** Synced the ecosystem documentation to the 2026-12-16 state. [.github #72](https://github.com/JCHENG-Robotics/.github/pull/72) clarified the Studio LAN workbench and desktop retirement, and [.github #68](https://github.com/JCHENG-Robotics/.github/pull/68) synced profile QC and merged OCM evidence (Simulation #45: 520 offline replay combinations, 13 reserve exceedances flagged, 40 clean frames passed; C5 remains blocked). [System #168](https://github.com/JCHENG-Robotics/jcheng-system/pull/168) binds a missing HTTP motion holder from the lease id (offline only; 699 passed; gate OK; `LOCK OK`). [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) preserves LeRobot source rows, timestamps and measurement provenance, and [Learning #79](https://github.com/JCHENG-Robotics/jcheng-learning/pull/79) requires a pinned PiPER session mapping and verifies its lineage (offline only; 477 passed, 16 skipped; gate OK). [Simulation #49](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/49) records the merged RGB-D fixture evidence (272 passed, 9 skipped; gate OK). No contract pin changed, no hardware or motion result was added, and deployment remains not ready.

- **2026-12-13.** [Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) and [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) brought the [browser-based LAN workbench](https://github.com/JCHENG-Robotics/jcheng-studio/blob/f463704578485779e91a0fb7b041d8070e1ab3ac/docs/LAN_WORKBENCH.md) into main, with shared device, capture and review navigation and a Thor review bridge. The Studio gateway retains device authority. [#64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) retired desktop package entry points on the historical packaging branch.

- **2026-12-12.** [Studio #63](https://github.com/JCHENG-Robotics/jcheng-studio/pull/63) merged to `codex/studio-unified-current` on 2026-12-12. The pinned December 12 commit contained an [Ubuntu 24.04 desktop launcher, loopback user service, and `jcheng` .deb builder](https://github.com/JCHENG-Robotics/jcheng-studio/tree/cb38bf2626f8f794fcf68151e183f8e410b9ab80/desktop). The package was unpublished. [Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) removed the packaging entry points on 2026-12-13.

- **2026-12-11.** **Studio capture and review.** [Studio #61](https://github.com/JCHENG-Robotics/jcheng-studio/pull/61) brings the Titan AGX and DexHand S‑T workspaces together with the capture and review workbenches. The new workflows have mock and offline evidence. Hardware sessions and physical replay acceptance remain open.

- **2026-12-11.** Synced the ecosystem documentation to the 2026-12-11 state. [.github #69](https://github.com/JCHENG-Robotics/.github/pull/69) adds the advisory feature-maturity policy, ADR-0001, the v1 registry schema and 17 repository registries (20 features, eight recorded `stable` with owner approval), persists G2/G3 evidence and adds a non-blocking `feature-registry-advisory` workflow. [Ops #85](https://github.com/JCHENG-Robotics/jcheng-ops/pull/85) adds the read-only `engineering maturity inventory|verify|render` auditor and hardens its rules; 331 engineering + 9 runtime tests pass locally. Research [#53](https://github.com/JCHENG-Robotics/jcheng-research/pull/53), [#54](https://github.com/JCHENG-Robotics/jcheng-research/pull/54) and [#58](https://github.com/JCHENG-Robotics/jcheng-research/pull/58) add offline/simulation draft records, and [.github #70](https://github.com/JCHENG-Robotics/.github/pull/70) updates the profile with the current Studio workbench screenshot. The stable records are advisory and owner-approved, not enforced acceptance. Contract pins are unchanged and deployment remains not ready.

- **2026-12-10.** The [RGB-D reserve stress test and fixture-depth diagnostic](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md) reached Simulation main through [PR #45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45) on 2026-12-10. The diagnostic flagged all 13 previously observed reserve exceedances across 520 offline replay combinations, and all 40 clean frames passed. C5 remains blocked. Physical camera calibration and insertion remain unverified.

- **2026-12-10.** Synced the ecosystem documentation to the 2026-12-10 state. [Learning #76](https://github.com/JCHENG-Robotics/jcheng-learning/pull/76) adds an offline native-dataset quality gate whose approved decision the LeRobot exporter can consume; no dataset was re-exported for training and no policy result changed. Ops published the OCM regression/C5-aperture and fixture-depth replay activity records ([#79](https://github.com/JCHENG-Robotics/jcheng-ops/pull/79), [#81](https://github.com/JCHENG-Robotics/jcheng-ops/pull/81)). The compatibility matrix and roadmap now record interfaces v0.9.0 (`sha256:e2688e93…`) as the current consumer pin. Deployment remains not ready and there is no stable release.

- **2026-12-08.** Updated the profile, roadmap and acceptance context for [KIC G1.2](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/28), the [Studio viewer](https://github.com/JCHENG-Robotics/jcheng-studio/pull/54) and the [OCM C5 geometry audit](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/44). Simulation and historical replay results retain their evidence scope. Deployment remains not ready.

- The skill-consumer data contract v1 is accepted and interfaces [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0) is annotated at 0dc7f73 (sha256:e2688e93…). System, Studio, Applications, Teleop and Skills pin it on main. Mobile still pins v0.8.0 (intent_source); [#13](https://github.com/JCHENG-Robotics/jcheng-mobile/pull/13) changed only its changelog. Learning retains v0.5.0; Devices, Scenarios and Simulation retain v0.3.0; Perception retains its waiver. The signed ArmPi deployment pin remains v0.2.0. The [OCU Generation-1 report](docs/programs/OCU-20261206-G1.md) records offline evidence and its limits. The [DTC report](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/3940049/docs/DTC-20261206-G1-REPORT.md) records MuJoCo results and the Isaac Sim startup blocker. The [blind tray report](https://github.com/JCHENG-Robotics/jcheng-research/blob/bf48214/experiments/20261207-piper-tray-acceptance/result.md) has zero scoreable formal blind trials. Skills main carries the untagged offline v0.2.0 candidate. At that date ecosystem candidate 0.3.0-rc.1 remained partially verified and deployment was not ready.

### Added

- **Commit-bound boundary findings (2026-12-04):** the report-only architecture
  checker now records `repo_commit` (repository HEAD at scan time) on every
  finding and emits `rule_catalog` (implemented ID → design ID/semantics) plus
  `coverage_gaps` for design B9 evaluation claims, B11 asset provenance and B12
  docs. B11 skips `FROZEN` repositories, removing one false positive (27 → 26
  findings on the 2026-12-04 workspace). The design docs record that a clean
  rule does not mean the design rule exists or the repository is compliant. No
  target repository is modified; 23 checker tests pass.
- **Mobile v0.2.0 Jazzy migration and measured geometry (2026-12-03):** the
  capability moves to Jazzy Nav2 1.3 (`::` pluginlib class names, automatic BT
  plugin discovery, `collision_monitor` in the velocity chain, docking/route
  parameter sections and a trimmed `navigation_launch_mobile.launch.py`). The
  measured M10 mount `(-0.225, +0.200, -0.980) m`, yaw 0, and chassis footprint
  `0.66 x 0.60 m` are applied to the launch, URDF and costmaps, and inflation is
  raised to 0.75 m. An Orin/Jazzy static bring-up is recorded; motion remains
  unverified and `collision_monitor` is blocked by M10 self-occlusion.
- **Research batch (2026-11-30/12-04):** `jcheng-research` adds the nanoAstra
  VLM assessment (simulation-only, paused protocol), the K27 historical
  experience mining/integration report and a reproducible analysis-scene replay
  reference (`jcheng-simulation` PR #13 `--scene-variant analysis`; 64/68
  picked/placed, per-episode identical to 2026-12-03). Counts are now 20 draft
  reports and 13 experiment records, none independently reviewed.
- **Skill library admission proposal (2026-12-05):** `jcheng-skills` is created
  as a public L3 `SKILL` repository with a v0.1.0 candidate, untagged. It
  contains six atomic reference skills, one deterministic mock provider, three
  mock bindings (5-DoF and 6-DoF), eight repository-local schemas, a capability
  matcher, result classification and an offline gate (145 tests). It has no DDS
  domain, ROS node, device access, motion authority or runtime edge; the
  schemas are not `jcheng-interfaces` contracts. Admission is pending review.

### Changed

- **Reusable ROS build default (2026-12-05):** `reusable-ros-build.yml` now
  defaults to Jazzy, and the organization profile's toolchain line matches the
  2026-12-02 Jazzy baseline.

### Fixed

- **Perception tag (2026-12-03):** `jcheng-perception v0.2.0` annotated tag
  created at `5966847`, with a draft Release and `SHA256SUMS`. The interfaces
  waiver is retained by owner decision and recorded in the manifest; no
  contract or runtime change.

- **Manifest sync (2026-12-03):** refreshed `.github`, `jcheng-system`,
  `jcheng-studio` and `jcheng-ops` entries to their current mains. The ops entry
  now includes the repository version-source policy (`release-policy.yaml`)
  support from `jcheng-ops` #35.

- **Release tags (2026-12-03):** annotated tags created for devices `v0.2.0`,
  scenarios `v0.1.1`, benchmark `v0.2.0`, applications `v0.2.0`, teleop
  `v0.4.0`, learning `v0.3.0`, simulation `v0.2.0`, studio `v0.11.0` and system
  `v0.3.0`, each with a draft Release and `SHA256SUMS`. No Release is published.

- **Wave C/D release preparation (2026-12-03):** studio 0.11.0, teleop 0.4.0,
  applications 0.2.0, benchmark 0.2.0, system 0.3.0 and perception 0.2.0 merged
  as release candidates; learning 0.3.0 and simulation 0.2.0 remain open. The
  candidate manifest is rebound to the current mains. No tag or Release was
  created; `release verify` reports 0 errors.

- **Wave A tags (2026-12-03):** `jcheng-devices v0.2.0` (`872dd57` -> `d5ec428`)
  and `jcheng-scenarios v0.1.1` (`13fabca` -> `370b5a5`) are annotated tags with
  draft Releases and `SHA256SUMS`. Scenarios decouples the catalog version via
  `CATALOG_VERSION` (`0.1.0`), so scenario content hashes are unchanged.
- **Wave A closure (2026-12-03):** `jcheng-system` #142 regenerates the
  ecosystem lock (`verify_lock` LOCK OK), closing C-02. `jcheng-devices` #15
  lands the 0.2.0 release candidate on main (untagged). The candidate manifest
  is rebound to the new `origin/main` SHAs and `release verify` reports
  0 errors.
- **Release governance merged (2026-12-03):** `jcheng-ops` #32 adds the read-only
  `release` command group; `jcheng-interfaces` #34 reconciles `pyproject.toml`
  to 0.8.0; `jcheng-devices` #14 and `jcheng-scenarios` #13 correct the
  `system_api` range to `>=0.1,<0.2` (C-01). The candidate manifest is rebound
  to the merged `origin/main` SHAs and `release verify` reports 0 errors.

### Added

- **Ecosystem release registry (REVR-01, 2026-12-03):** added
  `releases/schema/ecosystem-release.v1.schema.json`, the first candidate
  manifest `releases/ecosystem-0.3.0-rc.1.json` and its release notes. The
  registry is the machine-readable second version layer; it pins exact commits
  and contract hashes and never overrides a repository version.
- **System servo streaming (P5, 2026-12-03):** `jcheng-system` adds the
  ROS-free 20 Hz `ServoStream` loop core (`servo_stream.py`) and an opt-in
  gateway-hosted host (`servo_stream_target`). The loop keeps the lease,
  safety veto and step/duration limits in-process, holds on a stale target and
  stops with a latched hold on a lost lease, latched safety, refused setpoint
  or exhausted hold budget. Tests: 9 core + 10 host. No hardware 20 Hz
  streaming run; the docs record the runbook and acceptance criteria.
- **Perception 2026-12-03 post-tag main:** wrist kinematic package extended
  into the j4 working band (board spread 43.46 → 4.32 mm; leave-one-out max
  5.10 mm over 13 poses; j4 55–56° still extrapolated), the independent
  operator preview service retired (producer is the only camera owner and
  writes `<top|wrist>.jpg` taps), and a wrist tray audit showing the P3
  two-view residual (52.6 mm) is the wrist depth/plane fit, not the extrinsic.
  Camera-only; no motion claim.
- **Camera preview removal (2026-12-03):** `jcheng-studio` removes the
  independent PiPER camera preview relay added on 2026-12-02 (backend route,
  frontend card and tests deleted; overview feeds remain). No device access or
  motion authority change.
- **Devices JCR identity v0.2.0 (2026-12-03, post-tag main):**
  `jcheng-devices` adds the JCR-NAMING-001 identity index (`registry/
  identity.yaml`) and standard v0.2.0 — component roles/counts, `kind: asset`,
  enforced category↔profile mapping, `JCR-MMR-003` dual-PiPER capture platform
  and `JCR-EDGE-001` AGX Thor asset. Additive; 34 identity tests, 159 total.
- **Learning K27 annotation (2026-12-03, post-tag main):** `jcheng-learning`
  adds the optional `annot` extra for K27 offline bottle annotation and dataset
  QA (five modules, config, JSONL→parquet; 6 tests, suite 222). Ultralytics
  YOLO-World is AGPL-3.0 and opt-in; no weights, reference images or datasets
  are committed.
- **Simulation MuJoCo absorption (2026-12-03):** `jcheng-simulation` absorbs
  the PiPER X MuJoCo replay/RL/DSRL pipeline and records the owner permission
  for the `agx_arm_sim`-derived code, the baseline-scene caveat and the
  provenance blocker. The `v0.2.0` tag predates the absorption.
- **Research 5090 / RLT / Thor (2026-12-03):** `jcheng-research` adds read-only
  source records for π₀.₅ + RL-token stage 1, the Jetson Thor FP16
  π₀.₅/FlashRT deployment notes and the Piper X v1.1 geometry sync. Nothing
  was executed; no weights, caches or vendor assets were copied. 18 draft
  reports and 12 experiment records now exist, none independently reviewed.
- `docs/release-management-policy.md`: repository release rules, readiness
  states, PR checklist, manifest rules and the advisory → gate rollout.
- `docs/ecosystem-version-roadmap.md`: revised candidate 0.2.0–1.0.0 route
  assessed against the 2026-12-03 evidence.
- `docs/compatibility-matrix.md`: declared interfaces/system-API compatibility,
  including C-01 (devices/scenarios `system_api` range) and C-02 (lock drift).
- Organization profile release-status section generated from the candidate
  manifest; no module version is claimed as stable.

- Organization profile sync to the 2026-12-02 evidence: learning M2 checkpoint
  and held-out evaluation, PiPER X supervised P3 evidence and an evidence image,
  current architecture/roadmap/motion/learning SVGs, and docs current-state
  corrections.
- 2026-12-02 ecosystem sync: `jcheng-interfaces` **v0.7.0**
  (`MotionCommand.kind: SERVO` and the optional `ethernet_arm` backend
  control-mode/impedance block; tag `63e21a0`, manifest `sha256:6919c437…`) and
  **v0.8.0** (`ControlLease.generation`, `SafetyState.safety_generation`/
  `stop_kind`, `LEASE_GENERATION_STALE`; tag `a88d261`, manifest
  `sha256:bbaf1edc…`) were tagged. System, studio, applications and teleop
  re-pinned to `>=0.8,<0.9`; learning remains on v0.5.0, mobile/devices/
  scenarios/simulation on v0.3.0, and the ArmPi runtime on v0.2.0.
- `jcheng-system` 2026-12-01/02 work (65 mainline commits): generation-bound
  leases and classified stops; stop-lifecycle ordering and feedback-freshness
  fixes; CAN health classification with gated, non-blocking TX; observation
  masks; R8 refill identity and loopback; D19 execution identity; an
  opt-in D41 ROKAE RT backend (one supervised 1 s hold, RT start off by
  default); bounded idempotency admission; simulator-bridge annotation and
  terminal-state fixes. Offline suite 506 tests.
- PiPER X supervised `SERVO` evidence (2026-12-02): five sessions at 10 Hz
  (11/11 or 6/6 setpoints, final per-joint error <0.0005 rad) and one two-view
  fused Cartesian servo run (100/100 setpoints at a median 0.1998 s tick,
  settled 0.84 mm / 0.16 deg, weights top 0.30 / wrist 0.70). One run; a second
  probe hit `STEP_LIMIT` at 2.0 deg/tick. No repeatability, grasp or e-stop
  claim.
- `jcheng-perception` 2026-12-02 work (28 mainline commits): constant-velocity
  pose tracker, ~2x faster known-rectangle edge fit, 10 Hz moving-target
  camera-shadow run (100 ms prediction error 0.015 mm median versus ~7 mm
  zero-order hold), offline tray-target benchmark (P1 ≤1 px median not met),
  and the two-view servo-fusion evidence. Camera-only; no arm motion.
- `jcheng-devices` protocol-aware `device-profile.v2` (2026-12-02): protocol/
  controller/node-map, safety envelope, attachment and mount; the registry
  dispatches by `schema_version`, so v1 profiles still load; 134 tests.
- `jcheng-studio` (12 commits) and `jcheng-applications` (4 commits) adopt
  v0.8.0 with no runtime change. Studio fails closed on unknown device state,
  serializes device switching, and keeps a latched PiPER stop read-only rather
  than degraded.
- `jcheng-ops` Engineering Ops M1/M1.1/M1.2 (2026-12-02, 12 commits): a
  host-side, read-only evidence plane with audit baselines, fingerprint v2,
  technical-debt lifecycle, health/gate reports and 97 tests; Pilot 01
  consolidation and post-pilot transition reports. Runtime ops unchanged.
- `jcheng-teleop` abnormal-exit fixes (2026-12-02): stop and release on
  abnormal exit and recorder faults, close cleanup gaps, and the D17 PICO
  input adapter; v0.8.0 pin. No hardware.
- `jcheng-learning` 2026-12-02 additions: legacy K27 dual-arm corpus import
  (A17), observation-bound refill envelope, canonical event-stream adapter,
  and a normalized acceptance status vocabulary; no consumer, cell deployment
  or hardware.
- `jcheng-research` time-quality/clock-domain draft report (2026-12-02): the
  ecosystem has capture/receipt stamps but no propagated timestamp quality or
  uncertainty; recommends a local clock registry in perception and no
  PTP/sub-millisecond claim. 15 draft reports and 9 experiment records now
  exist, none independently reviewed.
- `acceptance/ecosystem-2026-12-02.json`: the machine-readable status report
  for the 2026-12-02 snapshot (reviewer pending; result `inconclusive`).

- 2026-12-01 ecosystem sync: `jcheng-interfaces` **v0.5.0** (`SkillIntent`,
  tag `ffc2272`, manifest `sha256:d2185f40…`) and **v0.6.0** (`ethernet_arm`
  profile kind, tag `29fc545`, manifest `sha256:60e9afd2…`) were released;
  system, studio, applications and teleop re-pinned to v0.6.0, learning remains
  on v0.5.0, and mobile/devices/scenarios/simulation remain on v0.3.0.
- PiPER X supervised evidence (2026-12-01, single-trial records): one
  pick/place sequence passed (grasp, transport, seat, release) and a later tray
  retry failed at the seat; 10/10 transport hovers completed (bus-FK ε p95
  0.690 mm; ε + camera η-repeat p95 0.72 mm); one clean 3.0 s `JOINT_STEP`
  completed; a deliberate mid-motion lease release held at the measured pose;
  a depth-target dry run planned all seven segments without motion. Stop
  latency, seating verification and repeatability are not measured.
- ROKAE xCore AR5 read-only evidence (2026-12-01): a joint-state probe ran on
  both AR5 controllers with no power or motion, and the `ethernet_arm` dual-arm
  profile/URDF was registered as a description only.
- `jcheng-system` R3 timed-segment streaming executor (2026-12-01): offline
  ROS-free core, quintic segments, limit envelope, streaming session and
  arbiter slot; the production runtime path is unchanged.
- `jcheng-studio` M4 supervised hardware acceptance (2026-12-01): one
  owner-authorized Studio `JOINT_STEP` reached a bus-verified `COMPLETED` with
  the system stop latch armed but untriggered.
- `jcheng-learning` M3 mock closed loop (2026-11-30/12-01): the Jazzy intent
  node, `SkillIntent` mapping and formal-checkpoint mock loop are recorded;
  no consumer, cell deployment or hardware.
- `jcheng-perception` top Gemini 335L depth target (2026-12-01): board and box
  checks, a 2 Hz `/perception/cell_target` node and a seedless whole-table tray
  search; the translucent reagent tray is not measurable in depth.
- `jcheng-ops` frozen pose-gateway guard (2026-12-01): the health timer never
  restarts `armpi-gateway-pose`; the live disable still needs the operator.
- `jcheng-scenarios` cross-repository tray pick/place task record (2026-12-01):
  it links `reagent_transfer` to the PiPER work but is not a scenario result or
  consumer integration.
- `acceptance/ecosystem-2026-12-01.json`: the machine-readable status report
  for the 2026-12-01 snapshot (reviewer pending; result `inconclusive`).
- Baseline 1 formal completion: `.github` #40 merged, so the ratified record is
  on `main` and `BASELINE 1 COMPLETE: YES` applies to the offline integration
  scope. No release or tag was created; deployment remains NOT READY.
- Second-wave ecosystem sync (2026-11-30, post-#43):
  - `jcheng-interfaces` **v0.5.0** is the tagged release at `ffc2272` (additive
    `SkillIntent` message; manifest `sha256:d2185f40…`). The v0.4.0
    `intent_source` change was superseded before tagging and has no tag. Five
    consumers re-pin `>=0.5,<0.6` (system, studio, learning, teleop,
    applications); mobile, simulation and devices remain on v0.3.0; perception
    keeps its waiver; the signed v0.2.0 pin remains the ArmPi deployment
    contract.
  - `jcheng-system`: ROS-free `SkillIntake` (17 tests), the domain-42
    skill-intent runtime, a domain-42 `RobotState` relay (6 config + 3 local
    Jazzy two-context tests), a cell-target transport MVE client and
    `JOINT_STEP` support. The runtime path is mock/simulation; the production
    relays are not deployed. A real 3.0 s `JOINT_STEP` was aborted by the
    Studio's then-2 s timeout, the lease released mid-motion and the arm left
    the envelope; physical recovery/repositioning is required.
  - `jcheng-studio`: per-call auto-lease for replay and intent, verified in one
    supervised 8 s real-gateway smoke (validate/execute/release, final target
    bus-verified). The execute timeout now scales with the command duration.
  - `jcheng-perception`: measured PiPER X cell frame, TCP, top-camera
    extrinsic/intrinsics and wrist intrinsics/hand-eye, all **partially
    verified**; the cell frame misses its proposed 5 mm hold-out gate at
    8.83 mm leave-one-out max. A top-camera planar cell-target solver agrees to
    1.5 mm with an independent top-camera PnP. A domain-42 uplink relay passes
    local two-context tests and is not deployed.
  - `jcheng-learning`: the formal M2 run, seed-0 bit-identical rerun and
    `inconclusive` benchmark; the `piper_x` 1.1.0 profile calibration fix
    (firmware envelope + 2026-11-30 camera calibration ids); the M3 core,
    `SkillIntent` mapping, Jazzy node and a one-frame runtime-adapter smoke.
  - `jcheng-benchmark`: `m2-action-error-v2` pre-registered (first-step MAE
    ≤1°) and unrun. `jcheng-teleop` and `jcheng-applications` re-pin v0.5.0
    with no runtime change.
  - `jcheng-research`: the Manifold AI WorldScape / WorldScape Policy 2.0
    assessment (draft #25); 14 reports and 9 experiments, none reviewed.
- `jcheng-interfaces` **v0.4.0** (2026-11-30): additive `capability-manifest`
  release adding the `intent_source` class; manifest `sha256:476e5560…`; no IDL
  or message change. **Superseded before tagging** by v0.5.0; it has no tag.
- PiPER X early P3 evidence (2026-11-29): the first system-layer supervised
  trajectory (`joint2` 0 → +0.02 → 0 rad over 2.0 s, `COMPLETED`,
  `bus_verified`, follower tx changed, leader unchanged) and the first Studio
  replay relay. Both are partially verified; no pick-place, gripper,
  stop-latency or domain-41 acceptance, and the hold-at-measured stop fix
  awaits hardware validation.
- `jcheng-studio` v0.10.0: device-first workspaces for ArmPi Ultra, PiPER X and
  AR5, the PiPER capture surface and replay relay, and a one-command capture
  stack.
- `jcheng-research` progress: 13 dated draft reports and 9 experiment records,
  including Contact Harness, Mibot-RUA / RoboDojo, Eden, RoboUniverse-10K and
  SmolVLA TensorRT. All remain drafts; none supports a product or hardware
  claim.
- `jcheng-scenarios` v0.1.0 now admits three scenarios (`ore_sorting`,
  `reagent_transfer`, `merchandise_organizing`) with eight local schemas and
  offline validation. Every value is a declaration; no device match, consumer
  or evaluation exists.
- `jcheng-devices` official data pull: PiPER X and AR5/AR5L/AR5R profiles now
  carry vendor/URDF facts with `data_status: partial`; the registry remains
  offline-only and no profile is hardware-verified.
- Organization profile redesign: a 12-section bilingual portal with a hero
  banner, architecture, dependency graph, single motion path, capability matrix,
  hardware/demonstration gallery, frozen-baseline evidence, learning workflow
  and P0–P7 / S0–S8 roadmap. English is canonical; the Chinese README is a full
  translation.
- `profile/assets/`: 16 self-contained SVG assets with light/dark variants plus
  three real assets — the ArmPi first-grasp photograph, the frozen ArmPi Debug
  Studio screenshot and the public-data ore S1 overlay (CC BY 4.0, attributed).
- `docs/architecture.md`, `docs/evidence.md`, `docs/platform-transition.md` and
  `docs/safety-and-limitations.md`: the supporting detail behind the profile.
- Platform pivot (2026-11-28): ArmPi Ultra `Frozen`; fixed-cell PiPER X first
  (P2 read-only in progress); AR5 behind a six-fact identity gate; mobile P7
  deferred; M6 S14 and the ecosystem G8 re-run retired with the platform.
- `jcheng-interfaces` v0.3.0: multi-chain contract (robot-profile v2, `chain_id`,
  gripper units; manifest `sha256:8bc92d18…`). The tag is annotated; the signed
  v0.2.0 tag remains the deployed pin, and migration is in progress.
- `jcheng-devices` registry now holds 10 device profiles / 7 capability
  profiles (`agilex.agx-gripper` added; the #41 record lists 9); offline
  validation only.

- `docs/repo-boundaries.md` v1.0: the ecosystem responsibility-boundary
  specification. It fixes the Repository Ownership, Source of Truth, Runtime
  Authority, Schema Ownership and Evaluation Ownership matrices, the contract
  change process, admission/exit rules, frozen-baseline rules and the
  report-only boundary gate list. Ten decisions D-01…D-10 are recorded in the
  appendix, including the device and scenario sources of truth and the rule
  that `jcheng-system` keeps an independent safety overlay. Known deviations
  DEV-01…DEV-10 are registered there for the migration plan.
- `docs/boundary-consolidation/`: the consolidation evidence set — source of
  truth matrix, runtime authority audit, contract compatibility matrix,
  migration plan, regression baseline, admission report, file changelog and the
  report-only `check_boundaries` design. The audit is read-only; no other
  repository's implementation was changed.
- `docs/controlled-git-operations.md` v1.0: the Controlled Git Operations
  policy for the stabilization program. It authorizes branch/add/commit/
  push-to-work-branch/PR/CI queries within scope and reserves merge, release,
  force-push and history rewrite for the Board. The 2026-11-27 governance
  incident is recorded in `docs/incidents/2026-11-27-git-authority.md`; the
  stricter pre-authorization judgment is retained.
- M1 Python allowlist: `scripts/check_python_policy.sh` permits only
  `scripts/check_boundaries.py` and `scripts/test_check_boundaries.py`; all
  other Python is rejected, including symlinks and near-miss names. The
  allowlist has its own 8-case test and the org gate now calls it.
- `scripts/check_boundaries.py` and its 17 unit tests: report-only boundary
  checker (B1–B11). It never imports a target repository, joins DDS or touches a
  device; findings do not block product CI.
- `jcheng-devices` v0.1.0 is admitted to the repository map: an L3 offline
  device library with an explicit registry (6 devices / 7 capabilities),
  repository-local `device-profile.v1` / `capability-profile.v1` schemas, a
  validator/CLI and CI. It has no device access, runtime node, DDS domain or
  motion path; the system `robot-profile.v1` remains the deployment authority.
- `jcheng-scenarios` v0.1.0: a SCEN-layer declarative scenario catalog with a
  registry, eight repository-local v1 JSON Schemas, an offline validator and
  the `ore_sorting` reference scenario. It is outside the runtime dependency
  graph and has no DDS, device, task-execution or motion path. The repository
  taxonomy now records the SCEN layer; no contract change.
- Documentation standard v1.0 (`docs/documentation-standard.md`) and
  templates (`docs/templates/`); all product repositories now carry the same
  README / ROADMAP / CHANGELOG / ACCEPTANCE set.
- The organization contract-check, security and release reusable workflows are
  implemented. They use `actions/checkout` (full SHA) and shell only; the
  release workflow creates drafts by default. CodeQL, dependency review, SBOM
  and signing remain deferred.
- The `v1` moving major alias tag for the reusable workflows (`065e390`). It
  moves only for CI security or fix changes and is never used for release
  builds.
- `acceptance/ecosystem-2026-11-27b.json`: the post-merge revision of the
  2026-11-27 status report; CI reuse and workspace-path pass, the lockfile
  modules are recorded, and the hardware limitations are unchanged.
- Ecosystem-level `ROADMAP.md`, `CHANGELOG.md` and `ACCEPTANCE.md` in this
  repository; the organization profile now reflects the live repository map
  and M6 status.
- `acceptance/ecosystem-2026-11-24.json`: a machine-readable status report that
  validates against `acceptance-report.v1` (reviewer pending; result
  `inconclusive`).
- `jcheng-mobile/LICENSE-REVIEW.md`: the pre-existing MIT file is retained
  pending the organization review instead of being removed retroactively.
- `jcheng-benchmark` v0.1.0: a BENCH-layer, offline read-only benchmark
  harness with pre-registered suite declarations, a strict JSONL runner,
  provenance-labelled reports and a synthetic self-test; no recorded or
  hardware result yet. The organization profile and repository taxonomy now
  include it.
- `jcheng-studio` v0.7.0: the L4 operator console is ported from the frozen
  baseline, with read-only `/v1` REST/WS, the M2a session store, the M2b intent
  path and M3 offline replay. It uses the gateway HTTP/WS boundary only; no DDS
  domain, device access or motion execution. Hardware acceptance is not
  implemented.
- `jcheng-applications` v0.1.0: admission plus an offline L4 task-orchestration
  core (recipe validation, deterministic plans, a fail-closed runner) and an
  M2 read-only HTTP transport. No DDS domain, device access or motion.
- `jcheng-learning` v0.1.0: offline dataset/training/policy-artifact boundary
  with no runtime node, policy or hardware access.
- `jcheng-teleop` v0.1.0: L3 admission-only scaffold for teleoperation intent.
  The reserved `TeleopCommand` stream is documented but not published; there is
  no input adapter, device access, DDS domain or motion. The organization
  profile, roadmap, acceptance and repository taxonomy now include it.
- `jcheng-devices` v0.1.0: the L3 device library with an explicit registry
  (six device profiles, seven capability profiles), `device-profile.v1` and
  `capability-profile.v1` schemas, an offline validator/CLI and a fail-closed
  gate. It opens no device, joins no DDS domain and commands no motion; device
  I/O remains with `jcheng-system` and each robot's `robot-profile.v1` remains
  the runtime authority. The organization profile, roadmap and repository
  taxonomy now include it.
- `jcheng-simulation` v0.1.0: offline multi-robot plant engine on domain 43;
  deterministic mock verified, Gazebo Harmonic partially verified.
- `jcheng-research` v0.1.0: public investigation workspace for reports and
  decisions; outside the runtime dependency graph.
- Language switch standardized in every README: `**English** | [简体中文](README.zh-CN.md)`
  (English) and `**简体中文** | [English](README.md)` (Chinese) as the first line
  after the H1; the status block keeps one canonical sentence without a second
  link. `docs/documentation-standard.md` and both templates updated.
- `acceptance/ecosystem-2026-11-27.json`: status report covering the v0.2.0
  rollout (7/8 runtime consumers), the organization merge queue, and two failed
  L0 gates (organization CI reuse, workspace-path consistency). Reviewer
  pending; result `inconclusive`.
- v0.2.0 alignment package in the design record
  (`jcheng-design/docs/ecosystem/15-v020-alignment.md`): contract adoption
  matrix, lockfile `modules` topology and drift register.

### Changed

- The organization profile no longer frames the work as a degree capstone; it is
  described as a long-term personal development project. The profile corrects
  the repository map: `jcheng-scenarios` is included, `jcheng-mobile-bench` is a
  non-git sandbox, and `jcheng-design`/`jcheng-system-r5`/`jcheng-system-v020`
  are working checkouts rather than public repositories.
- Version/status corrections: studio 0.8.0, learning 0.2.0, teleop 0.3.0,
  interfaces 0.3.0 (v0.2.0 deployed pin), system 14 ROS packages, devices
  10 device profiles / 7 capability profiles.
- `jcheng-interfaces` v0.2.0 is adopted by `jcheng-system`, `jcheng-mobile`,
  `jcheng-learning`, `jcheng-simulation`, `jcheng-teleop`, `jcheng-studio` and
  `jcheng-applications`; `jcheng-perception` remains on `>=0.1,<0.2`.
- The organization merge queue is active on 11 protected repositories; the
  review requirement was relaxed only for the recorded break-glass merges.
- `jcheng-system/docs/OPERATIONS.md` now states that `verify_lock.py --remote`
  checks the interfaces v0.2.0 tag, matching the lockfile.
- The ecosystem `ROADMAP.md` and `docs/repo-taxonomy.md` now state the v0.2.0
  contract and the current teleop/applications surfaces instead of v0.1.0.
- `jcheng-system` lockfile `release 2026.11.1` pins teleop 0.3.0, applications
  0.1.0 and studio 0.7.0; `verify_lock --module-root` checks the pinned
  commits, capability manifests and `system_api` ranges, and `configs/api.yaml`
  defines the public API version `0.1.0`.
- `jcheng-perception` records an explicit waiver: it does not consume the
  interface contract at runtime.
- The two system teleop probes read the contract hash from the lockfile, and the
  test-only teleop publisher default matches `capability.yaml`.
- The organization contract-check, security and release reusable workflows are
  implemented; release creates drafts and 3 of 7 workflows remain skeletons.
- `jcheng-interfaces` merged PR #15 and now runs
  `reusable-contract-check.yml@v1` on `main`; the organization CI-reuse gate
  passes (contract-check only; security, release and three skeletons remain).
- The `v1` moving alias moved from `065e390` to `c298efb` to include the Action
  pin fix for organization reusable workflow references (#23).
- Restored the `~/jcheng` compatibility symlink to the canonical workspace root,
  so the documented paths and `git_preflight.sh` work again.
- `jcheng-research` is public on GitHub; its README, AGENTS.md, ACCEPTANCE.md,
  LICENSE-REVIEW.md, the repository taxonomy and the organization profile now
  state that instead of claiming a private repository.

## 2026-11-28 — Baseline 1 ratification and developer handover

### Added

- **Baseline 1 offline integration**: device snapshots, scenario requirements,
  role-composed cell, capability matching, two-step reference and an eight-case
  synthetic mock ore-sorting task. Real CLI result is `matched_with_unverified`
  for the ArmPi cell; only the `normal` mock case succeeds; benchmark observed
  is INCONCLUSIVE with labelled test PASS/FAIL discrimination.
- Offline artifact contract `jcheng.offline-artifact-contract.v1` 1.0.0,
  **Accepted** for offline artifacts only; capability vocabulary `contracted`.
  Golden vectors and dual hash semantics (`source_hash` vs `content_hash`).
- Device registration: ArmPi Ultra 5-DOF reference, PiPER X 6-DOF candidate,
  ROKAE **AR5L/AR5R** 7-DOF planned dual-arm pair (9 profiles total).
- Developer handover: `QUICKSTART.md`, `DEVELOPER_GUIDE.md`,
  `.github/dev/baseline1-acceptance.sh` and the first human-led task
  (Ore Target Localization & Grasp Target Generation).

### Changed

- Final main regression: interfaces 22, devices 123, scenarios 116,
  applications 218+5, system 191, mobile 50, studio 13+222, perception 107,
  learning 68, teleop 218, simulation 86+2, benchmark 61, ops 9, `.github` 20.
- Boundary report: 25 open + 1 waived; no new Baseline 1 blocker.

### Safety

- **DEPLOYMENT READY: NO.** No robot, real motion, DDS/ROS graph, production
  deployment or hardware output. No release or tag was created.
- Baseline 1 becomes formally COMPLETE when the final record PR #40 is
  approved/merged; main still shows the earlier #38 text until then.

## 2026-11-26 — teleop, S3/ORE progress and repository registration

### Added

- `jcheng-teleop` v0.3.0: M0 design and M1 ROS-free core complete; the system
  mock intake (7 L2 + 3 ROS tests) and the test-only ArmPi/Gate-2 domain-43
  simulation bridge pass L3. No hardware or PiPER X L3 claim.
- `jcheng-applications`: M3 supervised run on the mock, the opt-in py_trees
  engine, S3 declared branches on both engines, terminal `WAITING_FOR_OPERATOR`
  and the derived-plan guard. 181 tests with the tree extra (161 + 3 skipped
  without).
- `jcheng-perception`: offline ore-scene S0/S1 (93 tests total); synthetic and
  public-baseline metrics recorded, real-ore accuracy unverified.
- `jcheng-research`: draft Ultralytics and RLinf/PiPER X reports, SAM3/AGX Orin
  advisory-service and T1-gate experiments; the repository is now public. The
  reports remain unreviewed.
- `jcheng-system`: teleop intake, `/v1/ws/state`, and the P0 C1–C5 concurrency
  probe resolved on the mock.

### Changed

- Registered `jcheng-benchmark`, `jcheng-studio`, `jcheng-applications`,
  `jcheng-teleop` and `jcheng-research` in the ecosystem map; standardized the
  README language switch across all product repositories.

## 2026-11-25 — S17 real, image rebuild, static mobile and dual-view perception

### Added

- M6 S17 real MoveIt plan-only in `jcheng-system`: MoveIt 2.5.10, `SUCCESS`,
  8-point plan, 0 controller servers and no command topics.
- ArmPi Ultra runtime image `armpi-ultra:flatten-20261125` (7.1 GB,
  `linux/arm64`, digest
  `sha256:d4e6f3901f1c43e08f4018ff7f7b55dec21b2955dba8b98404a440a1f89df15f`);
  20 nodes / 60 topics preserved and the container survived a host reboot.
- `jcheng-mobile` static bring-up: `/scan`, `/odom` and `/map` pass; motion,
  mount pose and navigation remain unverified.
- `jcheng-perception` ADR 0004 aligned external depth, split-edge ingress/fusion
  and a single 60 s dual-view tag run (cross-view 3.37 mm); run 10 still wedges
  the wrist depth reader, so the full window is not repeatable.
- D435i depth-missing recovery documented in `jcheng-perception`
  `docs/FAILURE_MODES.md`.
- `acceptance/ecosystem-2026-11-25.json`: updated machine-readable status
  report (reviewer pending; result `inconclusive`).

## 2026-11-24 — M5.1/M5.2, M6 offline and capability repositories

### Added

- `jcheng-ops` v0.1.0: unattended operations guards (15 s hardware watchdog,
  30 s health timer with a motion-idle guard, restart policies, OOM protection,
  laptop Studio watchdog) and the 2026-11-24 incident record.
- `jcheng-mobile` v0.1.0: contract-compliant M10 bringup, RTAB-Map ICP laser
  odometry, slam_toolbox and Nav2 MPPI Omni chassis intent; no hardware access
  and no fabricated odometry.
- `jcheng-perception` v0.1.0 hardware bring-up: Pi 5 ARM64 build, wrist Aurora
  data path, bus-measured wrist TF, single static-pose table-plane check and
  the Pi 5 edge → laptop RTX 3060 real-YOLO detection path.
- M5.1 Mock ROS transport in `jcheng-system` (lease, safety, `ExecuteMotion`,
  stop latch); CI `m5-mock` green.
- M5.2 supervised hardware motion in `jcheng-system`: single joint +0.05 rad
  (505 vs 512 pulses) and gripper close/open, both `COMPLETED` and
  `bus_verified`; stop latched in 0.266 ms.
- M6 offline verification merged to `jcheng-system` `main` (`427214b`):
  S13 G8 decision replay 21/21 and S17 MoveIt plan-only goal construction.

### Changed

- The organization profile is no longer an M1 document; it reports M1–M5.2
  complete, M6 in progress and the admitted capability repositories.
- `jcheng-ops` becomes the owner of unattended operations guards; the frozen
  `jcheng-manipulation` baseline keeps only the `start_studio.sh` ordering fix
  and a runbook pointer.

## 2026-11-23 — contracts, mock system and read-only integration

### Added

- M2 contracts: `jcheng-interfaces` v0.1.0 (14 msg / 10 srv / 1 action,
  seven JSON Schemas, OpenAPI `/v1`, WebSocket protocol, contract hash and
  `jcheng_contracts` bindings), signed tag `v0.1.0`.
- M3 mock system runtime: nine ROS packages, S1–S17 scenarios, lockfile and
  `verify_lock.py`; `main` `40a74ba`.
- M4 read-only robot integration: 30 minutes, 1799/1799 `measured` samples,
  `writes=0`; independent bus reads replaced the command-cache `measured`
  source.
- `jcheng-perception` initialization (distributed Pi 5 edge + GPU detector).

### Changed

- The ecosystem baseline remains `jcheng-manipulation v1.0.0` (`b3411e4`);
  no tag, evidence bundle or experiment history was modified.

## 2026-11-23 — design approval and organization initialization

### Added

- M0 architecture approval and design record
  (`jcheng-manipulation` `docs/ecosystem/`).
- M1 initialization: `JCHENG-Robotics` organization, `.github`,
  `jcheng-interfaces` and `jcheng-system` created, `main` protected,
  111/111 API checks passed.
- Bilingual organization profile, governance documents, issue/PR templates,
  reusable CI workflows and composite Action skeletons.

### Security

- Repository rules: PR + CODEOWNERS + `m1-gate`, linear history, no force-push
  or deletion; a second reviewer (`@JerichoSwaine`) holds maintain access.
