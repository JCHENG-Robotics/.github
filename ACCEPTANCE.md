# Ecosystem acceptance report

> Status: **Baseline 1: COMPLETE (offline integration baseline; record #40
> merged)** (2026-11-28). This is **not** a signed v1.0 ecosystem acceptance
> and not a deployment authorization. The current snapshot is **2026-12-01**;
> post-Baseline-1 contract and PiPER progress is recorded below but is not
> retroactively folded into the Baseline 1 result.
> Operator: JerichoCheng. Independent QA: PASS WITH FINDINGS, P2 fixed. Reviewer
> for the final record: pending.
> Scope: the whole ecosystem (governance, contracts, system runtime, frozen
> baseline, capability, L4, benchmark, research and operations repositories).
> No motion commands were sent by this documentation change.
> Since 2026-11-30 the contract moved to **v0.5.0** (`SkillIntent`, tag
> `ffc2272`) and **v0.6.0** (`ethernet_arm`, tag `29fc545`, 2026-12-01).
> System, studio, applications and teleop pin v0.6.0; learning remains on
> v0.5.0; mobile, devices, scenarios and simulation remain on v0.3.0;
> perception is waived. The v0.2.0 signed pin remains the ArmPi deployment
> contract.
>
> **Platform pivot (2026-11-28).** ArmPi Ultra is Frozen; PiPER X is in P2
> read-only with supervised P3 evidence through 2026-12-01 (one single-trial
> pick/place pass, a failed tray retry, 10/10 hover repeats, a clean
> `JOINT_STEP` and a lease-loss hold); AR5 has a read-only xCore probe and a
> dual-arm profile but remains behind its identity gate; mobile is P7,
> deferred. M6 S14 and the ecosystem G8 re-run are retired with the platform.
> This does not change the Baseline 1 result: offline integration COMPLETE,
> deployment NOT READY.

## 1. How to read this report

Acceptance is layered L0–L5 as defined in
[`docs/documentation-standard.md`](docs/documentation-standard.md#7-acceptancemd).
Each repository keeps its own detailed report; this file aggregates the result
and links to it. Synthetic, mock and replay results are never counted as
hardware validation. A milestone is `pass` only when its declared exit
criterion is met and the evidence exists.

Evidence paths that begin with `docs/ecosystem/` are in the
`jcheng-manipulation` design record (branch `design/ecosystem-v1`); the M1
verification JSON is in the local staging archive
`jcheng-ecosystem-bootstrap/`. They are not in this repository.

## 2. Gate results

| Gate | Repository | Level | Result | Evidence |
|---|---|---|---|---|
| **Baseline 1 offline integration** | devices, scenarios, applications, interfaces, .github | L0–L3 | **COMPLETE (record #40 merged)** — real CLI cell `matched_with_unverified`; 8/8 mock cases; benchmark INCONCLUSIVE / test PASS/FAIL; 15-repo regression; QA PASS WITH FINDINGS | `docs/baseline1/ratification/` |
| **Offline artifact contract 1.0.0** | interfaces, scenarios, devices, applications | L0–L1 | **Accepted** (offline only); vocabulary `contracted`; golden vectors | interfaces #21 `426f371`; scenarios #5 `1c21885` |
| **Three-arm registration** | devices | L0 | 10 profiles / 7 capabilities: ArmPi 5, PiPER X 6 + AGX gripper, AR5 family + AR5L/AR5R 7; official PiPER/AR5 data is `partial` | devices #7 `a006f5f`; #8 `c4be897`; #9; 123 tests at the Baseline 1 snapshot |
| M1 organization and repository initialization | `.github`, interfaces, system | L0 | pass (111/111 API checks) | `jcheng-ecosystem-bootstrap/M1-VERIFICATION.json` |
| M2 contract definition and audit | `jcheng-interfaces` | L0–L1 | pass (15 tests; Humble CI, local Jazzy build) | `docs/ecosystem/09-m2-execution.md`; tag `v0.1.0` (historical) |
| Contract v0.2.0 rollout | `jcheng-interfaces` + consumers | L1 | pass — signed tag verified; signed ArmPi deployment pin | `docs/ecosystem/15-v020-alignment.md` |
| Contract v0.3.0 rollout | `jcheng-interfaces` + consumers | L1 | pass, earlier consumer pin — `>=0.3,<0.4` and `8bc92d18…` remain on mobile, devices, scenarios and simulation; the system/studio/applications/teleop moved to v0.6.0 and learning to v0.5.0; perception remains waived | `jcheng-system/configs/contract.yaml`; per-repo `capability.yaml` |
| Contract v0.4.0 release | `jcheng-interfaces` | L0–L1 | superseded before tagging — `intent_source` class was folded into v0.5.0; no tag exists | interfaces #17 |
| Contract v0.5.0 release | `jcheng-interfaces` | L0–L1 | pass — released 2026-11-30; `SkillIntent` message; tag `v0.5.0` → `ffc2272`; manifest `d2185f40…`; learning pins it | interfaces #26; `jcheng-learning/capability.yaml` |
| Contract v0.6.0 release | `jcheng-interfaces` | L0–L1 | pass — tagged 2026-12-01; additive `robot-profile.v2` `ethernet_arm`; tag `v0.6.0` → `29fc545`; manifest `60e9afd2…`; system, studio, applications and teleop pin `>=0.6,<0.7` | interfaces #28; per-repo `capability.yaml` |
| PiPER X read-only (P2) | `jcheng-system`, `jcheng-devices` | L3/L5 | partial pass — two CAN channels, leader read-only; the read-only decoder has no send path and the follower is not commanded in P2; 30 min `writes=0` target evidence recorded | `docs/platform-transition.md`; `jcheng-system/deploy/piper-cell/` |
| PiPER X supervised evidence (P3) | `jcheng-system`, `jcheng-studio` | L5 | **partial pass (2026-12-01)** — one single-trial pick/place passed (grasp/transport/seat/release) and a tray retry failed at the seat; 10/10 hover repeats; a clean 3.0 s `JOINT_STEP`; a mid-motion lease-loss hold; a depth-target dry run; no stop-latency or repeatable pick/place | `jcheng-system/deploy/piper-cell/evidence/20261201_*`; `jcheng-studio/evidence/20261201_piper_m4/` |
| ROKAE xCore AR5 read-only | `jcheng-system` | L5 | partial pass, read-only — NRT joint state read on both controllers; no power or motion; AR5 dual-arm profile is a description only | `ros2_ws/src/jcheng_rt_executor/docs/ROKAE-BACKEND.md`; `configs/robots/ar5/` |
| R3 streaming executor | `jcheng-system` | L1–L2 | offline/mock pass — ROS-free core, quintic/limits, streaming session and arbiter slot; production runtime unchanged | `ros2_ws/src/jcheng_rt_executor/`; `tests_ros/test_streaming_loopback.py` |
| Organization merge queue | all protected repositories | L0 | pass — 11 repositories merged `merge_group`; ruleset active; break-glass recorded | `break-glass/2026-11-27-merge-queue-bootstrap.md` (workspace root) |
| Lockfile module topology | `jcheng-system` | L0–L1 | pass — `release 2026.11.1` pins teleop 0.3.0, applications 0.1.0 and studio 0.7.0; `verify_lock --module-root` checks the pinned commits | `jcheng-system/locks/ecosystem.lock.yaml`; PR #37 |
| Public system API version | `jcheng-system` | L0 | pass — `configs/api.yaml` defines `api_version 0.1.0`; module `system_api` ranges are checked against it | `jcheng-system/configs/api.yaml`; PR #39 |
| Teleop probe and publisher pins | `jcheng-system`, `jcheng-teleop` | L0–L1 | pass — both probes read the lockfile; the test-only publisher default matches `capability.yaml` | PRs #38, #8 |
| Organization CI reuse | `.github`, `jcheng-interfaces` | L0 | pass — `jcheng-interfaces` runs `reusable-contract-check.yml@v1` on `main`; contract-check, security and release are implemented | `.github/workflows/reusable-{contract-check,security,release}.yml` |
| M3 mock stack and S1–S17 | `jcheng-system` | L2–L3 | pass (15 passed, 2 skipped, 0 required failures; 16 pytest) | `docs/ecosystem/10-m3-execution.md` |
| M4 read-only hardware integration | `jcheng-system` | L5 | pass (1799/1799 `measured`, `writes=0`, 30 min) | `docs/ecosystem/evidence/m4-readonly-20261123/` |
| M5.1 mock ROS transport | `jcheng-system` | L2–L3 | pass (5 ROS tests; CI `m5-mock`) | `jcheng-system/tests_ros/` |
| M5.2 supervised hardware motion | `jcheng-system` | L5 | inconclusive (core motions pass; S7/S9 not run) | `docs/ecosystem/evidence/m52-final-20261124/` |
| M6 S13 replay | `jcheng-system` | L4 | pass (21/21 decisions match; validate mean 0.0166 ms) | `docs/ecosystem/evidence/m6-s13-20261124/` |
| M6 S17 plan-only | `jcheng-system` | L1 | pass (construction and rejection tests) | `jcheng-system/tests/test_moveit_plan_only.py` |
| M6 S17 real MoveIt | `jcheng-system` | L5 | pass — MoveIt 2.5.10, `SUCCESS`, 8-point plan, 0 controller servers, no command topics | `jcheng-manipulation/docs/ecosystem/evidence/m6-s17-20261125/` |
| ArmPi Ultra image rebuild | `jcheng-system` | L5 | pass — 7.1 GB image, 20 nodes / 60 topics preserved, reboot persistent | `jcheng-system/deploy/armpi-ultra/docs/ACCEPTANCE-20261125.md` |
| M6 S14 base / full G8 | `jcheng-system` | L5 | retired with the ArmPi platform | — |
| Teleop intake + simulation bridge | `jcheng-system`, `jcheng-teleop` | L2–L3 | pass (mock/simulation only) — intake 7+3 tests, ArmPi/Gate-2 domain-43 bridge; no hardware | `jcheng-system/e2e/reports/20261126_teleop_sim/`; `jcheng-teleop/ACCEPTANCE.md` |
| Frozen baseline v1.0.0 | `jcheng-manipulation` | L5 | pass (G8, build, ops; see its ACCEPTANCE.md) | `evidence/g8_acceptance_20261123/` |
| Mobile capability v0.1.0 | `jcheng-mobile` | L0–L5 | partial pass — offline + static `/scan`, `/odom`, `/map`; motion, mount pose and navigation unverified | `jcheng-mobile/ACCEPTANCE.md` |
| Perception capability v0.1.0 | `jcheng-perception` | L1–L5 | partial — synthetic + data path + aligned depth + split edge + one dual-view run + offline ore-scene S0/S1 + the 2026-12-01 Gemini 335L depth target (board/box checks, 2 Hz node) + seedless tray search; the translucent tray is not depth-measurable; repeatability, real-ore accuracy, multi-pose and motion unverified | `jcheng-perception/ACCEPTANCE.md` |
| Operations v0.1.0 | `jcheng-ops` | L5 | partial (installed and verified; watchdog never fired; the 2026-12-01 frozen pose-gateway guard is offline/static-tested, live disable pending) | `jcheng-ops/ACCEPTANCE.md` |
| Operator console v0.10.0 | `jcheng-studio` | L0–L5 | partial pass — device-first workspaces, PiPER capture/replay relay, one supervised replay partially verified, and the 2026-12-01 M4 supervised hardware-acceptance `JOINT_STEP` passed; no general hardware acceptance | `jcheng-studio/ACCEPTANCE.md` |
| Application orchestration v0.1.0 | `jcheng-applications` | L0–L3 | pass — 218 passed + 5 skipped, v0.6.0 contract, offline ArmPi × ore_sorting reference and eight-case mock task; no hardware | `jcheng-applications/ACCEPTANCE.md` |
| Learning capability v0.2.0 | `jcheng-learning` | L0–L1 | pass — M1 offline dataset infrastructure, M2 formal run (inconclusive), M3 ROS-free core/`SkillIntent` node and one mock closed loop; no consumer, cell deployment or hardware | `jcheng-learning/ACCEPTANCE.md` |
| Teleoperation v0.3.0 | `jcheng-teleop` | L0–L3 | pass — M0 design/M1 ROS-free core + system mock intake/simulation bridge; v0.6.0 pin; no hardware | `jcheng-teleop/ACCEPTANCE.md` |
| Device library v0.1.0 | `jcheng-devices` | L0 | pass — 10 device profiles / 7 capability profiles, validator and CI; official PiPER/AR5 data `partial`; offline only | `jcheng-devices/ACCEPTANCE.md` |
| Scenario catalog v0.1.0 | `jcheng-scenarios` | L0 | pass — 3 admitted scenarios, 8 schemas, offline validation; a 2026-12-01 cross-repository tray pick/place record links `reagent_transfer` but is not a scenario result; no consumer or evaluation | `jcheng-scenarios/ACCEPTANCE.md` |
| Simulation plant v0.1.0 | `jcheng-simulation` | L0–L5 | pass (offline only) — mock verified, Gazebo partial; no hardware | `jcheng-simulation/ACCEPTANCE.md` |
| Benchmark harness v0.1.0 | `jcheng-benchmark` | L0–L2 | inconclusive — synthetic self-test only; the `m2-action-error-v2` suite is pre-registered but unrun | `jcheng-benchmark/ACCEPTANCE.md` |
| Research workspace v0.1.0 | `jcheng-research` | L0 | pass — structure/gate only; 14 draft reports and 9 experiment records, unreviewed; no product or hardware claim | `jcheng-research/ACCEPTANCE.md` |

## 3. Verified claims

| Claim | Level | Evidence |
|---|---|---|
| The organization and repository rules exist and are enforced | L0 | 111/111 M1 API checks; branch protection |
| Contract v0.2.0 builds, parses and remains the signed ArmPi deployment pin | L0–L1 | `jcheng-interfaces` tag `v0.2.0`; hash `afca22…`; signed tag verified |
| Contract v0.3.0 is released and four older repositories remain on it | L0–L1 | mobile, devices, scenarios and simulation declare `>=0.3,<0.4` and the `8bc92d18…` hash |
| Contract v0.4.0 was superseded before tagging and folded into v0.5.0 | L0–L1 | `jcheng-interfaces` changelog; no `v0.4.0` tag |
| Contract v0.5.0 is tagged and learning pins it | L0–L1 | tag `v0.5.0` → `ffc2272`; `SkillIntent`; manifest `d2185f40…`; learning `>=0.5,<0.6` |
| Contract v0.6.0 is tagged and four consumers pin it | L0–L1 | tag `v0.6.0` → `29fc545`; `ethernet_arm`; manifest `60e9afd2…`; system, studio, applications and teleop `>=0.6,<0.7` |
| The lockfile pins three module commits and verifies them | L0–L1 | `release 2026.11.1`; `verify_lock --module-root` reads `VERSION` and `capability.yaml` at each pinned commit; 94 tests |
| The public system API version is defined and checked | L0 | `configs/api.yaml` `api_version 0.1.0`; module `system_api` ranges validated by `verify_lock` |
| Three organization reusable workflows are implemented | L0 | contract-check, security and release; checkout + shell only; local shell checks pass |
| A repository runs the organization contract-check | L0–L1 | `jcheng-interfaces` runs `reusable-contract-check.yml@v1` on `main` |
| The mock system has no bypass publisher and rejects invalid motion | L3 | S1–S17: 15 scenarios pass, 2 skipped, 0 required failures |
| Read-only integration does not write to the robot | L5 | 30-minute run, `writes=0`, independent bus reads |
| Supervised single-joint and gripper motion completes with bus verification | L5 | 505 vs 512 pulses; gripper 183→645 / 647→183 |
| A stop request latches and rejects new commands | L5 | `ABORTED`/`STOP_LATCHED`; hold 0.266 ms |
| G8 decision replay matches the baseline | L4 | 21/21 decisions |
| Real MoveIt accepts the plan-only contract without execution | L5 | `SUCCESS`, 8-point plan, 0 controller servers, no command topics |
| The rebuilt 7.1 GB image preserves the robot workload and survives reboot | L5 | deploy acceptance 2026-11-25 |
| The frozen baseline meets its recorded G8 and trial results | L5 | `jcheng-manipulation` `ACCEPTANCE.md` |
| The mobile capability starts no hardware path and passes a static `/scan`/`/odom`/`/map` bring-up | L0–L5 | `jcheng-mobile/ACCEPTANCE.md` |
| The perception edge produces timestamp-matched fused targets and a single dual-view run | L3–L5 | `jcheng-perception/ACCEPTANCE.md` |
| The operations guards are installed and observe the robot | L5 | 2026-11-24 verification; `status.json` green |
| PiPER X read-only leaves both CAN channels write-free | L3/L5 | P2 two-channel read-only; `tx_packets` unchanged; follower never commanded |
| One supervised PiPER pick/place trial completed end to end | L5, single trial | grasp, transport, seat and release; all motions `COMPLETED` with bus verification; `jcheng-system/deploy/piper-cell/evidence/20261201_pick_place/` |
| The later tray retry failed at the seat | L5, single trial | pick and lift passed, the tray did not seat or align; `.../20261201_tray_retry_pick_place/` |
| Ten supervised transport hovers completed | L5, repeatability | 10/10 `COMPLETED`; bus-FK ε p95 0.690 mm; ε + camera η-repeat p95 0.72 mm |
| A clean 3.0 s Studio `JOINT_STEP` completed with bus verification | L5, single run | `jcheng-studio/evidence/20261201_piper_m2b_step/`; M4 acceptance `.../20261201_piper_m4/` |
| A mid-motion lease release holds at the measured pose | L5, single run | `jcheng-system/e2e/reports/20261201_piper_lease_loss_hold/` |
| A depth target planned the seven-segment MVE without motion | L3, plan only | `.../20261201_depth_target_dry_run/` |
| The Studio replay relay and first supervised replay are mock-verified and partially hardware-verified | L2–L5, partial | `jcheng-studio/backend/tests/test_piper_replay.py`; system replay evidence; physical stop unverified |
| The learning, teleop, simulation, studio, applications, devices, scenarios, benchmark and research repositories pass their declared offline/L0 gates | L0–L2 | their `ACCEPTANCE.md` reports |

## 4. Not verified

| Item | Reason | Risk |
|---|---|---|
| M5.2 S7 stale-state injection | Not run on hardware | Stale state may not be rejected as designed |
| M5.2 S9 runtime unauthorized publisher | Not run on hardware | Publisher guard is not proven at runtime |
| M6 S14 hardware base | Retired with the ArmPi platform | No base intent claim; mobile is P7 deferred |
| M6 full G8 re-run and landing evidence | Retired with the ArmPi platform | The frozen baseline's own G8 remains a separate result |
| PiPER X P3 acceptance | One single-trial pick/place passed and a later tray retry failed at the seat; stop latency, seating verification and repeatability are unmeasured | P3 is not complete; deployment remains blocked |
| PiPER stop path | Hold-at-measured fix is offline for the deployed copy (the 2026-12-01 lease-loss hold passed, but the deployed gateway needs the current fix) | A stop may not hold as intended on hardware |
| AR5 backend, URDF calibration and dual-arm | Profiles are `partial`; the xCore probe is read-only and `start`/`push`/`hold` are disabled; no realtime slice, calibration or motion | AR5 remains behind the six-fact gate |
| Contract v0.6.0 consumer breadth | System, studio, applications and teleop re-pinned; learning remains on v0.5.0 and mobile/devices/scenarios/simulation on v0.3.0 | Older consumers may fail only at deployment |
| PiPER depth target | The dry run planned only; the translucent tray depth payload is rejected and the colour path is used | Depth cannot localise the translucent tray |
| R3 streaming executor | Offline/mock only; the production runtime and `MotionArbiter` path are unchanged | Multi-joint streaming and RT behaviour are unproven |
| Mobile motion, mount pose and navigation | Mount/footprint provisional; static only | No motion or navigation claim |
| Perception multi-pose accuracy and motion TF | Single static pose; no moving-target accuracy | Poses are not cleared for motion |
| Perception dual-view repeatability | Wrist depth DDS reader wedged at 7.5 s in run 10 | Full dual-view window not repeatable |
| Operations watchdog real trigger | No wedge reproduced; no synthetic kernel stall | Trigger path correct by design only |
| Operations reboot with drop-ins | Vendor boot sequence moves the arm; needs an operator | OOM settings take effect after restart only |
| New L3/L4/BENCH/research/SCEN hardware or motion claims | These repositories are offline/mock/scaffold/declaration only | No hardware or motion claim is made for them |
| Device and scenario evaluations | Devices are registry-only; scenarios are declarations with no consumer, device match or evaluation | No compatibility or task-accuracy claim |
| Research conclusions | 14 drafts and 9 experiment records; none independently reviewed | No product or hardware claim |
| Ecosystem v1.0 acceptance | Not run | No v1.0 release claim |
| Organization reusable CI breadth | Only `jcheng-interfaces` uses contract-check; security and release are implemented but unused | Adoption is one repository deep; gate logic is still duplicated elsewhere |
| Perception contract adoption | No runtime imports of `jcheng_interfaces`; explicit waiver recorded | Perception is outside the current v0.6.0 contract by declaration, not by adoption |
| License review | Pending; `jcheng-mobile` carries MIT from initialization (retained pending review), the other new repositories have no `LICENSE` | No uniform reuse position; the review must confirm or replace the mobile file |

## 4a. Baseline 1 status and non-claims

| Status | Result |
|---|---|
| DEVELOPMENT READY | **YES** |
| OFFLINE INTEGRATION READY | **YES** |
| BASELINE 1 COMPLETE | **YES** — record #40 merged; offline scope only |
| DEPLOYMENT READY | **NO** |

The ArmPi reach, payload, gripper aperture and camera resolution remain
unverified. AR5 L/R variant kinematics/SDK/calibration are absent. The mock
task is not a real grasp. No release or tag exists.

## 4b. Platform pivot and contracts (2026-12-01)

| Item | Result | Evidence |
|---|---|---|
| Platform pivot | ArmPi Ultra **Frozen**; PiPER X **P2 read-only + supervised P3 evidence**; AR5 **read-only xCore probe / identity gate**; mobile **P7 deferred** | [`docs/platform-transition.md`](docs/platform-transition.md) |
| M6 S14 / ecosystem G8 | **Retired with the platform**, not deferred | ArmPi freeze record |
| Contract v0.3.0 | Released 2026-11-28 (`sha256:8bc92d18…`): robot-profile v2, `chain_id`, gripper units; mobile, devices, scenarios and simulation remain on it | interfaces #22/#23 |
| Contract v0.4.0 | Superseded before tagging; `intent_source` folded into v0.5.0; no tag | interfaces changelog |
| Contract v0.5.0 | Released 2026-11-30 (`sha256:d2185f40…`): `SkillIntent`; tag `v0.5.0` → `ffc2272`; learning pins it | interfaces #26 |
| Contract v0.6.0 | Tagged 2026-12-01 (`sha256:60e9afd2…`): `robot-profile.v2` `ethernet_arm`; tag `v0.6.0` → `29fc545`; system, studio, applications and teleop pin it | interfaces #28 |
| PiPER X P3 | One single-trial pick/place passed and a tray retry failed at the seat; 10/10 hover repeats; a clean 3.0 s `JOINT_STEP`; a lease-loss hold; a depth-target dry run; no stop-latency or repeatable pick/place | system 20261201 evidence; studio M2b/M4 evidence |
| AR5 | AR5/AR5L/AR5R profiles with official URDF limits, `data_status: partial`; read-only xCore joint-state probe on both controllers; no realtime slice, calibration or motion | `jcheng-devices/registry/`; `jcheng-system/configs/robots/ar5/`; `ros2_ws/src/jcheng_rt_executor/docs/ROKAE-BACKEND.md` |
| Device registry | **10 profiles / 7 capabilities** | `jcheng-devices/registry/` |
| Scenario catalog | **3 admitted scenarios / 8 schemas**, offline only; a 2026-12-01 tray task record links `reagent_transfer` | `jcheng-scenarios/registry.yaml`; `evidence/integration_20261201_reagent_pick_place/` |
| Deployment | **NO** — no real motion or hardware output authorized | Baseline 1 §4a; this section |

The pivot changes the platform plan, not the Baseline 1 acceptance. The
Baseline 1 record remains an offline integration result; it is not a hardware
acceptance and not a deployment authorization.

## 5. Limitations

- One ArmPi Ultra, one site, a small number of supervised sessions; results are
  not a population-level reliability claim.
- No hardware e-stop, brake, independent encoder, torque sensing or
  self-collision model. A software stop is a hold/zero command.
- The base is open-loop with no odometry; any base motion invalidates the table
  calibration.
- Vendor restarts can move the arm; unattended operation must keep the
  workspace clear.
- The mobile mount/footprint values are provisional; motion is not accepted.
- Perception now uses aligned external depth (ADR 0004), but only one dual-view
  run exists and the wrist depth reader can still wedge.
- Learning, simulation, studio, applications, benchmark and research are
  offline/mock/scaffold repositories; none has a hardware or motion acceptance.
- The ecosystem is not safety-certified and claims no SIL/PL compliance.
- License status is not uniform: `jcheng-mobile` carries an MIT `LICENSE`,
  retained pending review, while the other new repositories have no `LICENSE`
  and grant no reuse until the review closes.
- The lockfile pins three modules (teleop, applications, studio) for the ArmPi
  combination; `jcheng-mobile` and `jcheng-perception` are intentionally outside
  it.
- `jcheng-interfaces` runs `reusable-contract-check.yml@v1`; security and release
  are implemented but not adopted, so most repositories still keep their own
  gate.
- Contract v0.6.0 is tagged and four consumers pin it; learning remains on
  v0.5.0 and mobile/devices/scenarios/simulation on v0.3.0, while v0.2.0 stays
  the ArmPi deployment pin.
- PiPER X P3 evidence is single-trial or repeatability evidence: one pick/place
  pass, one failed tray retry, 10/10 hovers, one clean `JOINT_STEP` and one
  lease-loss hold. There is no stop-latency, seating-verification or repeatable
  pick/place result, and the deployed gateway needs the current fix.
- The 2026-12-01 depth target is static-scene evidence; the translucent reagent
  tray is not measurable in the depth band and the colour path is used.
- AR5 has registry profiles, a read-only xCore probe and a dual-arm profile; no
  realtime slice, calibration or motion claim.
- `jcheng-perception` does not consume the interface contract at runtime; this
  is recorded as an explicit waiver in its `ROADMAP.md` and `ACCEPTANCE.md`.

## 6. Sign-off

| Role | Name | Date |
|---|---|---|
| Operator | JerichoCheng | 2026-11-27 |
| Documentation sync | ZCode agent | 2026-12-01 |
| Reviewer | pending | — |

A signed acceptance requires a second reviewer and, for any L5 claim, the
operator's per-session authorization. This status report does not substitute
for either. The documentation sync re-ran the governance gate and updated
status text only; it accepts no new hardware claim.

## 7. Machine-readable report

[`acceptance/ecosystem-2026-12-01.json`](acceptance/ecosystem-2026-12-01.json)
follows `acceptance-report.v1` and validates against
[`acceptance-report.v1.schema.json`](https://github.com/JCHENG-Robotics/jcheng-interfaces/blob/main/schemas/acceptance-report.v1.schema.json).
Its `reviewer` is `pending` and its `result` is `inconclusive`; it is a status
record, not a signed acceptance. It records the v0.5.0/v0.6.0 releases and
pins, the PiPER 2026-12-01 supervised evidence, the AR5 read-only probe, the
depth-target work and the offline-only devices, scenarios and research status.
Earlier snapshots are kept as history.
