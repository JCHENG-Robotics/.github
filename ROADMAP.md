# JCHENG ecosystem roadmap

> Status: **Baseline 1 COMPLETE (2026-11-28; record #40 merged)**. This is an
> offline integration baseline, not a v1.0 release or a deployment authorization.
> **Ecosystem candidate `0.4.0-rc.1`** (2026-12-17) is the current machine-readable
> cross-repository record (release-candidate; every entry partially verified,
> deployment not ready); it is **not** a stable release. `0.3.0-rc.1`
> (2026-12-03) remains the first such record.
> Main branch pins and the offline skills candidate are recorded below.
> **Platform pivot (2026-11-28):** ArmPi Ultra is `Frozen`; the active platform
> plan is **P0–P7**; M6 S14 and the ecosystem G8 re-run are retired with the
> platform, not deferred; mobile is P7, deferred. PiPER X has P2 read-only and
> P3 evidence through a supervised single-trial pick/place plus five supervised
> `SERVO` sessions and one two-view fused servo run; AR5 has a read-only xCore
> probe and a dual-arm profile but remains behind its identity gate.
> Deployment remains **NOT READY**. No v1.0 release claim; no stable release.
> English canonical. Repository-local roadmaps live in each repository.

## Main progress (2026-12-19)

[Scenarios #17](https://github.com/JCHENG-Robotics/jcheng-scenarios/pull/17) merged the progress and acceptance documents for the `fixed_cell_transfer` 0.1.0 draft. The offline catalog gate reported four registered scenarios (three admitted and one draft), 24 profiles and zero errors on December 17. Site identifiers remain unconfirmed, and scenario parameters and thresholds remain unverified.

## Main progress (2026-12-17)

- **Studio component release.** [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) was published on 2026-12-17 from the annotated tag at `fef50a69`, which is also pinned by the ecosystem candidate. ST-15, ST-16 and ST-22 closed within the Studio-side offline and mock verification scope. The December 16 supervised single-arm replay remains the Studio hardware evidence for this release. Ecosystem deployment remains not ready.
- **0.4.0-rc.1 candidate manifest.** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75), [#76](https://github.com/JCHENG-Robotics/.github/pull/76) and [#77](https://github.com/JCHENG-Robotics/.github/pull/77) record [`releases/ecosystem-0.4.0-rc.1.json`](releases/ecosystem-0.4.0-rc.1.json) (release-candidate; eight repository entries bound to merged default-branch commits; predecessor `0.3.0-rc.1`; `jcheng-interfaces` v0.9.0). The summary declares offline, integration and hardware verification for the candidate scope, but every repository entry is `partially_verified` and `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`). It is not a stable release; no tag or GitHub Release is published and reviewer sign-off is pending.
- **PiPER fixed-cell offline entry (E08).** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75) adds [`dev/piper-fixed-cell-offline.sh`](dev/piper-fixed-cell-offline.sh): mock-only validation of candidate SHAs, contract hash and mode, then Devices, Scenarios, Applications and Benchmark offline. No device, DDS or motion.
- **E09 site admission, E10 stop test and E11 formal batch.** [.github #76](https://github.com/JCHENG-Robotics/.github/pull/76) records the PiPER fixed-cell site admission (arm H-V1.2-1 / S-V1.9-1, DexHand firmware 27143; hand-eye 1.1 mm / 0.23 deg, D435i base extrinsic, table plane RMS 2.05 mm; provisional identifiers/tolerances). [.github #77](https://github.com/JCHENG-Robotics/.github/pull/77) binds the supervised site hardware results to the candidate: E10 stop test N=10, `ui_to_physical_stop` max 30.66 ms / p95 29.81 ms vs 100 ms bound, post-stop displacement <=0.03 deg; E11 formal batch 10/10 slot->tape, zero edge_only/slipped/unknown/safety_abort, DexHand camera second view. Both are single-session L5 site results with provisional tolerances, settle override 0.8 deg, 0 N touch force (2.5 N touch loop unavailable), no independent metrology and no certified e-stop/brake/self-collision model. DexHand021 S-T is driven via the site CAN FD bridge outside the 0.9.0 contract.

Deployment remains **NOT READY**, no stable ecosystem release exists, and the contract pins are unchanged from 2026-12-11.

## Main progress (2026-12-16)

- **Studio v0.13.0 and supervised replay.** [Studio v0.13.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v0.13.0) was published on 2026-12-16. [Studio #81](https://github.com/JCHENG-Robotics/jcheng-studio/pull/81) records one supervised PiPER X follower-arm session on the v0.9.0 gateway after the failed preflight. One eight-second replay completed with bus verification. A separate run aborted on the software stop. Physical e-stop, gripper or payload and UNKNOWN recovery remain outside the verified scope. Ecosystem production deployment remains blocked.
- **Separate bench workstation.** [Studio #69](https://github.com/JCHENG-Robotics/jcheng-studio/pull/69) records PiPER X and DexHand021 S motion on one bench on December 14. Its local motion path remains under ecosystem authority review. [Studio #71](https://github.com/JCHENG-Robotics/jcheng-studio/pull/71) records manual feedback recovery and offline tests of the automatic recovery patch.
- **Offline PiPER data replay.** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) records a same-platform offline reimport of 179 historical episodes. It preserved 115,989 source rows and recovered 4,345 rows. Formal training admission remains pending independent review, calibration binding and action acknowledgement.
- **Studio LAN workbench clarified.** [.github #72](https://github.com/JCHENG-Robotics/.github/pull/72) records [Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) and [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) as a browser-based device, capture and review workbench with a Thor review bridge; the Studio gateway keeps device authority, and [Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) retired desktop package entry points on the historical packaging branch. The lab run issued no physical motion, new recording, conversion or review writes; that LAN lab run did not verify physical replay or deployment.
- **Profile, QC and OCM evidence synced.** [.github #68](https://github.com/JCHENG-Robotics/.github/pull/68) aligns the profile and acceptance pages with offline dataset QC (Learning #76) and the [RGB-D reserve stress test and fixture-depth diagnostic](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md) (Simulation [#45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45)): 520 offline replay combinations, all 13 previously observed reserve exceedances flagged, 40 clean frames passed. C5 stays blocked; physical camera calibration and insertion remain unverified.
- **System HTTP holder binding.** [System #168](https://github.com/JCHENG-Robotics/jcheng-system/pull/168) binds a missing HTTP `holder` from `lease_id` before validation, matching the DDS runtime node and the v0.9 `MotionCommand` schema; an explicit mismatch still fails `NOT_LEASE_HOLDER` and `require_holder` stays enabled. System repository checks used offline fixtures (no ROS/DDS, device, CAN or hardware run). full offline suite **699 passed** (2026-12-16), repository gate OK, `LOCK OK`. The separate Studio acceptance above covers one supervised follower-arm session.
- **Learning dataset provenance and session mapping.** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) preserves selected LeRobot source rows, exact video PTS, timing and transformation history, rejects copied bus evidence and treats state-derived records as unverified for training. [Learning #79](https://github.com/JCHENG-Robotics/jcheng-learning/pull/79) requires a pinned PiPER session mapping (`jcheng.piper.session-mapping.v1`) and verifies its lineage; the generic range table and loose gripper override are no longer accepted. Offline only; repository gate **477 passed, 16 skipped**; no physical timing, export or training approval follows.
- **Simulation record.** [Simulation #49](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/49) records the merged RGB-D fixture diagnostic in its five-document set; repository gate **272 passed, 9 skipped**. Offline MuJoCo only; C5 remains blocked.

Deployment remains **NOT READY**, no stable ecosystem release exists, and the contract pins and P3/AR5 gates are unchanged from 2026-12-11.

## Studio LAN workbench (2026-12-13)

[Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) and [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) brought the [browser-based LAN workbench](https://github.com/JCHENG-Robotics/jcheng-studio/blob/f463704578485779e91a0fb7b041d8070e1ab3ac/docs/LAN_WORKBENCH.md) into main, with shared device, capture and review navigation and a Thor review bridge. The Studio gateway retains device authority. [#64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) retired desktop package entry points on the historical packaging branch. The LAN checks do not advance physical replay acceptance.

## Studio branch verification (2026-12-12)

[Studio #63](https://github.com/JCHENG-Robotics/jcheng-studio/pull/63) merged to `codex/studio-unified-current` on 2026-12-12. The pinned December 12 commit contained an [Ubuntu 24.04 desktop launcher, loopback user service, and `jcheng` .deb builder](https://github.com/JCHENG-Robotics/jcheng-studio/tree/cb38bf2626f8f794fcf68151e183f8e410b9ab80/desktop). The package was unpublished. [Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) removed the packaging entry points on 2026-12-13.

## Main progress (2026-12-11)

- **Studio capture and review.** [Studio #61](https://github.com/JCHENG-Robotics/jcheng-studio/pull/61) brings the Titan AGX and DexHand S‑T workspaces together with the capture and review workbenches. The new workflows have mock and offline evidence. Hardware sessions and physical replay acceptance remain open.
- **Feature maturity (advisory).** [.github #69](https://github.com/JCHENG-Robotics/.github/pull/69) adds a feature-level maturity policy, ADR-0001, a v1 registry schema and 17 repository registries covering 20 features. Eight offline capabilities (A1–A8) are recorded `stable` with owner approval, a bound revision, an approved ESS-G2 review decision (no review `evidence_ref`) and a 90-day maintenance promise; three are `beta`, eight `experimental` and one not started. The generated capability profile groups them into Stable Core, Active Development and Research Frontier.
- **Read-only auditor.** [Ops #85](https://github.com/JCHENG-Robotics/jcheng-ops/pull/85) adds `engineering maturity inventory|verify|render`; a local advisory run on 2026-12-11 reports 0 errors and 0 warnings across 17 registries. CI uses the workflow with `continue-on-error`, so it does not enforce acceptance.
- **Research drafts.** Research [#53](https://github.com/JCHENG-Robotics/jcheng-research/pull/53) (DTC-CRM contact envelope), [#54](https://github.com/JCHENG-Robotics/jcheng-research/pull/54) (PiPER X kinematic identity) and [#58](https://github.com/JCHENG-Robotics/jcheng-research/pull/58) (OCM Generation-1 simulation evidence) remain drafts; none advances a P3 or deployment gate.

The deployment gate is unchanged: `stable` is a per-feature, owner-approved maturity record, not a stable ecosystem release; P3 remains single-run and deployment is **NOT READY**.

## Main progress (2026-12-10)

- **OCM offline evidence.** The [RGB-D reserve stress test and fixture-depth diagnostic](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md) reached Simulation main through [PR #45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45) on 2026-12-10. The diagnostic flagged all 13 previously observed reserve exceedances across 520 offline replay combinations, and all 40 clean frames passed. C5 remains blocked. Physical camera calibration and insertion remain unverified.

- **Offline dataset QC.** [Learning #76](https://github.com/JCHENG-Robotics/jcheng-learning/pull/76) adds a reproducible native-dataset quality gate: `jcheng-dataset qc plan|decide` records episode review and the LeRobot exporter accepts only an approved decision through `--qc-selection`. It is offline tooling; no dataset was re-exported for training and no policy result changed.
- **Contract pins.** The v0.9.0 skill-consumer data contract is recorded consistently across the ecosystem documents. System, Studio, Applications, Teleop and Skills declare `>=0.9,<0.10` and `sha256:e2688e93…`; Mobile stays on v0.8.0, Learning on v0.5.0, and Devices, Scenarios and Simulation on v0.3.0. The signed ArmPi deployment pin remains v0.2.0.
- **Records, not results.** Ops published the OCM regression/C5-aperture and fixture-depth replay activity records ([#79](https://github.com/JCHENG-Robotics/jcheng-ops/pull/79), [#81](https://github.com/JCHENG-Robotics/jcheng-ops/pull/81)) on 2026-12-09. They add evidence records, not new hardware results.

The P3 and deployment gates are unchanged: offline tray simulation retains its C5 blocker, the PiPER P3 evidence remains single-run, and deployment is **NOT READY**.

## Main progress (2026-12-08)

- **PiPER X simulation.** [KIC G1.2](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/28) adds offline image lineage and Studio diagnostics. [GSH seating study](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/43) demonstrates model-specific seating results. The separate [OCM C5 geometry audit](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/44) still rejects its frozen C5 air-approach cases. [Isaac Sim diagnosis](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/22) remains blocked.
- **Data and tools.** The [Learning audit](https://github.com/JCHENG-Robotics/jcheng-learning/pull/73) traced 586 removed frames during historical image deduplication. The [KIC benchmarks](https://github.com/JCHENG-Robotics/jcheng-benchmark/pull/26) passed recorded-lineage and synthetic-solver checks. The [Studio viewer](https://github.com/JCHENG-Robotics/jcheng-studio/pull/54) consumes an offline diagnostic export.
- **Acceptance.** The [retention preregistration](https://github.com/JCHENG-Robotics/jcheng-research/pull/49) and [MVE2 precollection](https://github.com/JCHENG-Robotics/jcheng-research/pull/52) are preparation for future trials. Formal tray blind scoring still lacks eligible trials. Physical calibration and ecosystem deployment remain unverified.

The P3 scope remains limited to separately recorded supervised hardware trials. The new simulation evidence supports offline follow-up and does not complete P3 or the deployment gates.

## Main progress (2026-12-07)

The skill-consumer data contract v1 is accepted and interfaces [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0) is annotated at 0dc7f73 (sha256:e2688e93…). System, Studio, Applications, Teleop and Skills pin it on main. Mobile still pins v0.8.0 (intent_source); [#13](https://github.com/JCHENG-Robotics/jcheng-mobile/pull/13) changed only its changelog. Learning retains v0.5.0; Devices, Scenarios and Simulation retain v0.3.0; Perception retains its waiver. The signed ArmPi deployment pin remains v0.2.0.

The [OCU Generation-1 report](docs/programs/OCU-20261206-G1.md) records offline evidence and its limits. The [DTC report](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/3940049/docs/DTC-20261206-G1-REPORT.md) records MuJoCo results and the Isaac Sim startup blocker. The [blind tray report](https://github.com/JCHENG-Robotics/jcheng-research/blob/bf48214/experiments/20261207-piper-tray-acceptance/result.md) has zero scoreable formal blind trials. Skills main carries the untagged offline v0.2.0 candidate. At the 2026-12-07 sync, ecosystem candidate 0.3.0-rc.1 remained partially verified and deployment was not ready. P1 consumer migration remains in progress.

## Platform pivot (2026-11-28)

The approved pivot freezes ArmPi Ultra and moves the platform to a fixed cell:
PiPER X as the production execution arm, AR5 behind a six-fact identity gate,
and mobile manipulation deferred to P7. P0–P7 supersede the M6/M7 platform
assumptions; the historical milestones below are kept for traceability.
See [`docs/platform-transition.md`](docs/platform-transition.md).

## Current state

| Item | State | Evidence |
|---|---|---|
| **Baseline 1 offline integration** | **COMPLETE** (record #40 merged, 2026-11-28) | `docs/baseline1/ratification/`; fixed-main real CLI cell + 8-case mock task + benchmark; 15-repo regression at the recorded snapshot |
| **Offline artifact contract 1.0.0** | **Accepted** (offline only) | interfaces #20/#21 `426f371`; scenarios #5 `1c21885`; golden vectors |
| **Device registration** | **10 profiles** / 7 capabilities; official PiPER X and AR5 data with `data_status: partial` | `jcheng-devices/registry/`; devices #7/#8/#9; offline only |
| Organization and three founding repositories | Complete (M1) | 111/111 API checks; `jcheng-ecosystem-bootstrap/M1-VERIFICATION.json` |
| Contracts `jcheng-interfaces` v0.2.0 | Complete (R5, 2026-11-27) — signed ArmPi deployment pin | Contract hash `sha256:afca22a4…35b1c`; signed tag `v0.2.0` verified |
| Contracts `jcheng-interfaces` v0.3.0 | Complete release (P1, 2026-11-28) — older consumer pin | Multi-chain contract (`sha256:8bc92d18…`): robot-profile v2, `chain_id`, gripper units; mobile, devices, scenarios and simulation remain on it |
| Contracts `jcheng-interfaces` v0.4.0 | Superseded before tagging (2026-11-30) | `intent_source` capability class on `main`; no tag; folded into v0.5.0 |
| Contracts `jcheng-interfaces` v0.5.0 | **Released 2026-11-30** — learning pin | Additive `SkillIntent` message; manifest `sha256:d2185f40…`; tagged at `ffc2272`; `jcheng-learning` remains on it |
| Contracts `jcheng-interfaces` v0.6.0 | Released/tagged 2026-12-01 — superseded consumer pin | Additive `robot-profile.v2` `ethernet_arm` kind (ROKAE xCore AR5); manifest `sha256:60e9afd2…`; tag `v0.6.0` → `29fc545` |
| Contracts `jcheng-interfaces` v0.7.0 | **Released/tagged 2026-12-02** — intermediate | Additive `SERVO` motion kind and optional `ethernet_arm` backend control-mode/impedance block; manifest `sha256:6919c437…`; tag `v0.7.0` → `63e21a0` |
| Contracts `jcheng-interfaces` v0.8.0 | **Released/tagged 2026-12-02** — superseded consumer pin | Additive safety/lease contract: `ControlLease.generation`, `SafetyState.safety_generation`/`stop_kind`, `LEASE_GENERATION_STALE`; manifest `sha256:bbaf1edc…`; tag `v0.8.0` → `a88d261` |
| Contracts `jcheng-interfaces` v0.9.0 | **Released/tagged 2026-12-07 — five consumer pins** | Skill consumer data contract v1 (`schemas/skill-consumer.v1.schema.json`); manifest `sha256:e2688e93…`; annotated tag `v0.9.0` → `0dc7f73`; system, studio, applications, teleop and skills pin `>=0.9,<0.10`; no IDL change |
| Mock system runtime `jcheng-system` | Complete (M3) | 15 scenarios pass, 2 skipped, 0 required failures |
| Read-only robot integration | Complete (M4) | 30 min, 1799/1799 `measured`, `writes=0` |
| Mock ROS transport (lease, safety, ExecuteMotion, stop latch) | Complete (M5.1) | 5 ROS tests; CI `m5-mock` |
| Supervised hardware single-joint / gripper | Complete, core (M5.2) | joint1 505 vs 512 pulses; gripper 183→645/647→183; stop hold 0.266 ms |
| Replay and plan-only verification | Stopped by platform freeze (M6); S13/S17 verified | S13 21/21; S17 plan-only and real MoveIt pass; S14 base and full G8 retired with ArmPi, not deferred |
| ArmPi Ultra runtime image | Complete (2026-11-25) | `armpi-ultra:flatten-20261125`, 7.1 GB, `linux/arm64`; 20 nodes / 60 topics preserved; `jcheng-system/deploy/armpi-ultra/` |
| Frozen experimental baseline | Frozen | `jcheng-manipulation` `v1.0.0` at `b3411e4`; full G8 acceptance |
| **Ecosystem release candidate** | **`0.4.0-rc.1`** (2026-12-17) — release-candidate; every entry partially verified; no stable release | `releases/ecosystem-0.4.0-rc.1.json`; 8 repository entries bound to merged commits; offline/integration/hardware summary for candidate scope; deployment `not_ready` (`jcheng-interfaces`: `not_applicable`) |
| Previous ecosystem candidate | `0.3.0-rc.1` (2026-12-03) — partially verified; no stable release | `releases/ecosystem-0.3.0-rc.1.json` and `.md`; 16 repository entries; deployment **NOT READY** |
| PiPER fixed-cell site evidence (2026-12-17) | E09 site admission + E10 stop special test + E11 formal batch (supervised single-session L5) | E09: hand-eye 1.1 mm / 0.23 deg, table plane RMS 2.05 mm, provisional identifiers/tolerances; E10: N=10, stop max 30.66 ms / p95 29.81 ms vs 100 ms, post-stop displacement <=0.03 deg; E11: 10/10 slot->tape, DexHand camera second view; no independent metrology or certified safety stop |
| Organization boundary checker | Report-only, commit-bound (2026-12-04) | Every finding carries `repo_commit`; `rule_catalog` + `coverage_gaps`; B11 skips `FROZEN`; 26/26 findings on the 2026-12-04 workspace; 23 tests |
| Organization reusable ROS build | Defaults to Jazzy (2026-12-05) | `.github/workflows/reusable-ros-build.yml`; profile toolchain line |
| PiPER X platform | P2 read-only plus P3 supervised evidence (through 2026-12-03) | Two CAN channels, `writes=0` read-only; offline trajectory/gateway/DDS stack; one single-trial pick/place passed and a later tray retry failed at the seat; 10/10 hover repeats (ε p95 0.690 mm; ε+η p95 0.72 mm); a clean 3.0 s `JOINT_STEP` and a mid-motion lease-loss hold passed; five supervised `SERVO` sessions (11/11 or 6/6 setpoints at 10 Hz) and one two-view fused run (100/100, 5 Hz, settled 0.84 mm / 0.16 deg); 2026-12-03 adds an opt-in gateway-hosted 20 Hz servo stream (offline, 19 tests) and a wrist j4 kinematic extension; stop-latency, seating, streaming and repeatability unmeasured |
| Mobile capability | Experimental, static only; not a P7 runtime | `jcheng-mobile` v0.2.0; Jazzy Nav2 1.3 migration and measured M10/footprint applied; Orin static `/scan`, ICP `/odom`, `/map` and planner-only path pass (2026-12-03); collision_monitor self-occluded; motion, navigation and drift unverified; P7 deferred |
| Perception capability | Experimental; `v0.2.0` tagged | `jcheng-perception` v0.2.0 (annotated tag `v0.2.0` → `5966847`); aligned depth, split edge, one dual-view run, offline ore-scene S0/S1, partial cell/top/wrist calibration, the 2026-12-01 depth target and seedless tray search, 2026-12-02 pose tracker, 10 Hz moving-target shadow run and offline tray benchmark (P1 ≤1 px median not met), and 2026-12-03 wrist j4 extension plus preview-service retirement (post-tag main); the translucent tray is not depth-measurable; repeatability, real-ore accuracy, multi-pose and motion unverified |
| Operations | Deployed on ArmPi; legacy | `jcheng-ops` v0.1.0; guards installed and verified; the pose gateway is a frozen no-restart unit (live disable still required); Engineering Ops M1/M1.1/M1.2 add a host-side read-only evidence plane (97 tests); the watchdog has never fired in a real wedge; ArmPi probes are legacy |
| Benchmark harness | Experimental, inconclusive; `v0.2.0` tagged | `jcheng-benchmark` v0.2.0 (tag `db281be`); offline read-only harness and synthetic self-test; the `m2-action-error-v2` first-step suite and the K27 cross-session suite are pre-registered but unrun; no suite result |
| Operator console | Experimental; `v0.11.0` tagged | `jcheng-studio` v0.11.0 (tag `89e32ef`) on tagged contract v0.8.0; post-tag main moves to v0.9.0. Device-first workspaces for ArmPi/PiPER X/AR5, PiPER capture and replay relay; the 2026-12-01 M4 supervised `JOINT_STEP` passed; 2026-12-02 adds fail-closed unknown device state, serialized switching and a read-only latched PiPER stop; 2026-12-03 removes the independent camera preview relay (post-tag main); no general hardware acceptance |
| Application orchestration | Experimental; `v0.2.0` tagged | `jcheng-applications` v0.2.0 (tag `b3f1bca`) on tagged contract v0.8.0; post-tag main moves to v0.9.0. Offline ArmPi × ore_sorting reference, eight-case mock task and acceptance gates; contract adoption changes no runtime behaviour; no hardware |
| Learning | Experimental; `v0.3.0` tagged | `jcheng-learning` v0.3.0 (tag `5c31ed3`) on v0.5.0; M1 dataset infrastructure, formal M2 run (inconclusive), M3 ROS-free core/`SkillIntent`/Jazzy node with one mock closed loop, K27 dual-arm import (A17/A18), refill envelope and event-stream adapter; 2026-12-03 adds optional K27 bottle annotation/dataset QA (post-tag main; AGPL detector opt-in); no consumer, cell deployment or hardware |
| Teleoperation | Experimental; `v0.4.0` tagged | `jcheng-teleop` v0.4.0 (tag `b696eac`) on tagged contract v0.8.0; post-tag main moves to v0.9.0. M0 design and M1 ROS-free core complete; system mock intake and test-only ArmPi/Gate-2 simulation bridge pass L3; fixes stop/release on abnormal exit and recorder faults and adds the D17 PICO input adapter; no hardware |
| Device library | Experimental; `v0.2.0` tagged | `jcheng-devices` v0.2.0 (tag `d5ec428`); offline registry (10 device profiles / 7 capabilities) with protocol-aware `device-profile.v2` (v1 still loads), validator and CI; 2026-12-03 JCR-NAMING-001 identity standard v0.2.0 on post-tag main (34 identity tests / 159 total); no adapter, runtime or hardware |
| Skill library | Experimental; v0.1.0 candidate, untagged; admitted to the taxonomy 2026-12-05, review pending | `jcheng-skills`: six atomic reference skills, eight repository-local schemas, capability matching, a deterministic mock provider, three mock bindings and 145 tests; offline, outside the runtime graph; no consumer, hardware or task success claim |
| Simulation | Experimental; `v0.2.0` tagged | `jcheng-simulation` v0.2.0 (tag `faf7e12`); offline multi-robot plant on domain 43; mock verified, Gazebo partial; post-tag main absorbs the PiPER X MuJoCo replay/RL/DSRL pipeline with provenance and baseline-scene caveats; reproducible analysis-scene replay flag (PR #13); no hardware |
| Research workspace | Experimental | `jcheng-research` v0.1.0; public; 20 draft reports and 13 experiment records, none independently reviewed; 2026-11-30/12-04 adds nanoAstra, K27 historical experience mining and the reproducible analysis-scene replay, on top of the read-only 5090/RLT/Thor records; no product/hardware claim |
| Scenario catalog | Experimental; `v0.1.1` tagged | `jcheng-scenarios` v0.1.1 (tag `370b5a5`); 3 admitted scenarios (`ore_sorting`, `reagent_transfer`, `merchandise_organizing`), eight local schemas, offline validation, and a 2026-12-01 cross-repository tray pick/place task record linked to `reagent_transfer` (not a scenario result); no consumer, evaluation or hardware |
| License | Pending for most repositories | Frozen baseline and `jcheng-mobile` carry MIT (mobile retained pending review); `jcheng-interfaces`, `jcheng-system`, `jcheng-perception`, `jcheng-ops`, `jcheng-learning`, `jcheng-teleop`, `jcheng-devices`, `jcheng-skills`, `jcheng-simulation`, `jcheng-scenarios`, `jcheng-research`, `jcheng-benchmark`, `jcheng-studio`, `jcheng-applications` and `.github` have no `LICENSE` |

## Milestones

| Milestone | Scope | State | Exit criterion | Evidence |
|---|---|---|---|---|
| M0 | Architecture review and approval | Complete (2026-11-23) | Design record approved | `jcheng-manipulation` `docs/ecosystem/` |
| M1 | Organization, three repositories, branch protection, templates, CI skeleton | Complete (2026-11-23) | 111/111 checks pass | `jcheng-ecosystem-bootstrap/docs/M1-ACCEPTANCE.md` |
| M2 | Contract audit; `jcheng-interfaces` v0.1.0; CI; signed tag | Complete (2026-11-23) | Audit signed; 15 contract tests pass; tag Verified | `docs/ecosystem/09-m2-execution.md` |
| M3 | `jcheng-system` mock stack, lease, safety, arbitration, gateway | Complete (2026-11-23) | Required S1–S17 failures = 0; no vendor publisher | `docs/ecosystem/10-m3-execution.md` |
| M4 | Read-only robot integration (no motion) | Complete (2026-11-23) | 30 min, `writes=0`, independent bus reads match | `docs/ecosystem/evidence/m4-readonly-20261123/` |
| M5.1 | Mock ROS services/actions, lease, safety, stop latch | Complete (2026-11-24) | 5 ROS tests; `m5-mock` green | `jcheng-system` `tests_ros/` |
| M5.2 | Supervised single-joint and gripper execution | Complete, core (2026-11-24) | `COMPLETED` + `bus_verified`; stop latches | `docs/ecosystem/evidence/m52-final-20261124/` |
| M6 | Baseline replay and G8 re-validation | Stopped (platform frozen) — S13 21/21 and S17 pass; S14/G8 retired | S13/S17 pass; S14 and the ecosystem G8 re-run are retired with ArmPi | `docs/ecosystem/evidence/m6-s13-20261124/`; `jcheng-system/deploy/armpi-ultra/docs/ACCEPTANCE-20261125.md` |
| M7 | First integrated capability module on the system API | Not started / superseded by P0–P7 — mobile dormant; scaffold repositories admitted | A capability passes L3 and supervised L5 through the system boundary | `jcheng-mobile`, `jcheng-perception`, `jcheng-studio`, `jcheng-applications`, `jcheng-learning`, `jcheng-teleop`, `jcheng-simulation`, `jcheng-devices`, `jcheng-scenarios`, `jcheng-skills` roadmaps |
| **B1** | **Baseline 1 offline integration and developer handover** | **COMPLETE (2026-11-28; record #40 merged)** | Real CLI cell, 8-case mock task, benchmark, regression, independent QA | `docs/baseline1/ratification/` |
| M8 | Ecosystem v1.0: lockfile, SBOM, signed acceptance report | Planned | All repositories at declared versions; ecosystem acceptance passes | — |

## Next — Human-Led Robotics R&D

Baseline 1 closes the centralized ecosystem-building phase. The next work is
human-led, with the approved platform pivot as the platform track:

1. **First R&D task:** Ore Target Localization & Grasp Target Generation.
   Start at `jcheng-perception/.../jcheng_perception_scene/types.py`; spec in
   `dev/TASK_ore_target_localization_20261128.md`.
2. **Keep the Baseline 1 record and current versions aligned.** Baseline 1 is
   complete at its recorded 2026-11-28 snapshot; post-baseline versions
   (interfaces v0.9.0; the 2026-12-17 `0.4.0-rc.1` candidate manifest;
   2026-12-03 release candidates for system, perception, studio, teleop,
   learning, applications, benchmark, devices, simulation and scenarios; system
   PiPER, SERVO and 20 Hz servo-stream evidence; devices JCR identity; learning
   M2/M3 and K27 annotation; mobile v0.2.0 Jazzy migration and measured static
   geometry; `jcheng-skills` v0.1.0 candidate) are tracked as progress, not
   retroactively folded into the baseline.
3. **Deployment is separate and NOT READY.** The ArmPi M6 items are retired;
   the fixed-cell deployment (base bridge, lease sharing, watchdog and bench
   evidence) remains blocked and requires explicit authorization.
4. **Do not start Baseline 2** or add another architecture programme; the
   approved platform pivot is the current platform plan.
5. Non-blocking debt stays in `docs/boundary-consolidation/32-technical-debt-register.md`.

### Platform plan (P0–P7)

| Phase | Scope | State |
|---|---|---|
| P0 | ArmPi freeze and motion-authority revocation | In progress — the ops pose-gateway no-restart guard is in place; live disable pending |
| P1 | Skill consumer contract v1 and consumer migration | In progress — five main branches pin v0.9.0; Mobile remains on v0.8.0. |
| P2 | PiPER X read-only | In progress — two CAN channels, `writes=0`; leader read-only |
| P3 | PiPER X production: teach → replay → supervised execution | In progress — prior single-run/repeatability evidence (one pick/place pass, failed tray retry, 10/10 hovers, `JOINT_STEP`, lease-loss hold, five `SERVO` sessions, one fused run); 2026-12-17 site admission E09 and supervised single-session E10 stop test (max 30.66 ms / p95 29.81 ms vs 100 ms) and E11 batch (10/10 slot->tape) recorded with provisional tolerances; independent metrology, multi-session repeatability and deployment acceptance remain open |
| P4 | AR5 identity gate | In progress (parallel with P1–P3); read-only xCore joint-state probe on both AR5 controllers and a dual-arm profile; identity facts and realtime slice remain |
| P5 | AR5 read-only and dual-arm | Gated |
| P6 | Fixed-cell close | Planned |
| P7 | Mobile manipulation | Deferred |

No dates are promised. The full exit criteria are in
[`docs/platform-transition.md`](docs/platform-transition.md).

## Out of scope

- Functional-safety certification. The platform has no e-stop, brake,
  independent encoder or self-collision model; it does not claim SIL/PL.
- Migration or rewriting of the frozen `jcheng-manipulation v1.0.0` tags,
  evidence or experiment history.
- Runtime dependency from `jcheng-system` on L3 capabilities or L4
  applications.
- Automatic real-robot motion from CI or unattended scripts.

## Dependencies

- `jcheng-interfaces` v0.2.0 is the signed ArmPi deployment pin; contract hash
  `sha256:afca22a42f7163e0351d185d5a8577b0b51f2f3da4b92278f161a4a7d2c35b1c`.
- `jcheng-interfaces` v0.9.0 (`sha256:e2688e93…`, tag `v0.9.0` → `0dc7f73`) is
  the current consumer pin: system, studio, applications, teleop and skills
  declare `>=0.9,<0.10`. v0.8.0 (`sha256:bbaf1edc…`, tag `v0.8.0` → `a88d261`)
  added the lease/safety generation and stop kinds, and v0.7.0
  (`sha256:6919c437…`, tag `v0.7.0` → `63e21a0`) added
  `SERVO` and the `ethernet_arm` backend. `jcheng-learning` remains on v0.5.0
  (`sha256:d2185f40…`), and mobile, devices, scenarios and simulation remain on
  v0.3.0 (`sha256:8bc92d18…`). Perception keeps its runtime waiver.
- `jcheng-system` `>=0.1,<0.4` for capability repositories; system API range
  declared per `capability.yaml`.
- Every real-robot session requires separate, explicit operator authorization.
