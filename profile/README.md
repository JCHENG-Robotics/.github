# JCHENG Robotics

**English** | [简体中文](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.zh-CN.md)

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/banner-en-light.svg#gh-light-mode-only" alt="JCHENG Robotics — measured motion, bounded authority" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/banner-en-dark.svg#gh-dark-mode-only" alt="JCHENG Robotics — measured motion, bounded authority" width="100%">
</p>

**Reproducible, safety-bounded robot manipulation.**  
An engineering organization for measured motion, explicit contracts and auditable evidence — from a frozen 5-DoF baseline to a fixed-cell PiPER X platform.

**Status data:** 2026-12-19 · **Ecosystem candidate:** `0.4.0-rc.1` (release candidate; no stable release) · **Frozen baseline:** `jcheng-manipulation v1.0.0` · **Deployment:** not ready<br>
**Start here:** [Current status](#current-status) · [Architecture](#ecosystem-architecture) · [Evidence](#experimental-evidence) · [Data collection](#data-collection) · [Roadmap](#research--development-roadmap) · [Developer resources](#developer-resources)

---

## Project Overview

JCHENG Robotics builds robot-manipulation systems whose claims can be traced to evidence. The work began as a long-term personal development project on a low-cost 5-DoF ArmPi Ultra and now spans an independently versioned ecosystem: contracts, a privileged runtime, capability modules, operator tooling, simulation, benchmarks and governance.

Two rules have not changed:

1. **Every claim is traceable.** Results carry a command, log, dataset or machine-readable report. Unmeasured quantities are labelled.
2. **Every real-robot motion passes one boundary.** Intent is validated and arbitrated before any hardware command is published. No module gets a second path to the actuators.

| This is | This is not |
|---|---|
| A research-grade engineering portfolio with a working offline/mock ecosystem | A certified safety system, a production deployment or a general-purpose robot platform |
| A frozen baseline with scoped hardware evidence on one ArmPi Ultra | A population-level reliability claim, or evidence that transfers to PiPER X / AR5 |
| An offline-first ecosystem with explicit contracts and evidence classes | A finished v1.0 ecosystem: Baseline 1 is complete as an offline integration baseline, but there is no v1.0 release and deployment is not ready |

## Engineering Highlights

| | |
|---|---|
| **Approved motion authority.** On the ecosystem path, `jcheng-system` owns the lease, safety veto, arbitration, execution and the only hardware publisher. MoveIt plans; the arbiter executes. | **Contract-first.** Interfaces v0.9.0 adds the accepted skill-consumer data contract. The signed ArmPi deployment pin remains v0.2.0. |
| **Evidence before claims.** The baseline reports its failed 6 mm error-budget bound next to the 3.080 mm empirical mean — a different statistic, not a pass. | **Measured, not assumed.** 14-pose hand–eye calibration (2.94 mm / 0.39°), 0.449 mm RMS repeatability, 1.117 mm backlash, bus-verified motion. |
| **Platform transition.** ArmPi Ultra was frozen on 2026-11-28. The successor is a fixed-cell PiPER X; the 2026-12-02 supervised evidence includes one single-trial pick/place pass, a failed tray retry, 10/10 hover repeats, a clean `JOINT_STEP`, five `SERVO` sessions and one two-view fused servo run; AR5 has a read-only xCore probe and an opt-in RT backend, and remains gated on six identity facts; mobile is deferred. | **Offline by default.** Devices, scenarios, simulation, learning, benchmark and research declare or measure; they never execute. |

## Main progress (2026-12-19)

[Scenarios #17](https://github.com/JCHENG-Robotics/jcheng-scenarios/pull/17) merged the progress and acceptance documents for the `fixed_cell_transfer` 0.1.0 draft. The offline catalog gate reported four registered scenarios (three admitted and one draft), 24 profiles and zero errors on December 17. Site identifiers remain unconfirmed, and scenario parameters and thresholds remain unverified.

## Main progress (2026-12-17)

- **Studio component release.** [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) was published on 2026-12-17 from the annotated tag at `fef50a69`, which is also pinned by the ecosystem candidate. ST-15, ST-16 and ST-22 closed within the Studio-side offline and mock verification scope. The December 16 supervised single-arm replay remains the Studio hardware evidence for this release. Ecosystem deployment remains not ready.
- **0.4.0-rc.1 candidate manifest.** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75), [#76](https://github.com/JCHENG-Robotics/.github/pull/76) and [#77](https://github.com/JCHENG-Robotics/.github/pull/77) record [`releases/ecosystem-0.4.0-rc.1.json`](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json): channel `release-candidate`, eight repository entries bound to merged default-branch commits, interfaces v0.9.0. The summary declares offline, integration and hardware verification for the candidate scope, but every entry is `partially_verified` and `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`). No stable release, tag or GitHub Release exists for it; reviewer sign-off is pending.
- **PiPER fixed-cell offline entry (E08).** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75) adds a mock-only offline acceptance entry that validates candidate SHAs, contract hash and mode before running Devices, Scenarios, Applications and Benchmark offline.
- **E09 site admission, E10 stop test and E11 formal batch.** [.github #76](https://github.com/JCHENG-Robotics/.github/pull/76) records the site admission (arm H-V1.2-1 / S-V1.9-1, DexHand firmware 27143; hand-eye 1.1 mm / 0.23 deg, D435i base extrinsic, table plane RMS 2.05 mm). [.github #77](https://github.com/JCHENG-Robotics/.github/pull/77) binds E10 (stop test: N=10, `ui_to_physical_stop` max 30.66 ms / p95 29.81 ms vs 100 ms bound, post-stop displacement <=0.03 deg) and E11 (formal batch: 10/10 slot->tape, zero edge_only/slipped/unknown/safety_abort, DexHand camera second view). Both are supervised single-session L5 site results with provisional tolerances, settle override 0.8 deg, 0 N touch force (2.5 N touch loop unavailable), no independent metrology and no certified e-stop/brake/self-collision model. DexHand021 S-T is outside the 0.9.0 gateway contract and is driven via the site CAN FD bridge. Studio's offline full check passed on candidate commit `fef50a69`.

Deployment remains **NOT READY**, no stable ecosystem release exists, and the contract pins are unchanged from 2026-12-11.

## Main progress (2026-12-16)

- **Studio v0.13.0 and supervised replay.** [Studio v0.13.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v0.13.0) was published on 2026-12-16. [Studio #81](https://github.com/JCHENG-Robotics/jcheng-studio/pull/81) records one supervised PiPER X follower-arm session on the v0.9.0 gateway after the failed preflight. One eight-second replay completed with bus verification. A separate run aborted on the software stop. Physical e-stop, gripper or payload and UNKNOWN recovery remain outside the verified scope. Ecosystem production deployment remains blocked.
- **Separate bench workstation.** [Studio #69](https://github.com/JCHENG-Robotics/jcheng-studio/pull/69) records PiPER X and DexHand021 S motion on one bench on December 14. Its local motion path remains under ecosystem authority review. [Studio #71](https://github.com/JCHENG-Robotics/jcheng-studio/pull/71) records manual feedback recovery and offline tests of the automatic recovery patch.
- **Offline PiPER data replay.** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) records a same-platform offline reimport of 179 historical episodes. It preserved 115,989 source rows and recovered 4,345 rows. Formal training admission remains pending independent review, calibration binding and action acknowledgement.
- **Studio LAN workbench clarified.** [.github #72](https://github.com/JCHENG-Robotics/.github/pull/72) records [Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) and [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) as a browser-based device, capture and review workbench with a Thor review bridge; the Studio gateway keeps device authority, and [Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) retired desktop package entry points on the historical packaging branch. The lab run issued no physical motion, new recording, conversion or review writes; that LAN lab run did not verify physical replay or deployment.
- **Profile, QC and OCM evidence synced.** [.github #68](https://github.com/JCHENG-Robotics/.github/pull/68) aligns the profile with offline dataset QC and the [RGB-D reserve stress test and fixture-depth diagnostic](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md): 520 offline replay combinations, all 13 previously observed reserve exceedances flagged, 40 clean frames passed. C5 stays blocked; physical camera calibration and insertion remain unverified.
- **System HTTP holder binding.** [System #168](https://github.com/JCHENG-Robotics/jcheng-system/pull/168) binds a missing HTTP motion `holder` from `lease_id` before validation, matching the DDS runtime node and the v0.9 `MotionCommand` schema; explicit mismatches still fail `NOT_LEASE_HOLDER`. System repository checks used offline fixtures. The full offline suite **699 passed** (2026-12-16), repository gate OK, `LOCK OK`. The separate Studio acceptance above covers one supervised follower-arm session.
- **Learning dataset provenance and session mapping.** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) preserves selected LeRobot source rows, exact video PTS, timing and transformation history, rejects copied bus evidence and leaves state-derived records unverified for training. [Learning #79](https://github.com/JCHENG-Robotics/jcheng-learning/pull/79) requires a pinned PiPER session mapping (`jcheng.piper.session-mapping.v1`) and verifies its lineage. Offline only; repository gate **477 passed, 16 skipped**; no physical timing, export or training approval follows.
- **Simulation record.** [Simulation #49](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/49) records the merged RGB-D fixture diagnostic in its five-document set; repository gate **272 passed, 9 skipped**. Offline MuJoCo only; C5 remains blocked.

Deployment remains **NOT READY**, no stable ecosystem release exists, and the contract pins are unchanged from 2026-12-11.

## Studio LAN workbench (2026-12-13)

[Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) and [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) brought the [browser-based LAN workbench](https://github.com/JCHENG-Robotics/jcheng-studio/blob/f463704578485779e91a0fb7b041d8070e1ab3ac/docs/LAN_WORKBENCH.md) into main, with shared device, capture and review navigation and a Thor review bridge. The Studio gateway retains device authority. [#64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) retired desktop package entry points on the historical packaging branch.

## Studio branch verification (2026-12-12)

[Studio #63](https://github.com/JCHENG-Robotics/jcheng-studio/pull/63) merged to `codex/studio-unified-current` on 2026-12-12. The pinned December 12 commit contained an [Ubuntu 24.04 desktop launcher, loopback user service, and `jcheng` .deb builder](https://github.com/JCHENG-Robotics/jcheng-studio/tree/cb38bf2626f8f794fcf68151e183f8e410b9ab80/desktop). The package was unpublished. [Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) removed the packaging entry points on 2026-12-13.

## Main progress (2026-12-11)

- **Studio capture and review.** [Studio #61](https://github.com/JCHENG-Robotics/jcheng-studio/pull/61) brings the Titan AGX and DexHand S‑T workspaces together with the capture and review workbenches. The new workflows have mock and offline evidence. Hardware sessions and physical replay acceptance remain open.
- **Feature-maturity policy (advisory).** [.github #69](https://github.com/JCHENG-Robotics/.github/pull/69) adds a feature-level maturity policy, a v1 registry schema and registries for 17 repositories (20 features). Eight offline capabilities are recorded `stable` with owner approval bound to a revision and an approved ESS-G2 review decision (no review `evidence_ref`); three are `beta`, eight `experimental` and one not started. The generated [capability profile](CAPABILITY-PROFILE.md) groups them into Stable Core, Active Development and Research Frontier. These are advisory per-feature records — not independent verification, a repository acceptance or a deployment authorization.
- **Read-only auditor.** [Ops #85](https://github.com/JCHENG-Robotics/jcheng-ops/pull/85) adds `engineering maturity inventory|verify|render`; a 2026-12-11 local run reports 0 errors and 0 warnings across 17 registries. CI runs it with `continue-on-error`, so it cannot enforce or block acceptance.
- **Research and profile.** Research [#53](https://github.com/JCHENG-Robotics/jcheng-research/pull/53), [#54](https://github.com/JCHENG-Robotics/jcheng-research/pull/54) and [#58](https://github.com/JCHENG-Robotics/jcheng-research/pull/58) add draft offline/simulation records with no accepted claim; [#70](https://github.com/JCHENG-Robotics/.github/pull/70) shows the current Studio data-review workbench with synthetic sample data.

## Main progress (2026-12-10)

- **OCM offline evidence.** The [RGB-D reserve stress test and fixture-depth diagnostic](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md) reached Simulation main through [PR #45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45) on 2026-12-10. The diagnostic flagged all 13 previously observed reserve exceedances across 520 offline replay combinations, and all 40 clean frames passed. C5 remains blocked. Physical camera calibration and insertion remain unverified.

- **Offline dataset QC.** [Learning #76](https://github.com/JCHENG-Robotics/jcheng-learning/pull/76) adds a reproducible native-dataset quality gate: `jcheng-dataset qc plan|decide` records episode review and the LeRobot exporter accepts only an approved decision through `--qc-selection`. Offline tooling only; no dataset was re-exported for training and no policy result changed.
- **Contract state.** Interfaces v0.9.0 is recorded consistently as the current data-contract pin for System, Studio, Applications, Teleop and Skills; Mobile remains on v0.8.0, Learning on v0.5.0, and Devices, Scenarios and Simulation on v0.3.0. The signed ArmPi deployment pin remains v0.2.0.
- **Records, not results.** Ops published OCM regression/C5-aperture and fixture-depth replay activity records on 2026-12-09. They add evidence records, not new hardware results; deployment remains not ready.

## Main progress (2026-12-08)

- **PiPER X simulation.** [KIC G1.2](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/28) adds offline image lineage and Studio diagnostics. [GSH seating study](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/43) demonstrates model-specific seating results. The separate [OCM C5 geometry audit](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/44) still rejects its frozen C5 air-approach cases. [Isaac Sim diagnosis](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/22) remains blocked.
- **Data and tools.** The [Learning audit](https://github.com/JCHENG-Robotics/jcheng-learning/pull/73) traced 586 removed frames during historical image deduplication. The [KIC benchmarks](https://github.com/JCHENG-Robotics/jcheng-benchmark/pull/26) passed recorded-lineage and synthetic-solver checks. The [Studio viewer](https://github.com/JCHENG-Robotics/jcheng-studio/pull/54) consumes an offline diagnostic export.
- **Acceptance.** The [retention preregistration](https://github.com/JCHENG-Robotics/jcheng-research/pull/49) and [MVE2 precollection](https://github.com/JCHENG-Robotics/jcheng-research/pull/52) are preparation for future trials. Formal tray blind scoring still lacks eligible trials. Physical calibration and ecosystem deployment remain unverified.

## Main progress (2026-12-07)

The skill-consumer data contract v1 is accepted and interfaces [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0) is annotated at 0dc7f73 (sha256:e2688e93…). System, Studio, Applications, Teleop and Skills pin it on main. Mobile still pins v0.8.0 (intent_source); [#13](https://github.com/JCHENG-Robotics/jcheng-mobile/pull/13) changed only its changelog. Learning retains v0.5.0; Devices, Scenarios and Simulation retain v0.3.0; Perception retains its waiver. The signed ArmPi deployment pin remains v0.2.0.

The [OCU Generation-1 report](https://github.com/JCHENG-Robotics/.github/blob/main/docs/programs/OCU-20261206-G1.md) records offline evidence and its limits. The [DTC report](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/3940049/docs/DTC-20261206-G1-REPORT.md) records MuJoCo results and the Isaac Sim startup blocker. The [blind tray report](https://github.com/JCHENG-Robotics/jcheng-research/blob/bf48214/experiments/20261207-piper-tray-acceptance/result.md) has zero scoreable formal blind trials. Skills main carries the untagged offline v0.2.0 candidate. At the 2026-12-07 sync, ecosystem candidate 0.3.0-rc.1 remained partially verified and deployment was not ready.

## Current Status

> **Verification is platform-scoped.** ArmPi results do not transfer to PiPER X or AR5. `Hardware verified` means the named scope passed on the named platform — not that the repository or the ecosystem is deployment-ready.

| Area | State | Evidence / next step |
|---|---|---|
| **Frozen baseline** | **Frozen** — `jcheng-manipulation v1.0.0` @ `b3411e4`; MIT; baseline full G8 recorded 2026-11-23 | Scoped L5 hardware evidence on one ArmPi Ultra; the platform as a whole was never validated end to end. [Evidence](#experimental-evidence) |
| **Platform** | **ArmPi Ultra: Frozen** (2026-11-28) · **PiPER X: P2 read-only + supervised P3 evidence** · **AR5: read-only xCore probe / identity gate** | One single-trial PiPER pick/place passed and a tray retry failed at the seat; 10/10 hover repeats, a clean 3.0 s `JOINT_STEP`, a lease-loss hold and a depth-target dry run are recorded; five `SERVO` sessions (11/11 or 6/6 setpoints at 10 Hz) and one two-view fused run (100/100, 5 Hz, settled 0.84 mm / 0.16 deg) are single-run evidence; 2026-12-03 adds an opt-in gateway-hosted 20 Hz servo stream (offline, 19 tests) and a wrist j4 kinematic extension; stop latency, seating verification, streaming and repeatability are unmeasured. [Transition](https://github.com/JCHENG-Robotics/.github/blob/main/docs/platform-transition.md) |
| **Ecosystem Baseline 1** | **Offline integration: COMPLETE** (record #40 merged) | `BASELINE 1 COMPLETE: YES` · `DEPLOYMENT READY: NO`. [Record](https://github.com/JCHENG-Robotics/.github/blob/main/docs/baseline1/README.md) |
| **Ecosystem release** | Candidate `0.4.0-rc.1`, eight partially verified repository entries | Stable ecosystem release and deployment remain pending. [Candidate manifest](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) |
| **Contracts** | Interfaces [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0); System, Studio, Applications, Teleop and Skills pin it on main. Mobile v0.8.0; Learning v0.5.0; Devices, Scenarios and Simulation v0.3.0. | Signed ArmPi pin v0.2.0; Perception waiver. Contract CI passed. |
| **Runtime** | `jcheng-system 0.3.0` — ArmPi M4/M5.2/S13/S17 verified; PiPER P2 read-only and supervised P3 evidence including 2026-12-17 site E10 stop test and E11 formal batch; 2026-12-02 generation leases, CAN health, observation masks, refill and opt-in ROKAE RT backend; 2026-12-03 ROS-free 20 Hz `ServoStream` core and opt-in gateway host; R3 and the 20 Hz stream are offline-only | Prior single-run/repeatability evidence plus single-session E10/E11 site results; no 20 Hz hardware streaming run; no production deployment. [System](https://github.com/JCHENG-Robotics/jcheng-system) |
| **Capabilities** | Perception, mobile, learning, teleop, devices, scenarios, simulation, studio, applications — **Experimental** | Strongest evidence per repository is in the [capability matrix](#core-capabilities). |
| **Deployment** | **Not ready** — E10/E11 are single-session supervised site results with provisional tolerances and no independent metrology; no multi-session repeatability or production acceptance, and the base bridge and certificate-based DDS authority are absent | This is not a production system. |
| **Safety** | **No certification.** No e-stop, brake, independent encoder, torque sensing or self-collision model | A software stop is a hold/zero command, not a safety-rated stop. |

**Status vocabulary:** `Frozen` · `Hardware verified` · `Offline verified` · `Experimental` · `Planned` · `Dormant` · `Conditional` · `Not ready`. Definitions and evidence classes are in [docs/evidence.md](https://github.com/JCHENG-Robotics/.github/blob/main/docs/evidence.md#2-status-vocabulary).

### Release status

The ecosystem version is independent of the module versions. It records the
exact combination that was validated together; it never overrides a module
version. See [releases/README.md](https://github.com/JCHENG-Robotics/.github/blob/main/releases/README.md)
for the schema and channels.

| Item | Current value |
|---|---|
| Stable ecosystem release | **None** |
| Release candidate | `0.4.0-rc.1` (2026-12-17) — candidate scope verified per manifest summary; every entry partially verified, deployment not ready |
| Development baseline | `origin/main` at the SHAs in the candidate manifest |
| Contracts | `jcheng-interfaces 0.9.0` · `sha256:e2688e93…` |
| Compatibility matrix | [Cross-repository compatibility](https://github.com/JCHENG-Robotics/.github/blob/main/docs/compatibility-matrix.md) |
| Hardware scope | ArmPi Ultra (frozen) and PiPER X (single-session supervised site E09/E10/E11); AR5 read-only |
| Known limitations | [0.4.0-rc.1 candidate limitations](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) |
| Release policy | [Release Management Policy](https://github.com/JCHENG-Robotics/.github/blob/main/docs/release-management-policy.md) |

| Module | Version | Tag | Validation |
|---|---|---|---|
| `jcheng-interfaces` | 0.8.0 | `v0.8.0` | verified (contracts) |
| `jcheng-system` | 0.3.0 | `v0.3.0` | partially verified (single-session hardware) |
| `jcheng-perception` | 0.2.0 | `v0.2.0` | partially verified (single-session hardware) |
| `jcheng-manipulation` | 1.0.0 | `v1.0.0` | verified (frozen baseline) |
| `jcheng-mobile` | 0.2.0 | none | partially verified (static only) |
| `jcheng-studio` | 1.0.0 | `v1.0.0` | offline and mock increment, prior scoped hardware evidence |
| `jcheng-teleop` | 0.4.0 | `v0.4.0` | partially verified (offline) |
| `jcheng-learning` | 0.3.0 | `v0.3.0` | partially verified (mock) |
| `jcheng-applications` | 0.2.0 | `v0.2.0` | partially verified (offline) |
| `jcheng-devices` | 0.2.0 | `v0.2.0` | verified (offline registry) |
| `jcheng-skills` | 0.1.0 | none (candidate; admission review pending) | verified (offline skill library) |
| `jcheng-scenarios` | 0.1.1 | `v0.1.1` | verified (offline declaration) |
| `jcheng-simulation` | 0.2.0 | `v0.2.0` | verified (offline simulation) |
| `jcheng-benchmark` | 0.2.0 | `v0.2.0` | verified (harness; no suite result) |
| `jcheng-research` | 0.1.0 | none | verified (research docs) |
| `jcheng-ops` | 0.1.0 | `v0.1.0` | partially verified |

> This table reflects the last tagged repository releases; the 2026-12-17 `0.4.0-rc.1` candidate pins exact commits, including the tagged `jcheng-studio` 1.0.0 at `fef50a69`. If a module version changes, the manifest is regenerated; the profile is not edited independently.

**2026-12-06 progress beyond the tags.** The tags are release candidates, not a
published or production release. Post-tag main adds an opt-in gateway-hosted
20 Hz servo stream in `jcheng-system` (offline, no hardware streaming run), a
wrist j4 kinematic extension and preview-service retirement in perception, the
JCR identity standard v0.2.0 in devices, the optional K27 annotation extra in
learning, the PiPER X MuJoCo pipeline in simulation, and read-only
5090/π₀.₅-RLT/Thor records in research. `jcheng-research` additionally records
nanoAstra (simulation-only), K27 historical-experience mining and a reproducible
analysis-scene replay (64/68 picked/placed). `jcheng-mobile` v0.2.0 migrates to
Jazzy Nav2 1.3 and applies the measured M10 mount/footprint; its Orin static
bring-up passes, but motion is unverified and `collision_monitor` is blocked by
self-occlusion. `jcheng-skills` is admitted to the taxonomy as an offline L3
skill library (v0.1.0 candidate, untagged, review pending), with 6 skills, 8
schemas and 145 tests. The organization boundary checker is now commit-bound and
records its rule-catalog gaps. `jcheng-interfaces` reconciled its stale
`pyproject.toml` to `0.8.0` without changing the contract hash. Deployment
remains **NOT READY**.

## Ecosystem Architecture

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/architecture-light.svg#gh-light-mode-only" alt="Ecosystem layers with Studio v1.0.0 and scoped PiPER P3 evidence" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/architecture-dark.svg#gh-dark-mode-only" alt="Ecosystem layers with Studio v1.0.0 and scoped PiPER P3 evidence" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/architecture-light.svg">Open full-size architecture</a> · Studio v1.0.0 is published. The separate bench path awaits authority review.</sub></p>

The architecture separates **declarations**, **contracts**, **privileged execution**, **capabilities** and **applications**. Only L2 publishes motion.

| Layer | Repositories | Responsibility |
|---|---|---|
| **L0 Governance** | `.github` | Policy, templates, reusable CI, ecosystem records |
| **L1 Contracts** | `jcheng-interfaces` | ROS IDL, HTTP/WS schemas, contract hashes |
| **L2 System** | `jcheng-system` | Safety, lease, arbitration, execution, hardware bridge, gateway |
| **L3 Capabilities** | `jcheng-manipulation` (frozen), `jcheng-perception`, `jcheng-teleop`, `jcheng-learning`, `jcheng-devices`, `jcheng-skills` (offline candidate), `jcheng-mobile` (static only; P7 deferred) | Perception, intent, learning, device declarations, skill semantics |
| **L4 Applications** | `jcheng-studio`, `jcheng-applications` | Operator console, task orchestration |
| **Side planes** | `jcheng-simulation`, `jcheng-scenarios`, `jcheng-benchmark`, `jcheng-ops`, `jcheng-research` | Simulate, declare, measure, operate, investigate |

**Dependency rule:** L4 → L2 API; L3 → L1 + L2 client; L2 → L1; L0 → all (CI only). Declaration repositories are outside the runtime graph. A declaration never overrides the system safety envelope; a mismatch is a release blocker, not a preference.

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/dependencies-light.svg#gh-light-mode-only" alt="Repository dependencies and the approved motion boundary, with single-site PiPER evidence" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/dependencies-dark.svg#gh-dark-mode-only" alt="Repository dependencies and the approved motion boundary, with single-site PiPER evidence" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/dependencies-light.svg">Open full-size dependency graph</a> · Single-site PiPER evidence is recorded. The separate bench path awaits authority review.</sub></p>

### The single motion path

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/motion-path-light.svg#gh-light-mode-only" alt="Approved system motion path with scoped December 16 replay and December 17 E10/E11 evidence" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/motion-path-dark.svg#gh-dark-mode-only" alt="Approved system motion path with scoped December 16 replay and December 17 E10/E11 evidence" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/motion-path-light.svg">Open full-size motion path</a> · December 16 replay and December 17 E10/E11 are shown with their session scope.</sub></p>

On the approved ecosystem path, intent becomes a command inside `jcheng-system`: the gateway accepts HTTP/WS, the lease names one holder, `ExecuteMotion` checks the contract and idempotency, the safety supervisor vetoes, the arbiter executes, and the hardware bridge is the only publisher. Bus read-back — not cached `/joint_states` — is the completion authority. A stop request latches and rejects new commands; it is a software stop, not a safety-rated stop.

<details>
<summary><strong>Repository index</strong> — 17 repositories, their role and current state (the `0.4.0-rc.1` candidate manifest lists 8; `jcheng-manipulation`, `jcheng-mobile`, `jcheng-simulation`, `jcheng-teleop`, `jcheng-learning`, `jcheng-skills`, `jcheng-ops` and `jcheng-research` are outside it)</summary>

| Repository | Layer | Role | State |
|---|---|---|---|
| [`.github`](https://github.com/JCHENG-Robotics/.github) | L0 | Governance, templates, reusable CI, ecosystem records | M1 complete; documentation standard v1.0 |
| [`jcheng-interfaces`](https://github.com/JCHENG-Robotics/jcheng-interfaces) | L1 | ROS IDL, HTTP/WS schemas, contract hashes | v0.9.0 tagged; five main consumers; v0.2.0 ArmPi pin |
| [`jcheng-system`](https://github.com/JCHENG-Robotics/jcheng-system) | L2 | Safety, authority, motion, hardware bridge, gateway | 0.3.0; ArmPi scopes verified; PiPER P2 + supervised P3/SERVO evidence; 20 Hz servo stream offline |
| [`jcheng-manipulation`](https://github.com/JCHENG-Robotics/jcheng-manipulation) | L3 | Frozen `v1.0.0` experimental baseline and evidence | Frozen; MIT; read-only reference |
| [`jcheng-mobile`](https://github.com/JCHENG-Robotics/jcheng-mobile) | L3 | Mobile base: laser odometry, SLAM, Nav2 intent | v0.2.0; Jazzy Nav2 migration; static Orin bring-up; motion unverified; P7 deferred |
| [`jcheng-perception`](https://github.com/JCHENG-Robotics/jcheng-perception) | L3 | Distributed edge/GPU perception, advisory poses | v0.2.0 tagged; partial; depth target + one dual-view run + 2026-12-02 tracker/shadow + 2026-12-03 wrist j4 |
| [`jcheng-learning`](https://github.com/JCHENG-Robotics/jcheng-learning) | L3 | Datasets, offline training and policy artifacts | v0.3.0; M1 infrastructure + M3 mock loop; K27 import, annotation and refill |
| [`jcheng-teleop`](https://github.com/JCHENG-Robotics/jcheng-teleop) | L3 | Operator input to bounded, lease-gated intent | v0.4.0; M0/M1 + mock intake; abnormal-exit fixes; no hardware |
| [`jcheng-devices`](https://github.com/JCHENG-Robotics/jcheng-devices) | L3 | Declarative device and capability profiles | v0.2.0; 10 profiles / 7 capabilities; protocol-aware v2; JCR identity v0.2.0; offline |
| [`jcheng-skills`](https://github.com/JCHENG-Robotics/jcheng-skills) | L3 | Single-skill semantics, providers, bindings and mock results | untagged v0.2.0 candidate; 10 skills; 11 repository-local schemas; offline mock and replay |
| [`jcheng-studio`](https://github.com/JCHENG-Robotics/jcheng-studio) | L4 | Operator console, sessions, replay, intent forwarding | [v1.0.0 published](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0), with prior supervised replay and software-stop evidence |
| [`jcheng-applications`](https://github.com/JCHENG-Robotics/jcheng-applications) | L4 | Recipe validation, deterministic planning, fail-closed intent | v0.2.0 candidate; v0.9.0 on main, offline reference and 8-case mock task; no hardware |
| [`jcheng-simulation`](https://github.com/JCHENG-Robotics/jcheng-simulation) | SIM | Multi-robot plant on domain 43 | v0.2.0; mock verified, Gazebo partial; PiPER X MuJoCo pipeline absorbed post-tag |
| [`jcheng-scenarios`](https://github.com/JCHENG-Robotics/jcheng-scenarios) | SCEN | Declarative scenario catalog and validation | v0.1.1; 4 registered (3 admitted, 1 draft); 8 schemas; offline only |
| [`jcheng-benchmark`](https://github.com/JCHENG-Robotics/jcheng-benchmark) | BENCH | Read-only benchmark harness and reports | v0.2.0; synthetic self-test; inconclusive |
| [`jcheng-ops`](https://github.com/JCHENG-Robotics/jcheng-ops) | OPS | Health checks, watchdog, service self-healing | v0.1.0; deployed on ArmPi; Engineering Ops evidence plane; probes legacy |
| [`jcheng-research`](https://github.com/JCHENG-Robotics/jcheng-research) | RESEARCH | Literature, root cause, experiment design and reports | v0.1.0; 20 draft reports, 13 experiment records; nanoAstra/K27/replay and 5090/RLT/Thor records; no product claim |

`jcheng-design`, `jcheng-system-r5`, `jcheng-system-v020` and `jcheng-ecosystem-bootstrap` are working checkouts or staging; `jcheng-mobile-bench` is a non-git bench sandbox. None is a repository in the runtime or release matrix.

</details>

## Core Capabilities

Status is scoped to the **strongest evidence**, not the intended use. A capability that has passed a mock test is not hardware-verified; a partial hardware run is not an acceptance.

| Capability | Repository | Version | Strongest evidence | Status |
|---|---|---|---|---|
| Manipulation baseline | `jcheng-manipulation` | 1.0.0 | L5 full G8 on ArmPi; intervention 24/24 in both paired trials | **Frozen baseline** |
| System runtime | `jcheng-system` | 0.3.0 | L5 M4/M5.2/S13/S17 on ArmPi; PiPER P2 read-only and supervised P3 (one pick/place pass, failed tray retry, 10/10 hovers, clean `JOINT_STEP`, five `SERVO` sessions, one fused servo run); 2026-12-17 single-session site E10 stop test (max 30.66 ms / p95 29.81 ms vs 100 ms) and E11 10/10 batch; 20 Hz servo stream offline | **Experimental · scoped hardware** |
| Contracts | jcheng-interfaces | 0.9.0 | v0.9.0 tagged; skill-consumer data contract; v0.2.0 signed ArmPi deployment pin | **Verified contract · migration** |
| Perception | `jcheng-perception` | 0.2.0 | One dual-view run; depth target; pose tracker and 10 Hz shadow run; wrist j4 extension; offline tray benchmark (P1 not met) | **Experimental · partial** |
| Mobile base | `jcheng-mobile` | 0.2.0 | Static `/scan`, `/odom`, `/map`, Nav2 lifecycle and planner-only on the Orin; Jazzy Nav2 migration; collision_monitor self-occluded | **Experimental · static only** |
| Learning | `jcheng-learning` | 0.3.0 | M1 dataset contract; formal M2 SmolVLA checkpoint + seed-0 rerun + held-out eval (benchmark inconclusive); M3 mock closed loop; K27 import, annotation and refill envelope | **Experimental · offline** |
| Teleoperation | `jcheng-teleop` | 0.4.0 | M1 ROS-free core; mock/simulation L3; abnormal-exit stop/release; D17 PICO adapter | **Experimental · offline** |
| Device library | `jcheng-devices` | 0.2.0 | 10 profiles / 7 capabilities; protocol-aware v2; JCR identity v0.2.0; validator and CI | **Experimental · offline** |
| Skill library | `jcheng-skills` | 0.1.0 candidate | 6 reference skills; 1 deterministic mock provider; 3 mock bindings; 8 schemas; no hardware | **Experimental · offline** |
| Scenario catalog | `jcheng-scenarios` | 0.1.1 | 4 registered (3 admitted, 1 draft); 8 schemas; offline only; 12-01 task record | **Experimental · offline** |
| Simulation | `jcheng-simulation` | 0.2.0 | Domain 43; mock verified, Gazebo partial; PiPER X MuJoCo pipeline (post-tag) | **Experimental · offline** |
| Operator console | `jcheng-studio` | [1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) | Offline and mock release increment with prior supervised single-arm replay evidence | **Experimental · partial hardware** |
| Task orchestration | `jcheng-applications` | 0.2.0 | v0.9.0 candidate pin; offline ArmPi reference; 8-case mock task; 218+5 tests; E11 site batch used the site pilot runner, draft recipe not used on hardware | **Experimental · no hardware** |
| Benchmark | `jcheng-benchmark` | 0.2.0 | Synthetic self-test; one migrated host snapshot; v2 suite pre-registered; E11 site batch recorded separately (offline suite still L3/mock) | **Inconclusive** |
| Operations | `jcheng-ops` | 0.1.0 | Guards installed and verified; Engineering Ops M1.2 evidence plane; watchdog never fired | **Deployed · legacy** |
| Research | `jcheng-research` | 0.1.0 | 20 draft reports; 13 experiment records; nanoAstra, K27 history and analysis replay; 5090/RLT/Thor source records; none reviewed | **Experimental · no product claim** |

### Data collection and robot learning

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/learning-workflow-light.svg#gh-light-mode-only" alt="Learning workflow with pinned session mapping, offline replay and training admission pending" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/learning-workflow-dark.svg#gh-dark-mode-only" alt="Learning workflow with pinned session mapping, offline replay and training admission pending" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/learning-workflow-light.svg">Open full-size learning workflow</a> · Offline reimport preserved 115,989 rows. Training admission remains pending.</sub></p>

The path is offline-first: a hand-guided PiPER leader records demonstrations, the teleop capture core seals provenance, `jcheng-learning` validates an immutable dataset and round-trips LeRobot v3, and a policy may only **propose** intent. The own-real PiPER dataset is 51 episodes / 25,541 frames; the formal M2 run produced a hashed SmolVLA checkpoint (`008000`), a seed-0 rerun with bit-identical weights and a held-out teacher-forced evaluation (`action_mae` 0.1680 rad / `action_rmse` 0.2557 rad). The benchmark gate is **inconclusive** (no thresholds), so there is no policy-quality claim; the M3 intent node is mock/local only, and no policy has run on hardware.

## Hardware & Demonstrations

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/photos/armpi-first-grasp.jpg" alt="ArmPi Ultra holding a 39.4 mm wooden cube on the floor" width="46%">
</p>
<p align="center"><sub><strong>ArmPi Ultra — first real grasp (2026-11-18).</strong> The arm holds a 39.4 mm wooden cube on the floor. The fully autonomous pick–lift–place followed on 2026-11-19.</sub></p>

| <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/photos/jcheng-studio-data-review.webp" alt="JCHENG Studio data review workbench with example data" width="100%"> | <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/photos/ore-s1-public-overlay.jpg" alt="Offline ore-scene S1 overlay on a public Mendeley 40–70 mm image" width="100%"> |
|---|---|
| **JCHENG Studio.** The data review workbench displays example batches, the review queue and episode details. | **Ore-scene S1 overlay (offline).** A qualitative overlay on the public Mendeley `40–70 mm` subset (CC BY 4.0). It is a domain-gap baseline, not real-ore accuracy. |
| <img src="https://raw.githubusercontent.com/JCHENG-Robotics/jcheng-system/main/deploy/piper-cell/evidence/20261201_tray_retry_pick_place/tray_after_place1_crop_1201.png" alt="PiPER X gripper above a printed tray during a supervised tray-seat attempt" width="100%"> | **What is not shown here.** There is no PiPER motion video, no AR5 photograph and no production cell. The absence is deliberate. |
| **PiPER X — tray seat attempt (2026-12-01).** One supervised single-trial pick/place passed; this tray retry did not seat. Evidence, not an accepted production path. | **PiPER X is still not a production cell.** The follower has supervised evidence only; stop latency, seating verification and repeatability are unmeasured. |

**Asset entry points:** [baseline evidence index](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/main/evidence) · [ArmPi Debug Studio screenshots](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/main/evidence/studio_g5) · [perception hardware evidence](https://github.com/JCHENG-Robotics/jcheng-perception/tree/main/evidence) · [PiPER cell evidence](https://github.com/JCHENG-Robotics/jcheng-system/tree/main/deploy/piper-cell/evidence) · [legacy 8-week Panda simulation](https://github.com/JCHENG-Robotics/jcheng-manipulation/blob/main/docs/demo.gif) (archived; not ArmPi hardware).

<sub>Ore overlay source: Mendeley Data, “benchmark for rock blasting”, `40_70mm` subset, CC BY 4.0. The overlay is generated offline by `jcheng-perception`; it is not a metric input.</sub>

## Data Collection

The ecosystem has recorded teleoperation demonstrations on three platforms. Counts are the listed
corpus; about 2,389 episodes are unique after overlaps. Only the `jcheng.dataset.v1` sets were
re-validated after the 2026-12 naming migration (53 checks, 0 errors, all `pass`).

| Platform | Scene | Datasets | Episodes |
|---|---|---:|---:|
| `JCR-MMR-002` (dual AR5) | shelf pick (Coke / Sprite / BE WTR / Fanta / Vita) | 19 | 1,801 |
| `JCR-MMR-002` (dual AR5) | tabletop cookie handover → blue box | 1 | 22 |
| `JCR-MMR-003` (PiPER X) | table tidy, bimanual handover (`bi_piper_follower`) | 3 | 251 |
| `JCR-MMR-003` (PiPER X) | table tidy, single-arm + DAgger | 9 | 332 |

Totals: **32 datasets · 2,406 listed episodes · 1,384,495 frames**; 16 datasets are readable on the
operator workstation, the rest are on external storage. The bimanual PiPER X handover corpus is
`1119` / `1123-50` / `1124-100`; the AR5 cookie-handover set is `jcr-mmr-002-20261109-cookie-22`
(16-dim, 7 joints per arm).

**Machine-readable inventory:** [data-collection-inventory.v1.json](https://github.com/JCHENG-Robotics/jcheng-learning/blob/main/docs/data-collection-inventory.v1.json) ·
[human summary](https://github.com/JCHENG-Robotics/jcheng-learning/blob/main/docs/DATA-COLLECTION.md).
**Operator views:** Studio `/capture-workbench` for capture and `/data-review` for review. The legacy `/data-collection` route redirects to review.

## Experimental Evidence

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/evidence-light.svg#gh-light-mode-only" alt="Frozen baseline evidence: paired trials, error budget with the failed 6 mm bound, and capability metrics" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/evidence-dark.svg#gh-dark-mode-only" alt="Frozen baseline evidence: paired trials, error budget with the failed 6 mm bound, and capability metrics" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/evidence-light.svg">Open full-size evidence plate</a></sub></p>

| Evaluation | Reported result | Interpretation |
|---|---|---|
| Hand–eye calibration | 2.94 mm / 0.39° across 14 poses; hold-out 3.29 mm / 0.43° | Independent checkerboard validation, not vendor defaults |
| Fixed-site paired trial | 12/24 → **24/24**, McNemar p = 0.00049 | Constant low-configuration correction, pre-registered |
| Random-placement trial | 9/24 → **24/24**, McNemar p = 6.1 × 10⁻⁵ | Free placement, wrist/front-camera locate, base approach |
| Error budget | Translation RSS **13.325 mm** vs a 6 mm bound (fails); empirical placement mean **3.080 mm** | The bound is not met; the empirical mean is a different statistic |
| Fast motion | Grasp + put-back **11.67 s → 8.94 s**; G8 fast landing **2.27 mm** | S-curve 4.0 rad/s / 20 rad/s², bus-verified |
| Repeatability / backlash | 0.449 mm RMS / 1.017 mm max; backlash 1.117 mm | 30 visits; joint4 ±0.1 rad |

**Critical reading.** The 6 mm error-budget bound is **not** satisfied by the RSS aggregation. The reported placement mean is inside 6 mm, but that is a different statistic. The fast path was validated in one direction. None of these results constitutes a safety certification. The evidence comes from one platform, one site and a small number of supervised sessions.

**Separate gate.** Ecosystem Baseline 1 — the offline integration of the new repositories — is **COMPLETE** (record #40 merged; independent QA PASS WITH FINDINGS, P2 fixed). This is an offline integration result, not a v1.0 release or a hardware/deployment acceptance: `BASELINE 1 COMPLETE: YES`, `DEPLOYMENT READY: NO`. Its evidence is in [docs/baseline1/](https://github.com/JCHENG-Robotics/.github/blob/main/docs/baseline1/README.md).

### PiPER X supervised evidence (2026-12-01/02)

| Item | Result | Reading |
|---|---|---|
| Pick/place | One single-trial pass; one tray retry **failed at the seat** | One trial each; no repeatability |
| Transport hover | **10/10**; bus-FK ε p95 0.690 mm; ε+η p95 0.72 mm | Repeatability of a hover, not a grasp |
| `JOINT_STEP` | One clean 3.0 s step; bus-verified | Single run |
| Lease loss | Held at the measured pose | One run |
| `SERVO` | Five sessions; 11/11 or 6/6 setpoints at 10 Hz; final error <0.0005 rad | Single-run sessions |
| Fused servo | One run; 100/100 at 5 Hz; settled 0.84 mm / 0.16° | One run; producer below 5 Hz |
| Not measured | Stop latency, seating verification, repeatable pick/place | No production claim |

These are **PiPER X** results. They do not transfer to ArmPi or AR5 and are not a production acceptance.

## Research & Development Roadmap

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/roadmap-light.svg#gh-light-mode-only" alt="P0–P7 roadmap with E09–E11 supervised site evidence and deployment pending" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/roadmap-dark.svg#gh-dark-mode-only" alt="P0–P7 roadmap with E09–E11 supervised site evidence and deployment pending" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/roadmap-light.svg">Open full-size roadmap</a> · E09–E11 are site-scoped. Ecosystem deployment remains pending.</sub></p>

The approved 2026-11-28 pivot freezes ArmPi Ultra and moves the platform to a **fixed cell**: PiPER X as the production execution arm, AR5 as a gated dual-arm successor, and mobile manipulation deferred to a separate P7 project.

- **Current gate:** Baseline 1 offline integration is complete; deployment is not ready.
- **In progress:** P0 (ArmPi freeze and motion-authority revocation), P1 (v0.9.0 contract migration), P2 (PiPER X read-only) and P3 (single-session E10 stop measurements and E11 batch evidence). Multi-session repeatability and production acceptance remain pending.
- **Ore sorting:** S0–S1 are offline; S1 is partially verified on synthetic and public data, with real-ore accuracy unverified. S8 closed-loop sorting is blocked on P2/P3/P6. No ArmPi result transfers.

No dates are promised. Phases are ordered by dependency, not calendar. See [docs/platform-transition.md](https://github.com/JCHENG-Robotics/.github/blob/main/docs/platform-transition.md) for the phase table, the ArmPi freeze record and the AR5 identity gate.

<details>
<summary><strong>Phase index</strong> — scope, state and exit evidence</summary>

| Phase | Scope | State | Exit evidence |
|---|---|---|---|
| **P0** | ArmPi Ultra freeze; motion-authority revocation | **In progress** | Freeze record; read-only demo; publisher set recorded |
| **P1** | Skill consumer contract v1 and consumer migration | **In progress** — five main branches pin v0.9.0; Mobile remains on v0.8.0 | Verify remaining target consumer pins and gates |
| **P2** | PiPER X read-only: two CAN channels, zero writes | **In progress** — read-only verified; leader only | 30 min read-only; `writes=0`; SDK agreement |
| **P3** | PiPER X production: teach → replay → supervised execution | **In progress.** Provisional E09 site admission and single-session supervised E10 stops and E11 10/10 batch. | Multi-session repeatability, independent metrology and production acceptance |
| **P4** | AR5 identity gate: six facts | **In progress** (parallel with P1–P3); read-only xCore joint-state probe on both controllers; profiles partial | Every fact sourced or explicitly unknown |
| **P5** | AR5 read-only and dual-arm | **Gated** | Dual-arm read-only; plan-only; single-arm L5 |
| **P6** | Fixed-cell close: lock, evidence, release notes | **Planned** | Per-platform evidence and a new lock |
| **P7** | Mobile manipulation | **Deferred** | Separate project charter |

| Ore stage | Scope | State |
|---|---|---|
| **S0** | Research and dataset survey | **Complete** |
| **S1** | Offline segmentation, synthetic + public baseline | **Partial** — real-ore accuracy unverified |
| **S2–S7** | 3D geometry, scene state, multi-view, active view, graspability, integration | **Planned / re-plan** on the fixed cell |
| **S8** | Closed-loop sorting | **Blocked** on P2/P3/P6 |

</details>


## Developer Resources

| Start here | Build and test | Contribute | Governance |
|---|---|---|---|
| [Ecosystem roadmap](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) | [Baseline 1 acceptance script](https://github.com/JCHENG-Robotics/.github/blob/main/dev/baseline1-acceptance.sh) | [Contributing](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) | [Repository boundaries](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-boundaries.md) |
| [Acceptance report](https://github.com/JCHENG-Robotics/.github/blob/main/ACCEPTANCE.md) | `jcheng-system` mock stack (no hardware) | [Code of conduct](https://github.com/JCHENG-Robotics/.github/blob/main/CODE_OF_CONDUCT.md) | [Documentation standard](https://github.com/JCHENG-Robotics/.github/blob/main/docs/documentation-standard.md) |
| [Baseline 1 record](https://github.com/JCHENG-Robotics/.github/blob/main/docs/baseline1/README.md) | `jcheng-learning` dataset CLI (offline) | [Security policy](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md) | [Repository taxonomy](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-taxonomy.md) |
| [Architecture](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md) · [Evidence](https://github.com/JCHENG-Robotics/.github/blob/main/docs/evidence.md) · [Safety](https://github.com/JCHENG-Robotics/.github/blob/main/docs/safety-and-limitations.md) | ROS 2 Jazzy (baseline); Python 3.12 | Issue and design templates | [Governance](https://github.com/JCHENG-Robotics/.github/blob/main/GOVERNANCE.md) |

## Safety, Limitations & Governance

### Safety model and non-claims

The platform has **no hardware e-stop, brake, independent encoder, torque sensing or self-collision model**. The base is open-loop with no odometry. A software stop is a hold/zero command, not a safety-rated stop. The ecosystem is **not safety-certified** and claims no SIL/PL compliance.

- All real-robot work is supervised and requires **separate, explicit authorization** per session.
- The UI and documentation say “software stop” or “stop request”, never “emergency stop”.
- Vendor container restarts can move the arm (`startup_check`); the system does not restart the vendor container automatically.
- The ArmPi platform is frozen. Motion-authority revocation is **pending operator action**; the read-only gateway and rollback path are retained.

### Limitations and threats to validity

- **Single platform and site.** Results come from one ArmPi Ultra, one table setup and a small number of supervised sessions.
- **Failed bound.** The 6 mm RSS error-budget bound is not met; the 3.080 mm placement mean is a different statistic.
- **Fast path scope.** The 4.0/20 profile is bus-verified but was validated in one direction.
- **M6 not complete.** S14 and the ecosystem G8 re-run were never started; the platform freeze retires them, not defers them. The baseline’s own full G8 is a separate, frozen result.
- **Residual unverified items.** S7 stale-state injection and S9 runtime publisher detection remain unverified.
- **PiPER P3 is partial.** One single-trial pick/place passed and a later tray retry failed at the seat; 10/10 hover repeats, one clean `JOINT_STEP`, one lease-loss hold, a depth-target dry run, five `SERVO` sessions and one fused servo run are recorded. There is no stop-latency, seating-verification or repeatable pick/place result, and the deployed gateway needs the current fix.
- **Contract migration is in progress.** Five main branches pin v0.9.0. Mobile remains on v0.8.0.
- **Partial capabilities.** Mobile has only a static Jazzy bring-up (measured mount/footprint, planner-only path, collision_monitor self-occluded) and no motion; perception has one dual-view run, a depth target, a camera-only tracker/shadow run, a wrist j4 extension and a wrist depth reader that can still wedge; the skill library is an untagged offline v0.2.0 candidate; the system 20 Hz servo stream and the devices JCR identity are offline/test-only; learning K27 annotation is offline with an AGPL-3.0 opt-in detector; simulation's MuJoCo pipeline is post-tag and unvalidated on hardware; devices and scenarios are declarations only; benchmark has a recorded replay gate with one historical trial; ops has never fired its watchdog in a real wedge; research reports are unreviewed drafts, including nanoAstra, the K27 history and the 5090/RLT/Thor source records.
- **License status.** The frozen baseline and `jcheng-mobile` carry MIT (mobile retained pending review). **14 repositories — including this one — have no `LICENSE`** and grant no reuse until the review closes. See [license status](https://github.com/JCHENG-Robotics/.github/blob/main/docs/safety-and-limitations.md#8-license-status).

### Governance

`main` is protected on every repository: pull request, independent review, CODEOWNERS, linear history, no force-push or deletion, and an organization merge queue. A second reviewer (`@JerichoSwaine`) holds maintain access and is a CODEOWNER. Security reports follow [`SECURITY.md`](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md); do not disclose exploit details or credentials publicly.

## Citation & Contact

If you reference the experimental baseline, please cite:

```bibtex
@software{jcheng_manipulation_2026,
  author  = {Cheng, Kewei (Jericho)},
  title   = {JCHENG Manipulation: A ROS 2-Based Robotic Manipulation System with Quantitative Reliability Evaluation},
  year    = {2026},
  version = {1.0.0},
  url     = {https://github.com/JCHENG-Robotics/jcheng-manipulation}
}
```

- **Design and contract questions:** open a `design` issue in the relevant repository.
- **Security:** follow `SECURITY.md`; do not open a public exploit issue.
- **Real-robot work:** coordinated with the operator; no remote motion requests.

The baseline evidence index, failure taxonomy and full experimental record remain the authoritative reference for the platform’s measured behaviour.
