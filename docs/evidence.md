# Evidence and status

> Status: **v1.4** as of 2026-12-17. English canonical.
> This document defines how claims in the organization profile are read. It does
> not replace a repository-level `ACCEPTANCE.md`, a signed tag or an evidence
> bundle. Where this summary and an evidence bundle disagree, the bundle wins.

## 1. Why this exists

The ecosystem spans contracts, a privileged runtime, capability modules,
simulation, benchmarks and a frozen baseline. A reader must be able to tell
**what was measured, on which platform, at which evidence level, and what it does
not imply**. Three rules apply everywhere:

1. Synthetic, mock and replay results are never counted as hardware validation.
2. A partial hardware run is not an acceptance.
3. Results from one platform do not transfer to another platform.

## 2. Status vocabulary

The organization uses ten labels. A label is a claim with a threshold, not a
synonym for "done".

| Label | Meaning | Minimum evidence | Never implies |
|---|---|---|---|
| **Frozen** | Immutable baseline or frozen platform | Tag + commit + evidence index; no new feature PRs | Deployment readiness, active support |
| **Hardware verified** | A named scope passed on a named physical platform | L5 logs, bus/CAN read-back, supervised authorization | Whole-repository acceptance, platform-wide validation, safety certification |
| **Offline verified** | Contracts, mock, offline or replay path passed | L0–L4 tests, reports, hashes; no hardware claim | Hardware availability, deployability |
| **Experimental** | Admitted repository, only its declared gates pass | `capability.yaml` + repository acceptance | Stability, production use |
| **Planned** | Declared, not implemented | Roadmap/ADR/proposal | Scheduled, committed delivery |
| **Dormant** | Code retained, no current work | Roadmap says so | Deleted, abandoned |
| **Conditional** | Technical checks pass, approvals/merges remain | Acceptance report + open items | Complete, releasable |
| **Not ready** | Deployment blockers exist | Blocker list | "Almost there" |
| **Inconclusive** | Evidence is insufficient to pass or fail | No dataset/suite | Pass, fail |
| **Legacy** | Retained as a reference, no new installs | Freeze/retirement record | Supported |

**Delivery status** (`Complete` / `In progress` / `Planned` / `Not started`) and
**verification status** (`Verified` / `Partially verified` / `Unverified` /
`Inconclusive`) are separate fields. Do not collapse them.

## 3. Evidence classes

| Class | What it proves | What it does not prove |
|---|---|---|
| **L0** | Structure, contracts, schemas, repository gates | Any runtime behaviour |
| **L1** | Unit-level logic and contract tests | Integration |
| **L2** | Mock integration (process, service or gateway) | Real transport or hardware |
| **L3** | Mock end-to-end or simulation | Real hardware |
| **L4** | Replay of recorded decisions/data | Live execution |
| **L5** | Supervised hardware execution with measurement | Safety certification, population reliability |

A claim must name its class. "Verified" without a class is incomplete.

## 4. Frozen baseline — ArmPi Ultra v1.0.0

`jcheng-manipulation v1.0.0` at commit `b3411e4` is the frozen experimental
baseline. It is MIT-licensed and read-only. Its results are **baseline results**,
not results of the new ecosystem. The platform was frozen on 2026-11-28; these
results stay valid for ArmPi and do not transfer to PiPER X or AR5.

### 4.1 Hand–eye calibration

| Item | Result |
|---|---|
| 14-pose board-pose scatter | **2.94 mm / 0.39°** |
| Held-out poses | **3.29 mm / 0.43°** |
| Leave-one-out standard deviation | 3.41 mm / 0.44° |
| Table-down re-calibration, 15 poses | 2.7 mm / 0.42° scatter; held-out 2.2 mm / 0.29° |
| Validation | Independent checkerboard; not vendor defaults |

### 4.2 Paired hardware trials

| Trial | Baseline | Intervention | Test |
|---|---|---|---|
| Fixed-site, 24 pairs | 12/24 | **24/24** | McNemar p = 0.00049 |
| Random placement, 24 pairs | 9/24 | **24/24** | McNemar p = 6.1 × 10⁻⁵ |

The fixed-site trial used a pre-registered constant low-configuration
correction. The random-placement follow-up used free by-eye spots, wrist/front
camera locate and a base approach. These are paired trials on one platform, not a
population-level reliability claim.

### 4.3 Error budget

| Item | Result | Reading |
|---|---|---|
| Translation RSS | **13.325 mm** (worst 24.014 mm) | The pre-registered **6 mm bound is not met** |
| Rotation RSS | 1.858° (worst 3.322°) | Against a provisional 2° bound |
| Fixture-inclusive translation | 19.926 mm | A different aggregation |
| Empirical placement mean | **3.080 mm** | A different statistic; inside 6 mm but **not** a pass of the RSS bound |
| Dominant terms | Placement 74.7%; execution rotation 64.7% | Where the error comes from |

The failed bound is reported as failed. It is not reframed through a more
favourable statistic.

### 4.4 Fast motion

| Item | Result |
|---|---|
| Grasp + put-back | **11.67 s → 8.94 s** (−23%) |
| G8 fast-path landing | **2.27 mm** planar |
| Profile | S-curve 4.0 rad/s / 20 rad/s², bus-verified |
| Scope | Validated in one direction; not a general high-speed validation |

### 4.5 Repeatability, backlash and gripper envelope

| Item | Result |
|---|---|
| Arm repeatability, 30 visits | **0.449 mm RMS / 1.017 mm max**; joints repeat to 0–1 pulse |
| Backlash, joint4 ±0.1 rad | **1.117 mm** hysteresis; joint4 settles 10 pulses apart |
| Gripper tolerance envelope, 46 grasps | Opening axis passes **[-6, +12] mm** (±9 mm about a +3 mm centre); x/z pass at ±9 mm; 0/2 at ±15 and −12 |
| Gripper stroke | 2.22 rad (open −2.22, closed 0.0); ~34 counts backlash |

### 4.6 Full G8 and runtime integration

| Item | Result | Class |
|---|---|---|
| Full G8 acceptance (2026-11-23) | 8 phases / 11 commands, all `Completed` with `verification: bus`; put-back at 0.236 m | L5 |
| M4 read-only telemetry | 30 min, **1799/1799** samples `measured`, `writes=0` | L5 |
| M5.2 supervised joint | `joint1` **505 vs 512** pulses (within 8-pulse tolerance) | L5 |
| M5.2 gripper | close 183→645, open 647→183; timer + bus evidence | L5 |
| M5.2 stop | **0.266 ms** software stop; in-flight command did not continue | L5 |
| M6 S13 replay | **21/21** decisions consistent; validation mean 0.0166 ms, p95 0.0352 ms | L4 |
| M6 S17 real MoveIt | MoveIt 2.5.10, `SUCCESS`, 8-point plan, 0 controller servers, no command topics | L5 |
| Runtime image | `armpi-ultra:flatten-20261125`, 7.1 GB arm64; 20 nodes / 60 topics preserved; reboot persistent | L5 |

**Platform claim level:** these are **partially verified** for the platform as a
whole. M4/M5.2/S13/S17 scopes passed; the platform was never validated end to
end. The freeze record records this explicitly.

## 5. What the baseline does not show

- The 6 mm error-budget bound is **not met** by the RSS aggregation.
- The fast path was validated in one direction only.
- There is no hardware e-stop, brake, independent encoder, torque sensing or
  self-collision model. A software stop is a hold/zero command.
- The base is open-loop with no odometry; any base motion invalidates the table
  calibration.
- Results come from one platform, one site and a small number of supervised
  sessions.
- M6 S14 and the ecosystem G8 re-run were **never started**; the platform freeze
  retires them, not defers them.
- S7 stale-state injection and S9 runtime publisher detection were **not run on
  hardware**.
- None of these results is a safety certification.

## 6. Ecosystem Baseline 1 — offline integration

Baseline 1 is the offline integration of the new repositories. It is **not** the
frozen baseline and **not** a hardware acceptance. As of 2026-11-30:

| Status | Result |
|---|---|
| **DEVELOPMENT READY** | **YES** |
| **OFFLINE INTEGRATION READY** | **YES** |
| **BASELINE 1 COMPLETE** | **YES — record #40 merged; offline scope only** |
| **DEPLOYMENT READY** | **NO** |

### 6.1 What passed on the candidate tree

| Check | Result |
|---|---|
| Real CLI vertical integration | `matched_with_unverified`; 2-step plan; mock `SUCCEEDED`; benchmark inconclusive; simulation not checked |
| Device snapshots | ArmPi 5-DoF, PiPER X 6-DoF, AR5 7-DoF (vendor-public, partial); no invented reach/payload/aperture/resolution |
| Hash contract | `source_hash` and artifact `content_hash` distinct; stale hash rejected |
| Cell composition | Arm + gripper + camera; missing role fails closed; missing fact unverified |
| Unit enforcement | Wrong threshold unit rejected (`INCOMPATIBLE_UNIT`) |
| Mock ore-sorting task | 8/8 expected classifications; only `normal` `SUCCEEDED`; failures stop once |
| Benchmark discrimination | Observed `INCONCLUSIVE`; test-pass `PASS`; test-fail `FAIL` |
| Regression | 15 repositories at fixed main SHAs + frozen `v1.0.0`; tests and gates pass (48) |
| Offline artifact contract 1.0.0 | **Accepted** for offline artifacts only; vocabulary `contracted`; golden vectors pass |

### 6.2 Blocking items at the time of the record

The 2026-11-28 record listed these items:

1. `jcheng-devices` #8, `jcheng-applications` #20 and `jcheng-interfaces` #21
   needed reviewer approval and merge-queue completion.
2. The interfaces proposal needed its owner's acceptance before the vocabulary
   could be called `contracted`.
3. The final acceptance/freeze PR needed approval and merge.
4. After merge, rerun fixed-main regression and independent QA on the final SHAs;
   only then could the status change to `COMPLETE`.

**Final status (2026-11-30):** #8, #5, #21, applications #20 and the ratified
record #40 have merged. The ecosystem pages record **Baseline 1 COMPLETE** for
the offline integration scope, with independent QA **PASS WITH FINDINGS, P2
fixed**. `DEPLOYMENT READY: NO` is unchanged.

### 6.3 Explicitly recorded limits

- ArmPi reach, payload, gripper aperture and camera resolution are unverified.
- AR5 has a read-only xCore joint-state probe and an opt-in RT backend with one
  1 s hold; the AR5/AR5L/AR5R profiles carry official URDF data with
  `data_status: partial`. There is no calibration, motion acceptance or unit.
- PiPER X has P2 read-only and supervised P3 evidence: one single-trial
  pick/place pass, a failed tray retry at the seat, 10/10 hover repeats, one
  clean `JOINT_STEP`, a lease-loss hold, five `SERVO` sessions and one fused
  servo run. Stop latency, seating verification and a repeatable pick/place are
  **not** measured; there is no production acceptance.
- Real perception, IK, grasp success and AMR integration are out of scope for
  Baseline 1; LeRobot import/export exists in `jcheng-learning` M1 but is not
  part of Baseline 1.
- Gazebo runtime is unavailable; simulation is offline asset validation.
- Deployment blockers are unchanged.

The full record is in [`docs/baseline1/`](baseline1/README.md), including the
manifest, independent QA and ratification package. No release or tag was
created for Baseline 1.

**Contract note.** Baseline 1 was recorded against `jcheng-interfaces` v0.2.0
(`afca22…`). v0.3.0 was released later on 2026-11-28 with robot-profile v2,
`chain_id` and gripper units (`8bc92d18…`); mobile, devices, scenarios and
simulation remain on it. v0.4.0 was superseded before tagging. v0.5.0
(`SkillIntent`, `d2185f40…`) was tagged on 2026-11-30, v0.6.0 (`ethernet_arm`,
`60e9afd2…`) on 2026-12-01, and v0.7.0 (`SERVO` and the `ethernet_arm` backend,
`6919c437…`) and v0.8.0 (generation leases and classified stops,
`bbaf1edc…`) on 2026-12-02, and v0.9.0 (skill consumer data contract,
`e2688e93…`) on 2026-12-07; system, studio, applications, teleop and skills pin
v0.9.0, learning pins v0.5.0, mobile v0.8.0. Perception keeps its waiver. Baseline 1's
contract-related rows are historical and are not a later-version acceptance.

### 6.4 PiPER X supervised evidence (2026-12-01/02)

| Item | Result | Level / reading |
|---|---|---|
| Pick/place | One single-trial pass; one tray retry failed at the seat | L5, single run each; no repeatability |
| Transport hover | 10/10; bus-FK ε p95 0.690 mm; ε+η p95 0.72 mm | L5; hover repeatability, not a grasp |
| `JOINT_STEP` | One clean 3.0 s step; bus-verified | L5, single run |
| Lease loss | Held at the measured pose | L5, single run |
| `SERVO` | Five sessions; 11/11 or 6/6 setpoints at 10 Hz; final error <0.0005 rad | L5, single-run sessions |
| Fused servo | One run; 100/100 at 5 Hz; settled 0.84 mm / 0.16° | L5, one run; producer below 5 Hz |
| Not measured | Stop latency, seating verification, repeatable pick/place | Do not claim production |

These are **PiPER X** results. They do not transfer to ArmPi or AR5. The ArmPi
frozen-baseline results in §4 are separate and unchanged.

### 6.5 2026-12-03 progress: release candidates and post-tag work

The ecosystem recorded its first machine-readable candidate, `0.3.0-rc.1`
(release-candidate, partially verified, deployment NOT READY), under
[`releases/`](../releases/README.md). Ten annotated repository tags exist:
perception `v0.2.0` (`5966847`), system `v0.3.0` (`4e33e69`), studio `v0.11.0`
(`89e32ef`), teleop `v0.4.0` (`b696eac`), learning `v0.3.0` (`5c31ed3`),
applications `v0.2.0` (`b3f1bca`), benchmark `v0.2.0` (`db281be`), devices
`v0.2.0` (`d5ec428`), simulation `v0.2.0` (`faf7e12`) and scenarios `v0.1.1`
(`370b5a5`). Each has a draft Release and `SHA256SUMS`; **none is published**
and a tag is not a deployment authorization.

| Item | Result | Level / reading |
|---|---|---|
| System 20 Hz servo stream (P5) | ROS-free `ServoStream` core + opt-in gateway host; 9 + 10 tests | L1, offline; no hardware 20 Hz run |
| Perception wrist j4 extension | Board spread 43.46 → 4.32 mm; leave-one-out max 5.10 mm over 13 poses | L1/L5 partial; j4 55–56° extrapolated |
| Perception P3 wrist tray | Top-vs-wrist residual 52.6 mm; cause is the wrist depth/plane fit | Unverified; bound not met |
| Studio camera preview | Independent relay removed; overview feeds remain | L0; no device or motion authority |
| Devices JCR identity v0.2.0 | Index + standard; 34 identity tests / 159 total | L1, offline; additive; post-tag main |
| Learning K27 annotation | Optional `annot` extra; 6 tests / 222 total | L1, offline; AGPL detector opt-in |
| Simulation MuJoCo | PiPER X replay/RL/DSRL pipeline absorbed | Offline; v0.2.0 tag predates it |
| Research 5090/RLT/Thor | Read-only source records; nothing executed | L0; 18 drafts / 12 experiments, unreviewed |
| Interfaces version | `pyproject.toml` reconciled 0.2.0 → 0.8.0 | L0; contract hash unchanged |

The tags do not contain every post-tag commit. In particular, perception main
is 12 commits ahead of `v0.2.0`, system main 5 ahead, studio main 3 ahead,
learning main 2 ahead and devices main 1 ahead. Cite the commit when citing a
capability, not only the tag.

### 6.6 2026-12-06 progress: skill admission and mobile static work

- **Boundary checker:** every finding now carries `repo_commit`; the report
  emits `rule_catalog` and `coverage_gaps`; B11 skips `FROZEN` repositories
  (27 → 26 findings on 2026-12-04). Report-only; 23 tests.
- **Reusable ROS build:** the organization default distro and profile toolchain
  line moved to Jazzy.
- **Skill library:** `jcheng-skills` is in the taxonomy as an offline L3 SKILL
  library (v0.1.0 candidate, untagged, admission review pending): 6 skills,
  1 mock provider, 3 mock bindings, 8 repository-local schemas, 145 tests. The
  five-document set is present. No node, DDS, device, intent or motion.
- **Mobile:** v0.2.0 migrates to Jazzy Nav2 1.3 and applies the measured M10
  mount `(-0.225, +0.200, -0.980) m` / footprint `0.66 x 0.60 m` (inflation
  0.75 m). The Orin static run passes scan/ICP/map/Nav2 lifecycle and a
  planner-only path; `collision_monitor` reports `STOP (footprint)` from M10
  self-occlusion. Motion, navigation and drift are unverified.
- **Research:** nanoAstra (simulation-only), K27 historical-experience mining
  and a reproducible analysis-scene replay (64/68 picked/placed, per-episode
  identical to 2026-12-03) raise the metadata-only counts to 20 drafts and 13
  experiment records; none reviewed.

| Item | Result | Level / reading |
|---|---|---|
| Commit-bound boundary findings | `repo_commit` per finding; rule catalog + gaps; B11 skips FROZEN | L0; report-only |
| Reusable ROS build default | Jazzy | L0; CI configuration |
| Skill library admission | 6 skills / 1 provider / 3 bindings / 8 schemas / 145 tests | L0–L1, offline; untagged; review pending |
| Mobile Jazzy Nav2 migration | `::` class names, BT auto-discovery, collision_monitor chain, trimmed launch | L0 (static tests) |
| Mobile measured geometry | Mount and footprint applied; inflation 0.75 m | L5 static; chassis height/wheels unmeasured |
| Mobile Orin static bring-up | Scan/ICP/map/Nav2 and planner-only pass | L5; no motion |
| Mobile collision monitor | Self-occluded; `STOP (footprint)` with no obstacle | Blocked; not a usable stop |
| Research nanoAstra / K27 / replay | Drafts; replay is MuJoCo, not hardware | L0–L1; unreviewed |

### 6.7 2026-12-11 progress: feature-maturity registry (advisory)

`.github` #69 adds a **feature-level maturity** dimension that is orthogonal to
the existing repository labels. It does not reinterpret or upgrade historical
`Frozen`, `Offline verified`, `Experimental` or `Hardware verified` claims.

- **Registries:** 17 repository registries under `features/registries/`
  describe 20 features with `delivery_status`, `maturity`,
  `verification_status`, `support_status`, `scope`, `revision` and `evidence`.
  The schema is `schemas/feature-registry.v1.schema.json`; `capability.yaml`
  and the release schema are unchanged.
- **Evidence persistence:** G2/G3 records live under `features/evidence/` and
  name the tested commit, command and outcome. Non-pass outcomes are kept.
- **Recorded states:** 8 `stable` (A1–A8, owner-approved and revision-bound,
  with an approved ESS-G2 independent-QA review decision that has no review
  `evidence_ref`, and a 90-day maintenance promise), 3 `beta`, 8 `experimental` and 1
  not started. The generated `profile/CAPABILITY-PROFILE.md` is a preview.
- **Enforcement:** none. The `feature-registry-advisory` workflow and
  `features/verify.sh` set `continue-on-error`; the `jcheng-ops maturity`
  auditor is read-only. A `stable` record is not independent verification, not
  a repository acceptance and not a deployment authorization.

On 2026-12-11 the auditor validated the 17 registries with 0 errors and 0
warnings (20 features). That is an L0/L1 tooling result about the registry
files, not evidence about any robot or runtime.

### 6.8 2026-12-16 progress: Studio LAN clarity, provenance and offline fixes

These records are offline or read-only; none adds hardware or motion evidence.

- **Studio LAN workbench (2026-12-13).** Studio #65/#66 brought the
  browser-based LAN workbench into main: shared device, capture and review
  navigation with a Thor review bridge, while the Studio gateway keeps device
  authority. Studio #64 retired desktop package entry points on the historical
  packaging branch. The lab verification covered the device directory, four
  read-only capture-status endpoints, the 5090 catalog, the Thor batch, existing
  previews and the shared review landing page; it issued **no physical motion,
  new recording, conversion or review writes**. Physical replay and deployment
  remain unverified.
- **OCM RGB-D fixture diagnostic.** Simulation #45 (merged 2026-12-10; recorded
  in Simulation #49) ran the reserve stress test and fixture-depth diagnostic
  over **520 offline replay combinations**, flagged all **13** previously
  observed reserve exceedances, and passed all **40** clean frames. OCM C5
  remains blocked; physical camera calibration and insertion remain unverified.
- **System HTTP motion holder binding.** System #168 makes
  `POST /v1/motion/validate` and `/v1/motion/execute` derive a missing `holder`
  from `lease_id` before validation, matching the DDS runtime node and the
  published v0.9 `MotionCommand` schema (no `holder` property, additional
  properties forbidden). An explicit mismatched holder still returns
  `NOT_LEASE_HOLDER`; `require_holder` stays enabled. The change is offline only
  (no ROS/DDS, device, CAN or hardware run), was found by a Studio v0.13 replay
  preflight against the deployed v0.8.0 gateway, and is covered by the offline
  suite (**699 passed**, local run 2026-12-16; repository gate OK; `LOCK OK`).
- **Learning row mapping and PiPER session mapping.** Learning #78 preserves
  selected LeRobot source rows when camera images repeat, records source/native
  indexes, exact video PTS, timing and source-bound transformation history,
  rejects copied bus evidence and treats state-derived records as unverified for
  training. Learning #79 requires a separately pinned PiPER session mapping
  (`jcheng.piper.session-mapping.v1`, `--session-mapping` and
  `--mapping-sha256`) and verifies its lineage through DQ-P02; generic range
  tables and loose gripper overrides are no longer accepted. Offline only:
  repository gate OK with **477 passed, 16 skipped** (optional extras absent);
  no physical timing, export or training approval is claimed.

| Item | Result | Level / reading |
|---|---|---|
| Studio LAN workbench | Browser device/capture/review navigation; read-only lab checks | L0–L2, offline/read-only; no physical replay |
| OCM RGB-D fixture diagnostic | 520 combinations; 13 exceedances flagged; 40 clean frames pass | Offline replay; C5 blocked |
| System HTTP holder binding | Missing holder bound from `lease_id`; explicit mismatch rejected | L1 offline; no hardware/DDS run |
| Learning row mapping / session mapping | Source rows, PTS, provenance preserved; pinned session mapping verified | L1 offline; no training or physical-timing claim |

### 6.9 2026-12-17 progress: 0.4.0-rc.1 candidate and PiPER fixed-cell site evidence

- **Candidate manifest.** [`releases/ecosystem-0.4.0-rc.1.json`](../releases/ecosystem-0.4.0-rc.1.json) records a release-candidate combination of eight repositories bound to merged default-branch commits with `jcheng-interfaces` v0.9.0 (`0dc7f73`, contract hash `sha256:e2688e93…`). After the 2026-12-19 Audit V2 correction its `validation_summary` is `partially_verified` (offline verified only; integration and hardware **not verified**), every repository entry is `validation_status: partially_verified` with `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`), and the original overclaim is preserved at `releases/corrections/ecosystem-0.4.0-rc.1.original.json`. There is no stable release, tag or GitHub Release for `0.4.0-rc.1`; reviewer sign-off is pending. `scripts/check_release_manifests.sh` rejects the original and derives the corrected summary from evidence.
- **E08 offline entry.** [`dev/piper-fixed-cell-offline.sh`](../dev/piper-fixed-cell-offline.sh) is a mock-only offline acceptance entry that validates candidate SHAs, contract hash and mode before running Devices, Scenarios, Applications and Benchmark offline. It refuses hardware-looking environments.
- **E09 site admission (unverified prose claim).** The original manifest asserted arm H-V1.2-1 / S-V1.9-1, DexHand firmware 27143 (board id 1), hand-eye spread 1.1 mm / 0.23 deg, D435i base extrinsic, table plane RMS 2.05 mm and owner/QA-signed provisional tolerances. No primary E09 record, signed artifact, commit or hash exists in any frozen tree; the corrected manifest marks the claim unverified and lists the missing items. DexHand021 S-T is not in the candidate devices commit and is outside the 0.9.0 gateway contract.
- **E10 stop special test (unverified prose claim).** The original manifest asserted N=10 supervised trials, `ui_to_physical_stop` max 30.66 ms / p95 29.81 ms against a 100 ms bound and post-stop displacement <=0.03 deg. No raw E10 session record or checkable report reference exists; the corrected manifest downgrades the claim.
- **E11 formal supervised batch (unverified prose claim).** The original manifest asserted N=10, 10/10 success (slot->tape), zero failure classes, DexHand camera second view, settle override 0.8 deg and no touch loop. No raw trials, report reference, signed thresholds or site pilot runner exists; pinned `jcheng-benchmark` records the suite as draft L3/mock with no hardware run and thresholds pending owner/QA sign-off. The draft `jcheng-applications` recipe was not used on hardware.

| Item | Result | Level / reading |
|---|---|---|
| 0.4.0-rc.1 candidate manifest | 8 repositories; release-candidate; entry status partially verified; deployment not ready; no stable release | L0 record; not a signed acceptance |
| E08 fixed-cell offline entry | Mock-only validation of SHAs, contract hash and mode; offline CLI chain | L0–L2; no device, DDS or motion |
| E09 site admission | Original prose claims corrected to unverified; no primary record | — |
| E10 stop special test | Original prose claims corrected to unverified; no raw session | — |
| E11 formal batch | Original prose claims corrected to unverified; benchmark suite remains draft L3/mock | — |

## 7. Capability evidence levels

| Repository | Version | Strongest evidence | Status |
|---|---|---|---|
| `jcheng-manipulation` | 1.0.0 | L5 full G8; paired trials; frozen | Frozen baseline |
| `jcheng-system` | 0.3.0 | L5 M4/M5.2/S13/S17 on ArmPi; PiPER P2 read-only + supervised P3 evidence (one pick/place pass, failed tray retry, 10/10 hovers, five `SERVO` sessions, one fused run); 2026-12-17 site E10/E11 claims corrected to unverified prose (no primary records); 20 Hz servo stream offline | Experimental; scoped hardware |
| `jcheng-interfaces` | 0.9.0 | v0.9.0 tagged (skill consumer data contract), after v0.8.0 (safety generations/stop kinds); system/studio/applications/teleop/skills pin it; v0.2.0 signed ArmPi pin | Verified contract; migration |
| `jcheng-perception` | 0.2.0 | One dual-view run; depth target; pose tracker and 10 Hz shadow run; wrist j4 extension; offline tray benchmark (P1 not met) | Experimental; partial |
| `jcheng-mobile` | 0.2.0 | Static `/scan`, `/odom`, `/map`, Nav2 lifecycle and planner-only on the Orin; Jazzy Nav2 migration; measured mount/footprint; collision_monitor self-occluded | Experimental; static only |
| `jcheng-learning` | 0.3.0 | M1 dataset contract; formal M2 SmolVLA checkpoint + seed-0 rerun + held-out eval (benchmark inconclusive); M3 mock loop; K27 import/annotation/refill | Experimental; offline |
| `jcheng-teleop` | 0.4.0 | M1 ROS-free core; mock/simulation L3; abnormal-exit stop/release; D17 PICO adapter | Experimental; offline |
| `jcheng-devices` | 0.2.0 | 10 profiles / 7 capabilities; protocol-aware v2; JCR identity v0.2.0; validator | Experimental; offline |
| `jcheng-skills` | 0.1.0 candidate | 6 skills; 1 mock provider; 3 mock bindings; 8 schemas; 145 tests; no runtime edge | Experimental; offline, admission pending |
| `jcheng-scenarios` | 0.1.1 | 3 scenarios; 8 schemas; offline validation; 12-01 task record | Experimental; offline |
| `jcheng-simulation` | 0.2.0 | Domain 43; mock verified, Gazebo partial; PiPER X MuJoCo pipeline post-tag | Experimental; offline |
| `jcheng-studio` | 0.11.0 | Device-first workspaces; M4 supervised `JOINT_STEP` passed; fail-closed switching; preview relay removed; offline full check on candidate `fef50a69` | Experimental; partial hardware |
| `jcheng-applications` | 0.2.0 | v0.8.0 contract; offline ArmPi reference; 8-case mock task; 218+5 tests | Experimental; no hardware |
| `jcheng-benchmark` | 0.2.0 | Synthetic self-test; one migrated host snapshot; v2 suite pre-registered | Inconclusive |
| `jcheng-ops` | 0.1.0 | Guards installed; Engineering Ops M1.2 evidence plane; watchdog never fired | Deployed; legacy |
| `jcheng-research` | 0.1.0 | 20 draft reports; 13 experiment records; none reviewed | Experimental; no product claim |

## 8. Evidence index

- Frozen baseline: `jcheng-manipulation/evidence/` (G8, phase 2/3, calibration,
  repeatability, backlash, envelope, error budget).
- Runtime: `jcheng-system/e2e/reports/` (M3–M6, replay, concurrency, guard race)
  and `jcheng-system/deploy/armpi-ultra/docs/ACCEPTANCE-20261125.md`.
- Baseline 1: [`docs/baseline1/`](baseline1/README.md).
- Perception: `jcheng-perception/evidence/` and `ACCEPTANCE.md`.
- Learning: `jcheng-learning/evidence/20261126_m1/` and `ACCEPTANCE.md`.
- Benchmark: `jcheng-benchmark/evidence/host_benchmark_20261117_session4/`.
- Operations: `jcheng-ops/docs/VERIFICATION.md` and the 2026-11-24 incident record.

## 9. Reading rules

1. **Name the platform.** A result without a platform is not a hardware claim.
2. **Name the class.** L0–L5; do not call a mock test "verified".
3. **Separate baseline from ecosystem.** The frozen `v1.0.0` is not the new
   system's acceptance.
4. **Separate Baseline 1 from deployment.** Offline integration can be ready
   while deployment is not.
5. **Keep failed bounds.** A failed pre-registered bound is part of the result.
6. **Do not transfer.** ArmPi evidence does not validate PiPER X or AR5.
7. **Check the date.** Status changes; evidence paths are stable.
