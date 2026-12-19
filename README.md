# JCHENG-Robotics/.github

**English** | [简体中文](README.zh-CN.md)

Organization governance repository: the organization profile, community health
files, issue/PR templates, reusable CI workflows, composite Action skeletons,
and the ecosystem-level README, ROADMAP, CHANGELOG and acceptance report.
**It contains no product code, robot configuration or secrets.**

Organization profile: [profile/README.md](profile/README.md) | [profile/README.zh-CN.md](profile/README.zh-CN.md)

## Main progress (2026-12-19)

[Scenarios #17](https://github.com/JCHENG-Robotics/jcheng-scenarios/pull/17) merged the progress and acceptance documents for the `fixed_cell_transfer` 0.1.0 draft. The offline catalog gate reported four registered scenarios (three admitted and one draft), 24 profiles and zero errors on December 17. Site identifiers remain unconfirmed, and scenario parameters and thresholds remain unverified.

## Main progress (2026-12-17)

- **Studio component release.** [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) was published on 2026-12-17 from the annotated tag at `fef50a69`, which is also pinned by the ecosystem candidate. ST-15, ST-16 and ST-22 closed within the Studio-side offline and mock verification scope. The December 16 supervised single-arm replay remains the Studio hardware evidence for this release. Ecosystem deployment remains not ready.
- **0.4.0-rc.1 candidate manifest.** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75), [#76](https://github.com/JCHENG-Robotics/.github/pull/76) and [#77](https://github.com/JCHENG-Robotics/.github/pull/77) add an eight-repository candidate manifest [`releases/ecosystem-0.4.0-rc.1.json`](releases/ecosystem-0.4.0-rc.1.json) (channel `release-candidate`, schema-valid) bound to merged default-branch commits, with `jcheng-interfaces` v0.9.0 as the pinned contract. Its summary declares offline, integration and hardware verification for the candidate scope, but every repository entry is `partially_verified` with `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`). It is **not** a stable release; no tag or GitHub Release is published for it, and reviewer sign-off remains pending.
- **PiPER fixed-cell offline entry (E08).** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75) adds [`dev/piper-fixed-cell-offline.sh`](dev/piper-fixed-cell-offline.sh), a mock-only offline acceptance entry that validates candidate commit SHAs, contract hash and mock mode before running Devices, Scenarios, Applications and Benchmark offline. It refuses hardware-looking environments and issues no motion, device or DDS command.
- **E09 site admission.** [.github #76](https://github.com/JCHENG-Robotics/.github/pull/76) records the PiPER fixed-cell site admission: arm H-V1.2-1 / S-V1.9-1, DexHand firmware 27143 (board id 1); hand-eye spread 1.1 mm / 0.23 deg, D435i base extrinsic and table plane RMS 2.05 mm. Identifiers, tolerances and uncertainty are provisional and signed by owner/QA on 2026-12-17; formal reference measurement remains pending. The site end effector DexHand021 S-T is not in the candidate devices commit and is not part of the 0.9.0 gateway contract; it is driven via the site CAN FD bridge.
- **E10 stop test and E11 formal batch.** [.github #77](https://github.com/JCHENG-Robotics/.github/pull/77) binds supervised site hardware results to the candidate: E10 recorded 10 stop trials with `ui_to_physical_stop` max 30.66 ms / p95 29.81 ms against a 100 ms bound and post-stop displacement <=0.03 deg; E11 recorded 10/10 success (slot->tape) with `edge_only`/`slipped`/`unknown`/`safety_abort` = 0 and the DexHand camera as second view (not Studio). These are single-session supervised L5 site results: adjudication is not independent metrology, tolerances are provisional, the settle tolerance override was 0.8 deg, touch force stayed 0 N so the 2.5 N touch loop was unavailable (deep grasp + stall hold used), and no certified e-stop, brake or self-collision model exists. The draft `jcheng-applications` recipe still has placeholder targets and was not used on hardware.
- **Studio offline check.** Studio's offline full check passed on candidate commit `fef50a69` (OFFLINE VERIFICATION OK, 8 steps; log sha256 `d32096be…`); it is offline verification only. The candidate manifest records `fef50a69` for Studio.

Deployment remains **NOT READY**, no stable ecosystem release exists, and the contract pins are unchanged from 2026-12-11 (interfaces v0.9.0; system/studio/applications/teleop/skills on `>=0.9,<0.10`; mobile v0.8.0; learning v0.5.0; devices/scenarios/simulation v0.3.0; signed ArmPi pin v0.2.0). Reviewer sign-off is still pending; the dated machine-readable snapshot is `acceptance/ecosystem-2026-12-17.json`.

## Main progress (2026-12-16)

- **Studio v0.13.0 and supervised replay.** [Studio v0.13.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v0.13.0) was published on 2026-12-16. [Studio #81](https://github.com/JCHENG-Robotics/jcheng-studio/pull/81) records one supervised PiPER X follower-arm session on the v0.9.0 gateway after the failed preflight. One eight-second replay completed with bus verification. A separate run aborted on the software stop. Physical e-stop, gripper or payload and UNKNOWN recovery remain outside the verified scope. Ecosystem production deployment remains blocked.
- **Separate bench workstation.** [Studio #69](https://github.com/JCHENG-Robotics/jcheng-studio/pull/69) records PiPER X and DexHand021 S motion on one bench on December 14. Its local motion path remains under ecosystem authority review. [Studio #71](https://github.com/JCHENG-Robotics/jcheng-studio/pull/71) records manual feedback recovery and offline tests of the automatic recovery patch.
- **Offline PiPER data replay.** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) records a same-platform offline reimport of 179 historical episodes. It preserved 115,989 source rows and recovered 4,345 rows. Formal training admission remains pending independent review, calibration binding and action acknowledgement.
- **Studio LAN workbench clarified.** [.github #72](https://github.com/JCHENG-Robotics/.github/pull/72) records [Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) and [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) as a browser-based device, capture and review workbench with a Thor review bridge; the Studio gateway keeps device authority, and [Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) retired desktop package entry points on the historical packaging branch. The lab run covers the device directory, four read-only capture-status endpoints, the 5090 catalog, the Thor batch, existing previews and the shared review landing page. It issued no physical motion, new recording, conversion or review writes; that LAN lab run did not verify physical replay or deployment.
- **Profile, QC and OCM evidence synced.** [.github #68](https://github.com/JCHENG-Robotics/.github/pull/68) aligns the profile and acceptance pages with offline dataset QC (Learning #76) and the [RGB-D reserve stress test and fixture-depth diagnostic](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md) (Simulation [#45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45)): 520 offline replay combinations, all 13 previously observed reserve exceedances flagged, 40 clean frames passed. C5 stays blocked; physical camera calibration and insertion remain unverified. Profile illustration alt text was updated without changing a claim.
- **System HTTP holder binding.** [System #168](https://github.com/JCHENG-Robotics/jcheng-system/pull/168) makes `POST /v1/motion/validate` and `/v1/motion/execute` bind a missing `holder` from `lease_id` before validation, matching the DDS runtime node and the v0.9 `MotionCommand` schema; an explicitly mismatched holder still fails `NOT_LEASE_HOLDER` and `require_holder` stays enabled. The fix was first tested offline (no ROS/DDS, device, CAN or hardware run) after it was found by a Studio v0.13 replay preflight against the deployed v0.8.0 gateway. The full offline suite is **699 passed** (local run 2026-12-16), the repository gate is OK and `tools/verify_lock.py` reports `LOCK OK`. The separate Studio acceptance above covers one supervised follower-arm session.
- **Learning dataset provenance and session mapping.** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) preserves selected LeRobot source rows when camera images repeat and records source/native indexes, exact video PTS, timing and source-bound transformation history; state-derived records stay unverified for training, copied bus evidence is rejected and malformed provenance is handled. [Learning #79](https://github.com/JCHENG-Robotics/jcheng-learning/pull/79) requires a separately pinned PiPER session mapping (`jcheng.piper.session-mapping.v1`) with `--session-mapping` and `--mapping-sha256`, and verifies its lineage through DQ-P02; the generic range table and loose gripper override are no longer accepted. Offline only: repository gate OK with **477 passed, 16 skipped** (optional extras absent); no physical timing, export or training approval is claimed.
- **Simulation record.** [Simulation #49](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/49) records the merged RGB-D fixture diagnostic in its five-document set; its repository gate is OK with **272 passed, 9 skipped** and 64 documents with resolving relative links. All results remain offline MuJoCo; no device was opened.

Deployment remains **NOT READY**, no stable ecosystem release exists, and the contract pins are unchanged from 2026-12-11. Reviewer sign-off is still pending; the dated machine-readable snapshot is `acceptance/ecosystem-2026-12-16.json`.

## Studio LAN workbench (2026-12-13)

[Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) and [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) brought the [browser-based LAN workbench](https://github.com/JCHENG-Robotics/jcheng-studio/blob/f463704578485779e91a0fb7b041d8070e1ab3ac/docs/LAN_WORKBENCH.md) into main, with shared device, capture and review navigation and a Thor review bridge. The Studio gateway retains device authority. [#64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) retired desktop package entry points on the historical packaging branch.

## Studio branch verification (2026-12-12)

[Studio #63](https://github.com/JCHENG-Robotics/jcheng-studio/pull/63) merged to `codex/studio-unified-current` on 2026-12-12. The pinned December 12 commit contained an [Ubuntu 24.04 desktop launcher, loopback user service, and `jcheng` .deb builder](https://github.com/JCHENG-Robotics/jcheng-studio/tree/cb38bf2626f8f794fcf68151e183f8e410b9ab80/desktop). The package was unpublished. [Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) removed the packaging entry points on 2026-12-13.

## Main progress (2026-12-11)

- **Studio capture and review.** [Studio #61](https://github.com/JCHENG-Robotics/jcheng-studio/pull/61) brings the Titan AGX and DexHand S‑T workspaces together with the capture and review workbenches. The new workflows have mock and offline evidence. Hardware sessions and physical replay acceptance remain open.
- **Feature-maturity policy and registries.** [.github #69](https://github.com/JCHENG-Robotics/.github/pull/69) adds an advisory feature-level maturity policy, [ADR-0001](docs/adr/ADR-0001-feature-maturity-registry.md), a v1 feature-registry schema and registries for 17 repositories (20 features). G2/G3 evidence files are persisted under `features/evidence/`, and the generated [capability profile](profile/CAPABILITY-PROFILE.md) separates Stable Core, Active Development and Research Frontier. Eight offline capabilities (A1–A8) are recorded `stable` with owner approval bound to a revision, an approved ESS-G2 independent-QA review decision (no review `evidence_ref`) and a 90-day maintenance promise. These are per-feature advisory maturity records, not a repository acceptance, independent verification or deployment authorization.
- **Advisory CI only.** A `feature-registry-advisory` workflow and `features/verify.sh` run the read-only `jcheng-ops maturity` tooling with `continue-on-error`; they never block a merge, promote a feature or grant an approval.
- **Ops auditor.** [Ops #85](https://github.com/JCHENG-Robotics/jcheng-ops/pull/85) adds `python3 -m engineering maturity inventory|verify|render`, a read-only auditor and matrix renderer, and hardens the rules (G9 required for hardware `stable`, evidence bound to a revision, failed evidence excluded, duplicate gates and external-dependency cycles rejected, schema bundled in the installed package; the release verifier now accepts reachable historical commits). 331 engineering + 9 runtime tests pass locally on 2026-12-11; no target repository is written.
- **Research records, still drafts.** Research [#53](https://github.com/JCHENG-Robotics/jcheng-research/pull/53) (DTC-CRM contact envelope for the measured tray/slot pair), [#54](https://github.com/JCHENG-Robotics/jcheng-research/pull/54) (PiPER X kinematic identity) and [#58](https://github.com/JCHENG-Robotics/jcheng-research/pull/58) (OCM Generation-1 physical simulation evidence) add offline and simulation records. All remain drafts with the reviewer pending; none is an accepted research, hardware or product claim.
- **Profile.** [.github #70](https://github.com/JCHENG-Robotics/.github/pull/70) replaces the frozen ArmPi debug-console screenshot with the current JCHENG Studio data-review workbench, using synthetic sample data.

Deployment remains **NOT READY**, no stable ecosystem release exists, and the contract pins are unchanged from 2026-12-10.

## Main progress (2026-12-10)

- **OCM offline evidence.** The [RGB-D reserve stress test and fixture-depth diagnostic](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md) reached Simulation main through [PR #45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45) on 2026-12-10. The diagnostic flagged all 13 previously observed reserve exceedances across 520 offline replay combinations, and all 40 clean frames passed. C5 remains blocked. Physical camera calibration and insertion remain unverified.

- **Offline dataset QC.** [Learning #76](https://github.com/JCHENG-Robotics/jcheng-learning/pull/76) adds a reproducible native-dataset quality gate: `jcheng-dataset qc plan|decide` records episode review and batch decisions, and the LeRobot exporter accepts only an approved decision through `--qc-selection`. Offline tooling only; no dataset was re-exported for training and no policy result changed.
- **Contract state.** The v0.9.0 skill-consumer data contract is now recorded consistently in the roadmap, compatibility matrix and consumer documentation. System, Studio, Applications, Teleop and Skills pin `>=0.9,<0.10` and `sha256:e2688e93…`; Mobile remains on v0.8.0, Learning on v0.5.0, and Devices, Scenarios and Simulation on v0.3.0. The signed ArmPi deployment pin remains v0.2.0.
- **Records, not results.** Ops published the OCM regression/C5-aperture and fixture-depth replay activity records ([#79](https://github.com/JCHENG-Robotics/jcheng-ops/pull/79), [#81](https://github.com/JCHENG-Robotics/jcheng-ops/pull/81)) on 2026-12-09; they add evidence records, not new hardware results. Apart from the Learning QC change, no synced repository main moved after 2026-12-08.

These are post-snapshot progress records. Deployment remains **NOT READY**, the ecosystem has no stable release, and the dated machine-readable baseline keeps its original scope.

## Main progress (2026-12-08)

- **PiPER X simulation.** [KIC G1.2](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/28) adds offline image lineage and Studio diagnostics. [GSH seating study](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/43) demonstrates model-specific seating results. The separate [OCM C5 geometry audit](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/44) still rejects its frozen C5 air-approach cases. [Isaac Sim diagnosis](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/22) remains blocked.
- **Data and tools.** The [Learning audit](https://github.com/JCHENG-Robotics/jcheng-learning/pull/73) traced 586 removed frames during historical image deduplication. The [KIC benchmarks](https://github.com/JCHENG-Robotics/jcheng-benchmark/pull/26) passed recorded-lineage and synthetic-solver checks. The [Studio viewer](https://github.com/JCHENG-Robotics/jcheng-studio/pull/54) consumes an offline diagnostic export.
- **Acceptance.** The [retention preregistration](https://github.com/JCHENG-Robotics/jcheng-research/pull/49) and [MVE2 precollection](https://github.com/JCHENG-Robotics/jcheng-research/pull/52) are preparation for future trials. Formal tray blind scoring still lacks eligible trials. Physical calibration and ecosystem deployment remain unverified.

## Main progress (2026-12-07)

The skill-consumer data contract v1 is accepted and interfaces [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0) is annotated at 0dc7f73 (sha256:e2688e93…). System, Studio, Applications, Teleop and Skills pin it on main. Mobile still pins v0.8.0 (intent_source); [#13](https://github.com/JCHENG-Robotics/jcheng-mobile/pull/13) changed only its changelog. Learning retains v0.5.0; Devices, Scenarios and Simulation retain v0.3.0; Perception retains its waiver. The signed ArmPi deployment pin remains v0.2.0.

The [OCU Generation-1 report](docs/programs/OCU-20261206-G1.md) records offline evidence and its limits. The [DTC report](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/3940049/docs/DTC-20261206-G1-REPORT.md) records MuJoCo results and the Isaac Sim startup blocker. The [blind tray report](https://github.com/JCHENG-Robotics/jcheng-research/blob/bf48214/experiments/20261207-piper-tray-acceptance/result.md) has zero scoreable formal blind trials. Skills main carries the untagged offline v0.2.0 candidate. At the 2026-12-07 sync, ecosystem candidate 0.3.0-rc.1 remained partially verified and deployment was not ready.

## Ecosystem progress (2026-12-06)

- **Skill library admitted to the taxonomy (offline):** `jcheng-skills` is
  registered as an L3 SKILL repository on 2026-12-05 (PR #60, decision D-11):
  six reference skills (`pick`, `transport`, `align`, `insert`, `retreat`,
  `verify_insertion`), one deterministic mock provider, three mock bindings,
  eight repository-local schemas and 145 tests. Its five-document set is
  present; it is a v0.1.0 candidate, untagged, offline and **admission is
  pending review**. It joins no DDS graph, starts no node, opens no device and
  defines no task success; task success remains with `jcheng-scenarios`,
  orchestration with `jcheng-applications` and execution with
  `jcheng-system`.
- **Boundary findings are commit-bound (2026-12-04):** the report-only
  architecture checker now stamps every finding with the repository HEAD
  (`repo_commit`) and emits the implemented `rule_catalog` plus
  `coverage_gaps` (design B9 evaluation claims, B11 asset provenance and B12
  docs are not fully implemented). B11 skips `FROZEN` repositories, removing
  one false positive (27 → 26 findings on the 2026-12-04 workspace). The
  report states that a clean rule does not imply the design rule exists or the
  repository is compliant. 23 checker tests and `scripts/check_org_files.sh`
  pass. No target repository is modified.
- **Reusable ROS build defaults to Jazzy (2026-12-05):** the organization
  `reusable-ros-build.yml` default distro and the profile toolchain line moved
  from Humble to Jazzy, matching the 2026-12-02 ecosystem baseline.
- **Research workspace (2026-12-04):** `jcheng-research` adds the nanoAstra
  VLM assessment (simulation-only, paused protocol; the 17.8% headline is not
  a real-robot result), the K27 historical experience mining/integration report
  (classical CV beats the neural baseline at h8; ACT underfits; SE(3)
  orientation fails) and a reproducible analysis-scene replay reference
  (`jcheng-simulation` PR #13 `--scene-variant analysis`; 64 picked / 68 placed
  / 0 errors, per-episode identical to 2026-12-03). It now holds 20 draft
  reports and 13 experiment records; none is independently reviewed.
- **Mobile Jazzy migration and static geometry (2026-12-03):** `jcheng-mobile`
  v0.2.0 migrates to Jazzy Nav2 1.3 — `nav2_navfn_planner::NavfnPlanner` and
  `nav2_behaviors::*` class names, BT plugin auto-discovery, `collision_monitor`
  kept in the velocity chain, docking/route parameter sections and a trimmed
  `navigation_launch_mobile.launch.py` without those servers. The measured M10
  mount `(-0.225, +0.200, -0.980) m`, yaw 0, and chassis footprint
  `0.66 x 0.60 m` are applied to the launch, URDF and costmaps (inflation
  0.75 m). The Orin/Jazzy static bring-up (10 Hz scan, 10 Hz ICP odometry with
  sub-millimetre static noise, map, Nav2 active, planner-only path succeeded)
  is recorded. `collision_monitor` configures but is **unusable**: the
  self-occluded M10 reports `STOP (footprint)` with no obstacle. Motion,
  navigation, drift and the remaining chassis geometry stay unverified.
- **Deployment remains NOT READY.** No real motion or hardware output is
  authorized by this repository.

## Previous progress (2026-12-03)

- **Release registry:** the first machine-readable ecosystem candidate,
  `0.3.0-rc.1` (release-candidate, partially verified; deployment **NOT
  READY**), records the exact cross-repository combination in
  [`releases/ecosystem-0.3.0-rc.1.json`](releases/ecosystem-0.3.0-rc.1.json).
  There is **no stable ecosystem release** and no v1.0. The manifest pins
  commits and contract hashes; it never overrides a repository version.
- **Repository release candidates:** annotated tags and draft Releases were
  created for `jcheng-perception v0.2.0` (`5966847`), `jcheng-system v0.3.0`
  (`4e33e69`), `jcheng-studio v0.11.0` (`89e32ef`), `jcheng-teleop v0.4.0`
  (`b696eac`), `jcheng-learning v0.3.0` (`5c31ed3`), `jcheng-applications
  v0.2.0` (`b3f1bca`), `jcheng-benchmark v0.2.0` (`db281be`), `jcheng-devices
  v0.2.0` (`d5ec428`), `jcheng-simulation v0.2.0` (`faf7e12`) and
  `jcheng-scenarios v0.1.1` (`370b5a5`). No Release is published. These tags
  are release candidates, not a production or deployment acceptance.
- **Interfaces reconciliation:** `jcheng-interfaces` #34 reconciles
  `pyproject.toml` from the stale `0.2.0` declaration to `0.8.0`; no IDL,
  schema or contract hash changed (`sha256:bbaf1edc…`).
- **System servo streaming (system phase P5, offline):** `jcheng-system` adds the ROS-free
  20 Hz `ServoStream` loop core and an opt-in gateway-hosted
  `servo_stream_target` host. The loop keeps the lease, safety veto, step and
  duration limits in-process and stops with a latched hold on a lost lease,
  latched safety, refused setpoint or exhausted hold budget. This is software
  and test evidence (19 tests); **no hardware 20 Hz streaming run exists**.
- **PiPER X and calibration (2026-12-03, post-tag main):** perception extends
  the wrist kinematic package into the j4 working band (board spread 43.46 →
  4.32 mm; leave-one-out max 5.10 mm over 13 poses; j4 55–56° remains
  extrapolation). The P3 two-view tray bound is still unmet (52.6 mm
  top-vs-wrist residual; the cause is the wrist depth/plane fit, not the
  extrinsic), and the translucent tray remains not depth-measurable.
- **Studio and perception camera previews:** Studio removes the independent
  PiPER camera preview relay added on 2026-12-02 (backend route, frontend card
  and tests deleted; the overview camera feeds remain). Perception retires its
  separate operator preview service and makes the producer the only camera
  owner, publishing `<top|wrist>.jpg` taps for other tools. Neither change
  opens a device in Studio or adds motion authority.
- **Devices JCR identity v0.2.0:** `jcheng-devices` main adds the JCR-NAMING-001
  identity index and standard v0.2.0: component roles/counts, `kind: asset`,
  enforced category↔profile mapping, `JCR-MMR-003` (dual PiPER X capture
  platform) and `JCR-EDGE-001` (Jetson AGX Thor asset). Additive only; 34
  identity tests, 159 total. It is on main after the `v0.2.0` tag.
- **Learning K27 annotation:** `jcheng-learning` main adds an optional `annot`
  extra for the K27 offline bottle annotation and dataset QA (config, detector,
  annotation, assembly, QA; 6 tests, suite 222). Ultralytics YOLO-World is
  AGPL-3.0 and opt-in; no weights, reference images or datasets are committed.
- **Simulation:** `jcheng-simulation` absorbs the PiPER X MuJoCo replay/RL/DSRL
  pipeline and records its provenance and baseline-scene caveats (owner
  permission for the `agx_arm_sim`-derived code). The `v0.2.0` tag predates the
  absorption, so the tag does not contain it.
- **Research 5090 / RLT / Thor:** `jcheng-research` absorbs read-only source
  records from the owner's 5090 trees: π₀.₅ + RL-token stage 1 (vision-tower
  key mismatch, teacher-forcing shortcut, per-sample `prev_dropout`), Jetson
  Thor FP16 π₀.₅/FlashRT notes (828-vs-968 mask trap, dual-PiPER 14-key driver
  interface) and the Piper X v1.1 geometry sync (real 57.0 mm vs simulated
  81.26 mm grasp opening; 0/101 replay pickup). Nothing was executed, and no
  weights or vendor assets were copied. 18 draft reports and 12 experiment
  records exist; none is independently reviewed.
- **Deployment remains NOT READY.** No real motion or hardware output is
  authorized by this repository.

## Previous progress (2026-12-02)

- **Contracts:** `jcheng-interfaces` **v0.7.0** (additive `SERVO` motion kind
  and the optional `ethernet_arm` backend control-mode/impedance block;
  manifest `sha256:6919c437…`; tag `v0.7.0` → `63e21a0`) and **v0.8.0**
  (generation-bound leases and classified stop kinds —
  `ControlLease.generation`, `SafetyState.safety_generation`/`stop_kind`,
  `LEASE_GENERATION_STALE`; manifest `sha256:bbaf1edc…`; tag `v0.8.0` →
  `a88d261`) were tagged on 2026-12-02. `jcheng-system`, `jcheng-studio`,
  `jcheng-applications` and `jcheng-teleop` pin `>=0.8,<0.9`;
  `jcheng-learning` remains on v0.5.0; mobile, devices, scenarios and
  simulation remain on v0.3.0; perception keeps its recorded waiver. The ArmPi
  deployment remains on the signed **v0.2.0** pin.
- **System runtime (65 mainline commits since 2026-12-01):** generation-bound
  leases and classified stops, stop-lifecycle ordering and feedback-freshness
  fixes, CAN health classification with gated TX, observation masks, R8 refill
  identity/loopback, D19 execution identity, an opt-in D41 ROKAE RT backend
  (one 1 s hardware hold; RT start stays off by default), bounded idempotency
  admission and simulator-bridge fixes. The offline suite is 506 tests.
- **PiPER X:** five supervised `SERVO` sessions (11/11 or 6/6 setpoints at
  10 Hz; final per-joint error <0.0005 rad) and one two-view fused Cartesian
  servo run (100/100 setpoints, median 0.1998 s tick, settled 0.84 mm /
  0.16 deg). The fused run is one run, not a repeatability or grasp claim, and
  a second probe hit `STEP_LIMIT` at 2.0 deg/tick.
- **Perception (28 mainline commits since 2026-12-01):** a constant-velocity
  pose tracker with a ~2x faster edge fit, a 10 Hz moving-target camera-shadow
  run (100 ms prediction error 0.015 mm median versus ~7 mm for a zero-order
  hold), an offline tray-target benchmark whose P1 ≤1 px median criterion is
  **not met**, and the servo-fusion evidence bundle. Camera-only; no arm
  motion.
- **Studio and Ops (12 mainline commits each):** Studio adopts v0.8.0, fails
  closed on unknown device state and serializes device switching, and keeps a
  latched PiPER stop read-only rather than degraded. Ops adds the host-side,
  read-only Engineering Ops M1/M1.1/M1.2 evidence plane (97 tests), Pilot 01
  consolidation and post-pilot transition reports; runtime ops are unchanged.
- **Devices, applications and teleop:** `jcheng-devices` adds the
  protocol-aware `device-profile.v2` (protocol/controller/node map, safety
  envelope, attachment and mount; v1 profiles still load; 134 tests).
  `jcheng-applications` and `jcheng-teleop` adopt v0.8.0 with no runtime change;
  teleop fixes stop-and-release on abnormal exit and recorder faults and adds
  the D17 PICO input adapter.
- **Learning and research:** learning adds the legacy K27 dual-arm corpus
  import (A17), the observation-bound refill envelope, the canonical event
  stream adapter and a normalized acceptance vocabulary. Research publishes a
  time-quality/clock-domain report; 15 draft reports and 9 experiment records
  exist, none independently reviewed.
- **Deployment remains NOT READY.** No real motion or hardware output is
  authorized by this repository.

## Previous progress (2026-12-01)

- **Baseline 1 is COMPLETE** as an offline integration baseline. Record #40 is
  merged; this is not a v1.0 release, a deployment authorization or a hardware
  acceptance.
- **Contracts:** `jcheng-interfaces` **v0.6.0** was tagged on 2026-12-01 (the
  additive `robot-profile.v2` `ethernet_arm` kind; manifest
  `sha256:60e9afd2…`; tag `v0.6.0` → `29fc545`). `jcheng-system`,
  `jcheng-studio`, `jcheng-applications` and `jcheng-teleop` pin it;
  `jcheng-learning` remains on v0.5.0 (`SkillIntent`; `sha256:d2185f40…`);
  mobile, devices, scenarios and simulation remain on v0.3.0
  (`sha256:8bc92d18…`); perception keeps its recorded waiver. The ArmPi
  deployment remains on the signed **v0.2.0** pin (`sha256:afca22…`).
- **Platform:** ArmPi Ultra is `Frozen`. PiPER X is P2 read-only plus P3
  supervised evidence: one single-trial pick/place passed (grasp, transport,
  seat, release) and a later tray retry **failed at the seat**; 10/10 transport
  hovers completed (bus-FK ε p95 0.690 mm; ε + camera η-repeat p95 0.72 mm); a
  clean 3.0 s `JOINT_STEP`, a mid-motion lease-loss hold and a depth-target dry
  run are recorded. Stop latency, seating verification and repeatability are
  not measured. AR5 has a read-only xCore joint-state probe on both controllers
  and a dual-arm profile, but remains behind its identity gate.
- **New repositories:** `jcheng-devices` v0.1.0 (10 device profiles / 7
  capability profiles, official PiPER X and AR5 data pulls, offline only),
  `jcheng-scenarios` v0.1.0 (three admitted scenarios, eight schemas, offline
  only; a 2026-12-01 tray pick/place task record links `reagent_transfer`, but
  is not a scenario result) and `jcheng-skills` v0.1.0 candidate (six reference
  skills, one deterministic mock provider, three mock bindings, eight
  repository-local schemas; offline, untagged and admission pending review).
- **Recent versions:** `jcheng-studio` v0.10.0 (one supervised M4
  hardware-acceptance step), `jcheng-system` 0.3.0-dev0, `jcheng-learning`
  v0.2.0 (M3 mock closed loop), `jcheng-applications` v0.1.0,
  `jcheng-teleop` v0.3.0, `jcheng-research` v0.1.0.
- **Research:** 14 dated draft reports and 9 experiment records exist; none is
  independently reviewed and none supports a product or hardware claim.
- **Deployment remains NOT READY.** No real motion or hardware output is
  authorized by this repository.

## Baseline 1 (2026-11-28)

The ecosystem completed its first **offline integration baseline**:

- **DEVELOPMENT READY: YES.**
- **OFFLINE INTEGRATION READY: YES.**
- **BASELINE 1 COMPLETE: YES** — record #40 is merged; the status is effective
  on the ratified main.
- **DEPLOYMENT READY: NO.**

| Baseline 1 result | Evidence |
|---|---|
| Contract `jcheng.offline-artifact-contract.v1` 1.0.0 **Accepted**; offline vocabulary `contracted` | interfaces PR #20/#21 (`426f371`); scenarios #5 (`1c21885`) |
| Real CLI cell integration | arm + gripper + camera; `matched_with_unverified`; DOF 5≥4; reach/payload/aperture/resolution unverified |
| Eight-case synthetic mock ore-sorting task | 8/8 classifications; only `normal` succeeds; benchmark INCONCLUSIVE / test PASS / test FAIL |
| Three-arm registration | ArmPi Ultra 5-DOF reference; PiPER X 6-DOF candidate; ROKAE **AR5L/AR5R** 7-DOF planned dual-arm pair |
| Final main regression | interfaces 22, devices 123, scenarios 116, applications 218+5, system 191, mobile 50, studio 13+222, perception 107, learning 68, teleop 218, simulation 86+2, benchmark 61, ops 9, `.github` 20 |
| Developer handover | `QUICKSTART.md`, `DEVELOPER_GUIDE.md`, `.github/dev/baseline1-acceptance.sh`, first R&D task |
| Deployment | **NOT READY**; no real motion or hardware output authorized |

The detailed record is in [`docs/baseline1/ratification/`](docs/baseline1/ratification/README.md).
This is not a v1.0 release claim and no release/tag has been created.

## Platform pivot (2026-11-28)

The owner approved a platform pivot on 2026-11-28. It changes the hardware plan,
not the Baseline 1 record:

- **ArmPi Ultra is `Frozen`.** The read-only demo, deployment files, image
  digest and rollback path are retained; motion-authority revocation is pending
  operator action. Do not restart the vendor container.
- **The successor is a fixed-cell PiPER X.** P2 is read-only in progress (two
  CAN channels; leader read-only). P3 has supervised evidence through
  2026-12-01: one single-trial pick/place passed (grasp, transport, seat and
  release, all bus-verified) and a later tray retry did not seat; 10/10 hover
  repeats, a clean 3.0 s `JOINT_STEP`, a lease-loss hold and a depth-target dry
  run are recorded. These are single-trial or repeatability records, not a
  production acceptance; stop latency, seating verification and a repeatable
  pick/place remain unmeasured.
- **AR5 is gated** on six identity facts (vendor/model, controller topology, SDK
  and license, xCore Ethernet/real-time, URDF/joint signs/limits, gripper interface).
  The AR5/AR5L/AR5R profiles carry official URDF limits with
  `data_status: partial`, a read-only xCore joint-state probe ran on both
  controllers, and the dual-arm profile is a description only; no realtime
  slice, calibration or motion session exists.
- **Mobile manipulation is P7, deferred.** `jcheng-mobile` stays dormant.
- **M6 S14 and the ecosystem G8 re-run are retired** with the platform, not
  deferred. S13/S17 remain valid ArmPi evidence.
- **Contracts:** `jcheng-interfaces` v0.7.0 (`SERVO` kind and optional
  `ethernet_arm` backend) and v0.8.0 (safety generations and classified stop
  kinds) were tagged on 2026-12-02. See [Main progress](#main-progress-2026-12-07) for v0.9.0 and the current consumer pins. The signed v0.2.0 pin
  (`afca22…`) remains the deployed contract for the ArmPi runtime. The device
  registry holds 10 device profiles / 7 capability profiles; the scenario
  catalog holds three admitted scenarios.

The public summary is [`docs/platform-transition.md`](docs/platform-transition.md);
the architecture is [`docs/architecture.md`](docs/architecture.md). No dates are
promised.

## Previous state (2026-11-26)

> Historical snapshot. Current platform state is in “Platform pivot” above and
> the current versions are in the repository `VERSION` files.

- M1–M5.2 are complete; M6 S13 replay (21/21) and S17 real MoveIt plan-only
  pass. S14 base and a full G8 re-run remain.
- Ecosystem repositories: `.github`, `jcheng-interfaces`, `jcheng-system`,
  `jcheng-manipulation` (frozen baseline), `jcheng-mobile`, `jcheng-perception`,
  `jcheng-learning`, `jcheng-simulation`, `jcheng-studio`,
  `jcheng-applications` and `jcheng-ops`. `jcheng-research` is a public
  investigation workspace. `jcheng-mobile-bench` is an explicitly labelled
  bench sandbox and is not released.
- `jcheng-learning` (v0.1.0) is an offline dataset/training/policy-artifact
  boundary: no runtime node, policy or hardware access.
- `jcheng-simulation` (v0.1.0) is an offline multi-robot plant engine on domain
  43: deterministic mock verified, Gazebo Harmonic partially verified, no
  hardware access and no motion to the real system.
- `jcheng-benchmark` is a BENCH-layer, offline read-only benchmark harness
  (v0.1.0, experimental). It is outside the runtime dependency graph and has no
  recorded or hardware result yet.
- `jcheng-studio` (operator console, v0.7.0) and `jcheng-applications` (task
  orchestration, v0.1.0) are L4 repositories. Both use the gateway HTTP/WS
  boundary; neither joins a DDS domain, opens a device or executes motion.
  Studio has a ported console, read-only REST/WS, a session store and replay;
  Applications has an offline recipe/planning/runner core and a read-only
  transport. `jcheng-research` (public, v0.1.0) produces reports and
  decisions only; it is outside the runtime graph.
- Documentation standard: every product repository carries `README.md`,
  `README.zh-CN.md`, `ROADMAP.md`, `CHANGELOG.md` and `ACCEPTANCE.md`. The
  language switch is the first line after the H1. See
  [docs/documentation-standard.md](docs/documentation-standard.md).
- This repository has no `LICENSE`. `jcheng-mobile` was initialized with an MIT
  `LICENSE`; the other new repositories have none. The third-party and
  copyright review is pending, and the mobile file is retained pending review
  rather than removed retroactively. See
  [docs/license-review.md](docs/license-review.md).
- The reusable workflows gate M1–M6 in the three original repositories. New
  repositories are admitted under [docs/repo-taxonomy.md](docs/repo-taxonomy.md).

## Documents

| Document | Content |
|---|---|
| [profile/README.md](profile/README.md) | Organization profile (English canonical) |
| [profile/README.zh-CN.md](profile/README.zh-CN.md) | Organization profile (Chinese translation) |
| [profile/assets/README.md](profile/assets/README.md) | Profile SVG/photo provenance and maintenance |
| [docs/architecture.md](docs/architecture.md) | Layers, repository responsibilities, dependency rules and the single motion path |
| [docs/evidence.md](docs/evidence.md) | Status vocabulary, evidence classes, frozen baseline and Baseline 1 |
| [docs/platform-transition.md](docs/platform-transition.md) | ArmPi freeze, PiPER X, AR5 gate and P0–P7 |
| [docs/safety-and-limitations.md](docs/safety-and-limitations.md) | Safety non-claims, limitations, license and governance |
| [docs/baseline1/ratification/README.md](docs/baseline1/ratification/README.md) | Baseline 1 acceptance, manifest, QA, freeze record |
| [ROADMAP.md](ROADMAP.md) | Ecosystem milestones M0–M8, Baseline 1 and current state |
| [CHANGELOG.md](CHANGELOG.md) | Ecosystem-level change record |
| [ACCEPTANCE.md](ACCEPTANCE.md) | Ecosystem acceptance status and evidence |
| [releases/ecosystem-0.4.0-rc.1.json](releases/ecosystem-0.4.0-rc.1.json) | Ecosystem release candidate manifest, 0.4.0-rc.1 (machine-readable) |
| [releases/ecosystem-0.3.0-rc.1.json](releases/ecosystem-0.3.0-rc.1.json) | Previous ecosystem release candidate manifest, 0.3.0-rc.1 (history) |
| [docs/release-management-policy.md](docs/release-management-policy.md) | Repository release rules and the ecosystem release registry |
| [docs/ecosystem-version-roadmap.md](docs/ecosystem-version-roadmap.md) | Candidate ecosystem 0.2.0–1.0.0 route |
| [docs/compatibility-matrix.md](docs/compatibility-matrix.md) | Declared contract and system-API compatibility |
| [acceptance/ecosystem-2026-12-17.json](acceptance/ecosystem-2026-12-17.json) | Machine-readable 2026-12-17 acceptance snapshot (schema v1; reviewer pending) |
| [acceptance/ecosystem-2026-12-16.json](acceptance/ecosystem-2026-12-16.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-12-11.json](acceptance/ecosystem-2026-12-11.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-12-10.json](acceptance/ecosystem-2026-12-10.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-12-06.json](acceptance/ecosystem-2026-12-06.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-12-03.json](acceptance/ecosystem-2026-12-03.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-12-02.json](acceptance/ecosystem-2026-12-02.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-12-01.json](acceptance/ecosystem-2026-12-01.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-11-30.json](acceptance/ecosystem-2026-11-30.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-11-27b.json](acceptance/ecosystem-2026-11-27b.json) | Previous machine-readable acceptance (history) |
| [acceptance/ecosystem-2026-11-26.json](acceptance/ecosystem-2026-11-26.json) | Earlier machine-readable acceptance (history) |
| [docs/documentation-standard.md](docs/documentation-standard.md) | Document standard and status vocabulary |
| [docs/repo-taxonomy.md](docs/repo-taxonomy.md) | Repository layers, dependency direction and admission checks |
| [docs/templates/](docs/templates/) | README / ROADMAP / CHANGELOG / ACCEPTANCE templates |

## Layout

```text
profile/README.md                 Organization profile (English)
profile/README.zh-CN.md           Organization profile (Chinese translation)
profile/assets/                   Self-contained SVG and photo assets
ROADMAP.md                        Ecosystem roadmap
CHANGELOG.md                      Ecosystem changelog
ACCEPTANCE.md                     Ecosystem acceptance report
acceptance/                       Machine-readable acceptance reports (schema v1)
CONTRIBUTING.md                   Contribution process
SECURITY.md                       Vulnerability and secret handling
GOVERNANCE.md                     Roles, review and release authority
CODEOWNERS.template               Copied into each repository
.github/workflows/                Reusable workflows + organization health check
actions/                          Composite Actions
ISSUE_TEMPLATE/                   Issue, feature, design and config templates
docs/                             Organization policies, architecture, evidence,
                                  platform transition, safety and templates
```

## Constraints

- Every real-robot motion requires separate, explicit authorization; this
  repository contains no motion code.
- Third-party Actions are pinned to a full commit SHA; reusable workflows use
  the organization tag `v1`.
- Tokens, private keys, real site IPs and robot credentials are never committed.
- The policy is no `LICENSE` until the review closes. `jcheng-mobile` predates
  that policy with an MIT `LICENSE`; no further `LICENSE` is added and no MIT
  grant is claimed for the other repositories.
- Documents are English-canonical; product repositories carry a Chinese
  `README.zh-CN.md` translation.
