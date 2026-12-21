# Ecosystem acceptance report

> Status: **Baseline 1: COMPLETE (offline integration baseline; record #40
> merged)** (2026-11-28). This is **not** a signed v1.0 ecosystem acceptance
> and not a deployment authorization. The machine-readable snapshot is dated **2026-12-17**;
> post-Baseline-1 contract, release-candidate, skill-admission and PiPER/mobile
> progress is recorded below but is not retroactively folded into the Baseline 1
> result.
> Operator: JerichoCheng. Independent QA: PASS WITH FINDINGS, P2 fixed. Reviewer
> for the final record: pending.
> Scope: the whole ecosystem (governance, contracts, system runtime, frozen
> baseline, capability, L4, benchmark, research and operations repositories).
> No motion commands were sent by this documentation change.
> On 2026-12-02 the contract moved to **v0.7.0** (`SERVO` kind and optional
> `ethernet_arm` backend, tag `63e21a0`) and **v0.8.0** (safety generations and
> classified stop kinds, tag `a88d261`), after v0.6.0 (`ethernet_arm`, tag
> `29fc545`, 2026-12-01). See the 2026-12-07 main progress below for the current consumer pins. The v0.2.0 signed pin remains the ArmPi
> deployment contract. On 2026-12-03 the ecosystem recorded its first
> machine-readable candidate, **`0.3.0-rc.1`** (partially verified; no stable
> release), and annotated release-candidate tags for perception, system,
> studio, teleop, learning, applications, benchmark, devices, simulation and
> scenarios. No GitHub Release is published.
>
> On 2026-12-17 the ecosystem recorded the **`0.4.0-rc.1`** release-candidate
> manifest (eight repositories; candidate scope only); it was corrected on
> 2026-12-19 (Audit V2 F2-0002/F2-0003) to `partially_verified` with offline
> verification only and integration/hardware **not verified** (no primary
> E09-E11 records or reviewer sign-off; original preserved under
> `releases/corrections/`). Every repository entry is `partially_verified` with
> `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`). It
> is not a stable release, no tag or GitHub Release is published for it, and
> deployment remains **NOT READY**.
>
> **Platform pivot (2026-11-28).** ArmPi Ultra is Frozen; PiPER X is in P2
> read-only with supervised P3 evidence through 2026-12-03 (one single-trial
> pick/place pass, a failed tray retry, 10/10 hover repeats, a clean
> `JOINT_STEP`, a lease-loss hold, five `SERVO` sessions and one two-view fused
> servo run; 2026-12-03 adds an offline gateway-hosted 20 Hz servo stream with
> no hardware streaming run); AR5 has a read-only xCore probe and a
> dual-arm profile but remains behind its identity gate; mobile is P7,
> deferred. M6 S14 and the ecosystem G8 re-run are retired with the platform.
> This does not change the Baseline 1 result: offline integration COMPLETE,
> deployment NOT READY.

## Main progress (2026-12-19)

[Scenarios #17](https://github.com/JCHENG-Robotics/jcheng-scenarios/pull/17) merged the progress and acceptance documents for the `fixed_cell_transfer` 0.1.0 draft. The offline catalog gate reported four registered scenarios (three admitted and one draft), 24 profiles and zero errors on December 17. Site identifiers remain unconfirmed, and scenario parameters and thresholds remain unverified.

## Main progress (2026-12-17)

- **Studio component release.** [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) was published on 2026-12-17 from the annotated tag at `fef50a69`, which is also pinned by the ecosystem candidate. ST-15, ST-16 and ST-22 closed within the Studio-side offline and mock verification scope. The December 16 supervised single-arm replay remains the Studio hardware evidence for this release. Ecosystem deployment remains not ready.
- **0.4.0-rc.1 candidate manifest.** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75), [#76](https://github.com/JCHENG-Robotics/.github/pull/76) and [#77](https://github.com/JCHENG-Robotics/.github/pull/77) record [`releases/ecosystem-0.4.0-rc.1.json`](releases/ecosystem-0.4.0-rc.1.json): channel `release-candidate`, eight repository entries bound to merged default-branch commits, predecessor `0.3.0-rc.1`, `jcheng-interfaces` v0.9.0 (`0dc7f73`, contract hash `sha256:e2688e93…`). Its summary was corrected on 2026-12-19 to `partially_verified` (offline verified only; integration and hardware **not verified**), because E09-E11 have no primary records or sign-off and the benchmark claim contradicts the pinned benchmark repository; every repository entry is `validation_status: partially_verified` and `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`). The original overclaim is preserved as the verifier negative case. There is **no stable ecosystem release**, no tag or GitHub Release for `0.4.0-rc.1`, and reviewer sign-off remains pending.
- **PiPER fixed-cell offline entry (E08).** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75) adds [`dev/piper-fixed-cell-offline.sh`](dev/piper-fixed-cell-offline.sh), a mock-only offline acceptance entry. It validates candidate commit SHAs, contract hash and mock mode, then runs Devices, Scenarios, Applications and Benchmark offline; it refuses hardware-looking environments and issues no motion, device or DDS command.
- **E09 site admission (unverified prose claim, corrected 2026-12-19).** The original [.github #76](https://github.com/JCHENG-Robotics/.github/pull/76) text claimed site arm H-V1.2-1 / S-V1.9-1, DexHand firmware 27143, hand-eye 1.1 mm / 0.23 deg, D435i base extrinsic, table plane RMS 2.05 mm and owner/QA-signed provisional tolerances. No primary E09 record, signed artifact, commit or hash exists in any frozen tree; the corrected manifest marks the claim unverified. DexHand021 S-T is not in the candidate devices commit and is outside the 0.9.0 gateway contract.
- **E10 stop test and E11 formal batch (unverified prose claims, corrected 2026-12-19).** The original [.github #77](https://github.com/JCHENG-Robotics/.github/pull/77) text claimed E10 stop trials (max 30.66 ms / p95 29.81 ms; drift <=0.03 deg) and E11 10/10 slot->tape with zero failure classes. No raw E10/E11 records, signed protocol/thresholds, effective time, raw trials, executor, report reference or site pilot runner exists; the pinned benchmark suite is draft L3/mock with no hardware run and thresholds pending owner/QA sign-off. The corrected manifest withdraws these claims; the draft `jcheng-applications` recipe holds placeholder targets and was not used on hardware.
- **Studio offline check.** Studio's offline full check passed on candidate commit `fef50a69` (OFFLINE VERIFICATION OK, 8 steps; log sha256 `d32096be…`); offline verification only.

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

Deployment remains **NOT READY**, no stable ecosystem release exists, and the contract pins are unchanged from 2026-12-11 (interfaces v0.9.0; system/studio/applications/teleop/skills on `>=0.9,<0.10`; mobile v0.8.0; learning v0.5.0; devices/scenarios/simulation v0.3.0; signed ArmPi pin v0.2.0). Reviewer sign-off is still pending; the dated machine-readable snapshot is `acceptance/ecosystem-2026-12-16.json`.

## Studio LAN workbench (2026-12-13)

[Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) and [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) brought the [browser-based LAN workbench](https://github.com/JCHENG-Robotics/jcheng-studio/blob/f463704578485779e91a0fb7b041d8070e1ab3ac/docs/LAN_WORKBENCH.md) into main, with shared device, capture and review navigation and a Thor review bridge. The Studio gateway retains device authority. [#64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) retired desktop package entry points on the historical packaging branch.

The [lab verification in #66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) covers the device directory, four read-only capture-status endpoints, the 5090 catalog, the Thor batch and existing previews, and the shared review landing page. The run issued no physical motion, new recording, conversion, or review writes. Physical replay and ecosystem deployment remain unverified.

## Studio branch verification (2026-12-12)

[Studio #63](https://github.com/JCHENG-Robotics/jcheng-studio/pull/63) merged to `codex/studio-unified-current` on 2026-12-12. The pinned December 12 commit contained an [Ubuntu 24.04 desktop launcher, loopback user service, and `jcheng` .deb builder](https://github.com/JCHENG-Robotics/jcheng-studio/tree/cb38bf2626f8f794fcf68151e183f8e410b9ab80/desktop). The package was unpublished. [Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) removed the packaging entry points on 2026-12-13.

The branch PR records a successful production frontend build, 14 frontend tests, 22 targeted backend tests, desktop-entry validation, and responses from the installed local service for the device catalog, review API, and three capture-status endpoints. The scope is desktop packaging and endpoint availability. Real capture, physical replay, and ecosystem deployment remain unverified.

## Main progress (2026-12-11)

- **Studio capture and review.** [Studio #61](https://github.com/JCHENG-Robotics/jcheng-studio/pull/61) brings the Titan AGX and DexHand S‑T workspaces together with the capture and review workbenches. The new workflows have mock and offline evidence. Hardware sessions and physical replay acceptance remain open.
- **Feature-maturity policy (advisory).** [.github #69](https://github.com/JCHENG-Robotics/.github/pull/69) adds a feature-level maturity policy, [ADR-0001](docs/adr/ADR-0001-feature-maturity-registry.md), `schemas/feature-registry.v1.schema.json` and 17 repository registries covering 20 features. The policy keeps existing repository labels and `capability.yaml` unchanged; it adds orthogonal `delivery_status`, `maturity`, `verification_status`, `support_status`, `scope` and `evidence` fields. Eight offline capabilities (A1–A8) are recorded `stable` with owner approval bound to a revision, an approved ESS-G2 independent-QA review decision that has no review `evidence_ref`, and a 90-day maintenance promise. **These are advisory per-feature records, not independent verification, repository acceptance or a deployment authorization.**
- **Evidence persistence and advisory CI.** G2/G3 evidence files live under `features/evidence/` and cite tested commits and commands. `features/verify.sh` and the `feature-registry-advisory` workflow run the read-only `jcheng-ops maturity` tooling with `continue-on-error`; the job can warn but cannot block, promote or approve.
- **Ops auditor.** [Ops #85](https://github.com/JCHENG-Robotics/jcheng-ops/pull/85) adds `python3 -m engineering maturity inventory|verify|render` and hardens the rules (G9 for hardware `stable`, evidence bound to a revision, failed evidence excluded, duplicate gates and dependency cycles rejected, schema bundled; release verifier accepts reachable historical commits). On 2026-12-11 the auditor reports 20 features / 17 registries / 8 stable / 3 beta / 8 experimental / 1 not-started with 0 errors and 0 warnings; 331 engineering + 9 runtime tests pass locally. The run is advisory.
- **Research records.** Research [#53](https://github.com/JCHENG-Robotics/jcheng-research/pull/53), [#54](https://github.com/JCHENG-Robotics/jcheng-research/pull/54) and [#58](https://github.com/JCHENG-Robotics/jcheng-research/pull/58) add offline and simulation records. They remain drafts with the reviewer pending; no research, hardware or product claim is accepted here.
- **Profile image.** [.github #70](https://github.com/JCHENG-Robotics/.github/pull/70) shows the current Studio review workbench with synthetic sample data; it is a UI screenshot, not a capability or hardware claim.

No contract pin changed in this sync. Deployment remains **NOT READY** and the dated machine-readable baseline keeps the 2026-12-11 scope; reviewer sign-off is still pending.

## Main progress (2026-12-10)

- **OCM offline evidence.** The [RGB-D reserve stress test and fixture-depth diagnostic](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md) reached Simulation main through [PR #45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45) on 2026-12-10. The diagnostic flagged all 13 previously observed reserve exceedances across 520 offline replay combinations, and all 40 clean frames passed. C5 remains blocked. Physical camera calibration and insertion remain unverified.

- **Offline dataset QC.** [Learning #76](https://github.com/JCHENG-Robotics/jcheng-learning/pull/76) adds a reproducible native-dataset quality gate: `jcheng-dataset qc plan|decide` records episode review and the LeRobot exporter accepts only an approved decision through `--qc-selection`. Offline tooling only; no dataset was re-exported for training and no policy result changed.
- **Contract state.** Interfaces v0.9.0 (`sha256:e2688e93…`, tag → `0dc7f73`) is the current data-contract pin for System, Studio, Applications, Teleop and Skills (`>=0.9,<0.10`). Mobile remains on v0.8.0, Learning on v0.5.0, and Devices, Scenarios and Simulation on v0.3.0; the signed ArmPi deployment pin remains v0.2.0. The compatibility matrix and roadmap now match these pins.
- **Records, not results.** Ops published OCM regression/C5-aperture and fixture-depth replay activity records ([#79](https://github.com/JCHENG-Robotics/jcheng-ops/pull/79), [#81](https://github.com/JCHENG-Robotics/jcheng-ops/pull/81)) on 2026-12-09. They add evidence records, not new hardware results.

These are post-snapshot progress records. The dated machine-readable baseline and its reviewer status retain their original scope; deployment remains NOT READY.

## Main progress (2026-12-08)

- **PiPER X simulation.** [KIC G1.2](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/28) adds offline image lineage and Studio diagnostics. [GSH seating study](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/43) demonstrates model-specific seating results. The separate [OCM C5 geometry audit](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/44) still rejects its frozen C5 air-approach cases. [Isaac Sim diagnosis](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/22) remains blocked.
- **Data and tools.** The [Learning audit](https://github.com/JCHENG-Robotics/jcheng-learning/pull/73) traced 586 removed frames during historical image deduplication. The [KIC benchmarks](https://github.com/JCHENG-Robotics/jcheng-benchmark/pull/26) passed recorded-lineage and synthetic-solver checks. The [Studio viewer](https://github.com/JCHENG-Robotics/jcheng-studio/pull/54) consumes an offline diagnostic export.
- **Acceptance.** The [retention preregistration](https://github.com/JCHENG-Robotics/jcheng-research/pull/49) and [MVE2 precollection](https://github.com/JCHENG-Robotics/jcheng-research/pull/52) are preparation for future trials. Formal tray blind scoring still lacks eligible trials. Physical calibration and ecosystem deployment remain unverified.

These are post-snapshot progress records. The dated machine-readable baseline and its reviewer status retain their original scope.

## Main progress (2026-12-07)

The skill-consumer data contract v1 is accepted and interfaces [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0) is annotated at 0dc7f73 (sha256:e2688e93…). System, Studio, Applications, Teleop and Skills pin it on main. Mobile still pins v0.8.0 (intent_source); [#13](https://github.com/JCHENG-Robotics/jcheng-mobile/pull/13) changed only its changelog. Learning retains v0.5.0; Devices, Scenarios and Simulation retain v0.3.0; Perception retains its waiver. The signed ArmPi deployment pin remains v0.2.0.

The [OCU Generation-1 report](docs/programs/OCU-20261206-G1.md) records offline evidence and its limits. The [DTC report](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/3940049/docs/DTC-20261206-G1-REPORT.md) records MuJoCo results and the Isaac Sim startup blocker. The [blind tray report](https://github.com/JCHENG-Robotics/jcheng-research/blob/bf48214/experiments/20261207-piper-tray-acceptance/result.md) has zero scoreable formal blind trials. Skills main carries the untagged offline v0.2.0 candidate. At the 2026-12-07 sync, ecosystem candidate 0.3.0-rc.1 remained partially verified and deployment was not ready. The dated machine-readable acceptance snapshot retains its original evidence and reviewer status.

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
| Contract v0.3.0 rollout | `jcheng-interfaces` + consumers | L1 | pass, earlier consumer pin — `>=0.3,<0.4` and `8bc92d18…` remain on mobile, devices, scenarios and simulation; the system/studio/applications/teleop moved to v0.8.0 and learning to v0.5.0; perception remains waived | `jcheng-system/configs/contract.yaml`; per-repo `capability.yaml` |
| Contract v0.4.0 release | `jcheng-interfaces` | L0–L1 | superseded before tagging — `intent_source` class was folded into v0.5.0; no tag exists | interfaces #17 |
| Contract v0.5.0 release | `jcheng-interfaces` | L0–L1 | pass — released 2026-11-30; `SkillIntent` message; tag `v0.5.0` → `ffc2272`; manifest `d2185f40…`; learning pins it | interfaces #26; `jcheng-learning/capability.yaml` |
| Contract v0.6.0 release | `jcheng-interfaces` | L0–L1 | pass — tagged 2026-12-01; additive `robot-profile.v2` `ethernet_arm`; tag `v0.6.0` → `29fc545`; manifest `60e9afd2…`; superseded by v0.7.0/v0.8.0 | interfaces #28; per-repo `capability.yaml` |
| Contract v0.7.0 release | `jcheng-interfaces` | L0–L1 | pass — tagged 2026-12-02; additive `SERVO` motion kind and optional `ethernet_arm` backend control-mode/impedance; tag `v0.7.0` → `63e21a0`; manifest `6919c437…` | interfaces #30/#31; `jcheng-interfaces/CHANGELOG.md` |
| Contract v0.8.0 release | `jcheng-interfaces` | L0–L1 | pass — tagged 2026-12-02; `ControlLease.generation`, `SafetyState.safety_generation`/`stop_kind`, `LEASE_GENERATION_STALE`; tag `v0.8.0` → `a88d261`; manifest `bbaf1edc…`; system, studio, applications and teleop pin `>=0.8,<0.9` | interfaces #32; per-repo `capability.yaml` / `configs/contract.yaml` |
| PiPER X read-only (P2) | `jcheng-system`, `jcheng-devices` | L3/L5 | partial pass — two CAN channels, leader read-only; the read-only decoder has no send path and the follower is not commanded in P2; 30 min `writes=0` target evidence recorded | `docs/platform-transition.md`; `jcheng-system/deploy/piper-cell/` |
| PiPER X supervised evidence (P3) | `jcheng-system`, `jcheng-studio` | L5 | **partial pass (2026-12-03)** — one single-trial pick/place passed and a tray retry failed at the seat; 10/10 hover repeats; a clean 3.0 s `JOINT_STEP`; a mid-motion lease-loss hold; a depth-target dry run; five `SERVO` sessions (11/11 or 6/6 setpoints at 10 Hz); one two-view fused run (100/100 at 5 Hz, settled 0.84 mm / 0.16 deg); no stop-latency, seating or repeatable pick/place. The 2026-12-03 20 Hz servo stream is offline only (no streaming hardware run). | `jcheng-system/deploy/piper-cell/evidence/20261201_*`, `20261202_servo_minimum/`, `20261202_servo_fused/`; `jcheng-system/docs/SERVO-STREAMING.md`; `jcheng-studio/evidence/20261201_piper_m4/` |
| ROKAE xCore AR5 read-only | `jcheng-system` | L5 | partial pass, read-only — NRT joint state on both controllers; 2026-12-02 adds an opt-in RT backend with one supervised 1 s impedance hold (RT start off by default); no trajectory integration; AR5 dual-arm profile is a description only | `ros2_ws/src/jcheng_rt_executor/docs/ROKAE-BACKEND.md`, `ROKAE-RT-BACKEND.md`; `configs/robots/ar5/` |
| R3 streaming executor | `jcheng-system` | L1–L2 | offline/mock pass — ROS-free core, quintic/limits, streaming session and arbiter slot; production runtime unchanged | `ros2_ws/src/jcheng_rt_executor/`; `tests_ros/test_streaming_loopback.py` |
| R6 CAN health and observation masks | `jcheng-system` | L1 | offline pass — bus-off/degraded/overflow/would-block classification, gated non-blocking TX and open-only recovery; observation masks separate observed, required and lease-authorized chains; no hardware | `docs/CAN-HEALTH.md`; `docs/OBSERVATION-MASK.md`; 11 + 10 tests |
| R8 refill identity and loopback | `jcheng-system`, `jcheng-learning` | L1–L2 | offline pass — observation-bound refill envelope, stale/foreign-generation rejection, replace-future and an end-to-end loopback; no executor wiring or hardware | `docs/REFILL.md`; `tests/test_refill_loopback.py`; `jcheng-learning/docs/refill.md` |
| Devices protocol-aware v2 | `jcheng-devices` | L0–L1 | pass — `device-profile.v2` adds protocol/controller/node map, safety envelope, attachment and mount; v1 still loads; 134 tests; offline only | `jcheng-devices/schemas/device-profile.v2.schema.json`; `docs/PROFILE_SCHEMA.md` |
| Ops engineering evidence plane | `jcheng-ops` | L0–L1 | pass — host-side, read-only Engineering Ops M1/M1.1/M1.2 with audit baselines, fingerprint v2, debt lifecycle and gate; 97 tests; runtime ops unchanged | `jcheng-ops/engineering/`; `docs/`; `ACCEPTANCE.md` |
| Teleop abnormal-exit handling | `jcheng-teleop` | L0–L1 | pass — stop and release on abnormal exit and recorder faults, close cleanup; D17 PICO input adapter; no hardware | `jcheng-teleop/tests/test_t07_lifecycle.py`; `docs/PICO-INPUT.md` |
| Organization merge queue | all protected repositories | L0 | pass — 11 repositories merged `merge_group`; ruleset active; break-glass recorded | `break-glass/2026-11-27-merge-queue-bootstrap.md` (workspace root) |
| Lockfile module topology | `jcheng-system` | L0–L1 | pass — `release 2026.12.3` pins applications 0.2.0 (`b3f1bca`), studio 0.11.0 (`89e32ef`) and teleop 0.4.0 (`b696eac`); `verify_lock --module-root` checks the pinned commits; C-02 closed | `jcheng-system/locks/ecosystem.lock.yaml`; #142 |
| Public system API version | `jcheng-system` | L0 | pass — `configs/api.yaml` defines `api_version 0.1.0`; module `system_api` ranges are checked against it | `jcheng-system/configs/api.yaml`; PR #39 |
| Teleop probe and publisher pins | `jcheng-system`, `jcheng-teleop` | L0–L1 | pass — both probes read the lockfile; the test-only publisher default matches `capability.yaml` | PRs #38, #8 |
| Organization CI reuse | `.github`, `jcheng-interfaces` | L0 | pass — `jcheng-interfaces` runs `reusable-contract-check.yml@v1` on `main`; contract-check, security and release are implemented | `.github/workflows/reusable-{contract-check,security,release}.yml` |
| Ecosystem release candidate | `.github` | L0 | pass (record only) — `0.3.0-rc.1` manifest and notes; 16 repository entries; schema-valid; no stable release and no published GitHub Release | `releases/ecosystem-0.3.0-rc.1.json`; `releases/schema/ecosystem-release.v1.schema.json` |
| Ecosystem release candidate 0.4.0-rc.1 (2026-12-17, corrected 2026-12-19) | `.github` | L0 | pass (record only) — eight repository entries bound to merged commits; schema-valid; summary **corrected** to `partially_verified`, offline verified only, integration/hardware **not verified**, reviewer pending; every entry `partially_verified` and `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`); original overclaim preserved as verifier negative case; no stable release, tag or GitHub Release | `releases/ecosystem-0.4.0-rc.1.json`; `releases/corrections/ecosystem-0.4.0-rc.1.correction.json`; `scripts/check_release_manifests.sh` |
| PiPER fixed-cell offline entry (E08) | `.github` | L0–L2 | pass (mock/offline only) — validates candidate SHAs, contract hash and mock mode; runs Devices, Scenarios, Applications and Benchmark offline; no device, DDS or motion | `dev/piper-fixed-cell-offline.sh` |
| PiPER E09 site admission | `jcheng-devices`, `jcheng-scenarios`, `jcheng-perception`, `jcheng-system` | — | **unverified prose claim** — claimed site identifiers/calibration/tolerances and owner/QA signature have no primary E09 record, signed artifact, commit or hash in any frozen tree; original claim preserved in correction record | `releases/corrections/ecosystem-0.4.0-rc.1.correction.json` |
| PiPER E10 stop special test | `jcheng-system` | — | **unverified prose claim** — claimed N=10 stop numbers have no raw E10 session record or checkable report reference; original claim preserved in correction record | `releases/corrections/ecosystem-0.4.0-rc.1.correction.json` |
| PiPER E11 formal supervised batch | `jcheng-system`, `jcheng-benchmark`, `jcheng-applications` | — | **unverified prose claim** — claimed 10/10 batch, raw trials, site pilot runner and provisional-signed thresholds are absent; pinned `jcheng-benchmark` says draft L3/mock, no hardware run, thresholds pending sign-off; original claim preserved in correction record | `releases/corrections/ecosystem-0.4.0-rc.1.correction.json`; `jcheng-benchmark/benchmarks/admissions/fixed-cell-transfer-v1.json` |
| Release-candidate tags (2026-12-03) | perception, system, studio, teleop, learning, applications, benchmark, devices, simulation, scenarios | L0 | pass — ten annotated tags exist at the recorded commits; each is a draft Release, not a published or production release | repository tags; `releases/ecosystem-0.3.0-rc.1.md` |
| Interfaces version reconciliation | `jcheng-interfaces` | L0 | pass — `pyproject.toml` corrected from `0.2.0` to `0.8.0`; no IDL, schema or contract-hash change | `jcheng-interfaces` #34; `pyproject.toml` |
| System 20 Hz servo stream (P5) | `jcheng-system` | L1 | pass, offline only — ROS-free `ServoStream` core plus opt-in gateway host; 9 core + 10 host tests; no hardware 20 Hz streaming run | `ros2_ws/src/jcheng_system_core/jcheng_system_core/servo_stream.py`; `docs/SERVO-STREAMING.md` |
| Perception v0.2.0 tag | `jcheng-perception` | L0 | pass — annotated tag `v0.2.0` → `5966847`; interfaces waiver retained; 12 post-tag main commits are not in the tag | `git tag v0.2.0`; `jcheng-perception/CHANGELOG.md` |
| Devices JCR identity v0.2.0 | `jcheng-devices` | L1 | pass, offline — JCR-NAMING-001 index and standard v0.2.0; component roles, asset kind, category mapping; 34 identity tests / 159 total; additive; post-tag main | `registry/identity.yaml`; `docs/JCR_NAMING_STANDARD.md`; `tests/test_identity.py` |
| Learning K27 annotation | `jcheng-learning` | L1 | pass, offline — optional `annot` extra for bottle annotation/QA; 6 new tests, suite 222; AGPL detector opt-in; no weights or datasets | `src/jcheng_learning/annot/`; `docs/m4/01-OFFLINE-ANNOT.md` |
| Studio camera preview removal | `jcheng-studio` | L0 | pass — independent PiPER preview relay removed (backend route, frontend card, tests); overview feeds remain; no device or motion authority | `jcheng-studio` #45; `backend/app/`, `frontend/src/pages/devices/PiperOverview.tsx` |
| Research 5090 / RLT / Thor records | `jcheng-research` | L0 | pass (record only) — read-only source records for π₀.₅/RL-token, Thor FP16 deploy and Piper X v1.1 sync; nothing executed, no weights copied | `references/manipulation/piper-x-rlt.md`; `references/system/piper-x-thor-deploy.md`; `references/manipulation/piper-x-sim-sync-v11.md` |
| Skill library admission | `jcheng-skills` | L0–L1 | pass (record only), **review pending** — six reference skills, one mock provider, three mock bindings, eight repository-local schemas, 145 tests; offline, untagged, no DDS/node/device/motion; five-document set present | `jcheng-skills/ACCEPTANCE.md`; `capability.yaml`; `evidence/20261205_m0_m3_scaffold/` |
| Boundary findings commit-bound | `.github` | L0 | pass — every finding carries `repo_commit`; `rule_catalog` + `coverage_gaps`; B11 skips `FROZEN`; 26/26 findings on the 2026-12-04 workspace; 23 tests; report-only | `scripts/check_boundaries.py`; `docs/boundary-consolidation/12-architecture-boundary-check-report.md` |
| Reusable ROS build default | `.github` | L0 | pass — `reusable-ros-build.yml` defaults to Jazzy; profile toolchain line matches | `.github/workflows/reusable-ros-build.yml`; `profile/README.md` |
| Research nanoAstra / K27 history / replay | `jcheng-research` | L0–L1 | pass (record only) — nanoAstra draft (simulation-only), K27 historical-experience report and analysis-scene replay reference (64/68, per-episode identical); nothing re-run on the robot; 20 drafts / 13 records, unreviewed | `reports/20261130-nanoastra-vlm-manipulation.md`; `reports/20261203-hxm-historical-experience.md`; `experiments/20261203-piper-v11-replay/repro_analysis_variant.md` |
| Mobile v0.2.0 Jazzy / geometry / Orin static | `jcheng-mobile` | L0–L5 | partial pass — Jazzy Nav2 migration and measured mount/footprint applied; Orin static scan/ICP/map/Nav2 and planner-only pass; collision_monitor self-occluded; motion/navigation unverified | `jcheng-mobile/ACCEPTANCE.md`; `evidence/20261203_orin_static/` |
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
| Mobile capability v0.2.0 | `jcheng-mobile` | L0–L5 | partial pass — Jazzy Nav2 1.3 migration and measured M10/footprint applied; static `/scan`, `/odom`, `/map`, Nav2 lifecycle and planner-only path pass on the Orin (2026-12-03); collision_monitor self-occluded; motion, navigation and drift unverified | `jcheng-mobile/ACCEPTANCE.md`; `evidence/20261203_orin_static/README.md` |
| Perception capability v0.2.0 | `jcheng-perception` | L1–L5 | partial — synthetic, data path, aligned depth, split edge, one dual-view run, offline ore-scene S0/S1, the 2026-12-01 depth target and seedless tray search, 2026-12-02 pose tracker, 10 Hz moving-target shadow run and offline tray benchmark (P1 ≤1 px median not met), and 2026-12-03 wrist j4 extension (post-tag main); the translucent tray is not depth-measurable; the P3 two-view residual is 52.6 mm; repeatability, real-ore accuracy, multi-pose and motion unverified | `jcheng-perception/ACCEPTANCE.md`; `evidence/servo_tracker_20261202/`, `servo_shadow_20261202/`, `eval_track_20261202/`, `evidence/kinematic_20261203/` |
| Operations v0.1.0 | `jcheng-ops` | L5 | partial (installed and verified; watchdog never fired; frozen pose-gateway guard offline/static-tested, live disable pending; Engineering Ops M1/M1.1/M1.2 host-side read-only plane passes 97 tests; runtime ops unchanged) | `jcheng-ops/ACCEPTANCE.md` |
| Operator console v0.11.0 | `jcheng-studio` | L0–L5 | partial pass — device-first workspaces, PiPER capture/replay relay, the 2026-12-01 M4 supervised `JOINT_STEP` passed; 2026-12-02 adds v0.8.0 adoption, fail-closed unknown device state, serialized switching and a read-only latched stop; 2026-12-03 removes the independent camera preview relay; no general hardware acceptance | `jcheng-studio/ACCEPTANCE.md` |
| Application orchestration v0.2.0 | `jcheng-applications` | L0–L3 | pass — 218 passed + 5 skipped, v0.8.0 contract, offline ArmPi × ore_sorting reference and eight-case mock task; contract adoption changes no runtime behaviour; no hardware | `jcheng-applications/ACCEPTANCE.md` |
| Learning capability v0.3.0 | `jcheng-learning` | L0–L1 | pass — M1 dataset infrastructure, M2 formal run (inconclusive), M3 ROS-free core/`SkillIntent` node and one mock closed loop; 2026-12-02 adds K27 dual-arm import, refill envelope, event-stream adapter and normalized vocabulary; 2026-12-03 adds the optional K27 annotation/QA extra; no consumer, cell deployment or hardware | `jcheng-learning/ACCEPTANCE.md`; `src/jcheng_learning/annot/` |
| Teleoperation v0.4.0 | `jcheng-teleop` | L0–L3 | pass — M0 design/M1 ROS-free core + system mock intake/simulation bridge; v0.8.0 pin; abnormal-exit stop/release fixes and D17 PICO input adapter; no hardware | `jcheng-teleop/ACCEPTANCE.md` |
| Device library v0.2.0 | `jcheng-devices` | L0–L1 | pass — 10 device profiles / 7 capability profiles with protocol-aware `device-profile.v2` (v1 still loads), validator and CI; 159 tests; JCR identity v0.2.0 on post-tag main; official PiPER/AR5 data `partial`; offline only | `jcheng-devices/ACCEPTANCE.md`; `registry/identity.yaml` |
| Skill library v0.1.0 candidate | `jcheng-skills` | L0–L1 | pass (record only), review pending — 6 skills, 1 mock provider, 3 mock bindings, 8 schemas, 145 tests; offline, untagged; no node, DDS, device or motion authority | `jcheng-skills/ACCEPTANCE.md`; `registry/`; `evidence/20261205_m0_m3_scaffold/` |
| Scenario catalog v0.1.1 | `jcheng-scenarios` | L0 | pass — 3 admitted scenarios, 8 schemas, offline validation; a 2026-12-01 cross-repository tray pick/place record links `reagent_transfer` but is not a scenario result; no consumer or evaluation | `jcheng-scenarios/ACCEPTANCE.md` |
| Simulation plant v0.2.0 | `jcheng-simulation` | L0–L5 | pass (offline only) — mock verified, Gazebo partial; post-tag main absorbs the PiPER X MuJoCo replay/RL/DSRL pipeline with provenance caveats; no hardware | `jcheng-simulation/ACCEPTANCE.md` |
| Benchmark harness v0.2.0 | `jcheng-benchmark` | L0–L2 | inconclusive — synthetic self-test only; the `m2-action-error-v2` and K27 cross-session suites are pre-registered but unrun; no suite result | `jcheng-benchmark/ACCEPTANCE.md` |
| Research workspace v0.1.0 | `jcheng-research` | L0 | pass — structure/gate only; 20 draft reports (including nanoAstra, the K27 historical-experience report and the reproducible analysis-scene replay) and 13 experiment records, unreviewed; nothing executed on the robot and no accepted conclusion | `jcheng-research/ACCEPTANCE.md`; `reports/`; `references/`; `experiments/20261203-piper-v11-replay/` |

## 3. Verified claims

| Claim | Level | Evidence |
|---|---|---|
| The organization and repository rules exist and are enforced | L0 | 111/111 M1 API checks; branch protection |
| Contract v0.2.0 builds, parses and remains the signed ArmPi deployment pin | L0–L1 | `jcheng-interfaces` tag `v0.2.0`; hash `afca22…`; signed tag verified |
| Contract v0.3.0 is released and four older repositories remain on it | L0–L1 | mobile, devices, scenarios and simulation declare `>=0.3,<0.4` and the `8bc92d18…` hash |
| Contract v0.4.0 was superseded before tagging and folded into v0.5.0 | L0–L1 | `jcheng-interfaces` changelog; no `v0.4.0` tag |
| Contract v0.5.0 is tagged and learning pins it | L0–L1 | tag `v0.5.0` → `ffc2272`; `SkillIntent`; manifest `d2185f40…`; learning `>=0.5,<0.6` |
| Contract v0.6.0 is tagged (superseded) | L0–L1 | tag `v0.6.0` → `29fc545`; `ethernet_arm`; manifest `60e9afd2…` |
| Contract v0.7.0 is tagged and adds `SERVO` plus the `ethernet_arm` backend | L0–L1 | tag `v0.7.0` → `63e21a0`; manifest `6919c437…`; schema/IDL tests pass |
| Contract v0.8.0 is tagged and four consumers pin it | L0–L1 | tag `v0.8.0` → `a88d261`; `ControlLease.generation`, `SafetyState.safety_generation`/`stop_kind`, `LEASE_GENERATION_STALE`; manifest `bbaf1edc…`; system, studio, applications and teleop `>=0.8,<0.9` |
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
| The mobile capability migrates to Jazzy Nav2 1.3 and applies the measured mount/footprint | L0–L5 | `jcheng-mobile` `config/nav2_params.yaml`, `launch/`, `evidence/20261203_orin_static/`; planner-only path succeeded; collision_monitor blocked by self-occlusion |
| The skill library is offline and test-covered | L0–L1 | `jcheng-skills` 145 tests, 8 schemas, 6 skills; no node, DDS, device or motion; admission pending review |
| Boundary findings are commit-bound and report rule-catalog gaps | L0 | `scripts/check_boundaries.py`; 26/26 findings on the 2026-12-04 workspace; 23 tests |
| The research workspace records nanoAstra, K27 history and a reproducible replay | L0–L1 | `reports/20261130-nanoastra-vlm-manipulation.md`; `reports/20261203-hxm-historical-experience.md`; `experiments/20261203-piper-v11-replay/repro_analysis_variant.md`; drafts only |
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
| Five supervised PiPER `SERVO` sessions completed at 10 Hz | L5, single-session each | 11/11 or 6/6 setpoints `COMPLETED`; final per-joint error <0.0005 rad; `.../20261202_servo_minimum/` |
| One two-view fused Cartesian servo run completed | L5, single run | 100/100 setpoints, median 0.1998 s tick (5.0 Hz), settled 0.84 mm / 0.16 deg; `.../20261202_servo_fused/` |
| ROKAE RT backend held a supervised 1 s impedance pose | L5, single run | `RokaeRtBackend` opt-in (`JCHENG_ENABLE_ROKAE_RT`); valid=127/quality=1; power off after; no trajectory integration |
| The CAN-health path classifies faults and gates TX | L1 | injected socket errors; 11 tests; no hardware |
| Observation masks separate observed, required and lease-authorized chains | L1 | 10 tests; `complete` is not authorization |
| The refill envelope rejects stale/foreign observations and a loopback consumes the ACK | L1–L2 | `tests/test_refill_loopback.py`; learning envelope tests; no executor wiring |
| Devices v2 profiles load alongside v1 under one registry | L0–L1 | 9 v2 schema tests; 134 total; offline only |
| Teleop stops and releases on abnormal exit and recorder faults | L0–L1 | lifecycle tests; no hardware |
| The research time-quality report records the clock-domain gap | L0 | `reports/20261202-time-quality-and-clock-domains.md`; draft, unreviewed |
| The ecosystem candidate manifest records exact repository commits, tags and contract hashes | L0 | `releases/ecosystem-0.3.0-rc.1.json`; schema `ecosystem-release.v1`; 16 entries; no stable release |
| The 0.4.0-rc.1 candidate manifest records eight repository commits and the v0.9.0 contract binding | L0 | `releases/ecosystem-0.4.0-rc.1.json`; schema `ecosystem-release.v1`; release-candidate; each entry partially verified, deployment not ready; no stable release |
| The PiPER fixed-cell offline entry rejects hardware mode and runs the mock chain | L0–L2 | `dev/piper-fixed-cell-offline.sh`; mock-only; commit SHA/contract/mode validation; no device or motion |
| The PiPER E09/E10/E11 claims are unverified prose only | — | No raw E09/E10/E11 records, signed protocol/thresholds, effective time, trials, executor, report reference or site pilot runner exist; correction record downgrades the manifest and lists missing items | `releases/corrections/ecosystem-0.4.0-rc.1.correction.json`; `scripts/check_release_manifests.sh` |
| Ten repository release-candidate tags exist at the recorded commits | L0 | perception `5966847`, system `4e33e69`, studio `89e32ef`, teleop `b696eac`, learning `5c31ed3`, applications `b3f1bca`, benchmark `db281be`, devices `d5ec428`, simulation `faf7e12`, scenarios `370b5a5`; all annotated |
| The interfaces package version agrees with `VERSION` and the manifest | L0 | `jcheng-interfaces` `pyproject.toml` = `0.8.0`; #34; hash unchanged |
| The system 20 Hz servo loop is implemented and test-covered | L1 | `servo_stream.py` (9 tests) and `piper_servo_host.py` (10 tests); opt-in; no hardware streaming run |
| Devices JCR identity v0.2.0 is additive and test-covered | L1 | `registry/identity.yaml`; 34 identity tests / 159 total; no profile, schema or hash changed |
| Learning K27 annotation is offline, optional and test-covered | L1 | `jcheng_learning.annot`; 6 tests / 222 total; no weights or datasets in git |
| Studio no longer relays an independent camera preview | L0 | #45 removes the route, frontend card and tests; no device access |
| Research source records for 5090/RLT/Thor are read-only and unreviewed | L0 | `references/` records; nothing executed; no weights copied |
| The learning, teleop, simulation, studio, applications, devices, scenarios, benchmark and research repositories pass their declared offline/L0 gates | L0–L2 | their `ACCEPTANCE.md` reports |

## 4. Not verified

| Item | Reason | Risk |
|---|---|---|
| M5.2 S7 stale-state injection | Not run on hardware | Stale state may not be rejected as designed |
| M5.2 S9 runtime unauthorized publisher | Not run on hardware | Publisher guard is not proven at runtime |
| M6 S14 hardware base | Retired with the ArmPi platform | No base intent claim; mobile is P7 deferred |
| M6 full G8 re-run and landing evidence | Retired with the ArmPi platform | The frozen baseline's own G8 remains a separate result |
| PiPER X P3 acceptance | One single-trial pick/place passed and a later tray retry failed at the seat; five `SERVO` sessions and one fused run are single-run evidence; the 2026-12-17 E09/E10/E11 site claims are unverified prose (no primary records/sign-off); repeatable multi-session acceptance is not measured | P3 is not complete; deployment remains blocked |
| PiPER fused servo repeatability | One 5 Hz run, producer average below 5 Hz, wrist position on the four-corner fallback; a second probe hit `STEP_LIMIT` at 2.0 deg/tick | No repeatability or grasp/place claim |
| PiPER stop path | The E10 stop numbers are an unverified prose claim (no raw session record or report reference); there is no certified e-stop/brake/self-collision model and no multi-session stop repeatability | Stop behavior and safety certification remain unverified |
| AR5 backend, URDF calibration and dual-arm | Profiles are `partial`; the xCore probe is read-only and the RT backend is opt-in with one 1 s hold; no trajectory integration, calibration or dual-arm motion | AR5 remains behind the six-fact gate |
| Contract v0.8.0 consumer breadth | System, studio, applications and teleop re-pinned; learning remains on v0.5.0 and mobile/devices/scenarios/simulation on v0.3.0 | Older consumers may fail only at deployment |
| Safety generation on hardware | The generation lease/stop contract and system binding are offline/mock only; no hardware session exercised `LEASE_GENERATION_STALE` or a classified protective stop | Generation behavior is unproven on the robot |
| CAN health and observation masks on hardware | Classifiers and masks are tested with injected faults only; no bus-off, overflow or would-block reproduced on the robot | Fault recovery is unproven on the robot |
| PiPER depth target | The dry run planned only; the translucent tray depth payload is rejected and the colour path is used | Depth cannot localise the translucent tray |
| R3 streaming executor | Offline/mock only; the production runtime and `MotionArbiter` path are unchanged | Multi-joint streaming and RT behaviour are unproven |
| Mobile motion, mount pose and navigation | Mount/footprint provisional; static only | No motion or navigation claim |
| Perception multi-pose accuracy and motion TF | Single static pose; no moving-target accuracy | Poses are not cleared for motion |
| Perception dual-view repeatability | Wrist depth DDS reader wedged at 7.5 s in run 10 | Full dual-view window not repeatable |
| Operations watchdog real trigger | No wedge reproduced; no synthetic kernel stall | Trigger path correct by design only |
| Operations reboot with drop-ins | Vendor boot sequence moves the arm; needs an operator | OOM settings take effect after restart only |
| New L3/L4/BENCH/research/SCEN hardware or motion claims | These repositories are offline/mock/scaffold/declaration only | No hardware or motion claim is made for them |
| System 20 Hz servo stream on hardware | The loop and gateway host are offline/test-only; no sustained 20 Hz session, p95 tick measurement or clean stop was run | Streaming performance and stop behavior are unproven |
| Perception v0.2.0 tag contents | The tag is at `5966847`; 12 later main commits (wrist j4 extension, preview retirement, K27 detector docs) are not in the tag | Citing the tag does not include the 2026-12-03 post-tag work |
| Devices JCR identity deployment binding | The identity index is offline and claims no serial, offset or sign; no device was opened | IDs are not a deployment or hardware binding |
| Learning K27 annotation outputs | The extra is offline; no model runs, dataset or annotation output is committed; YOLO-World is AGPL-3.0 | Annotation quality and licensing use are unverified |
| Research 5090/RLT/Thor conclusions | Read-only source records; nothing executed; author metrics are recorded, not reproduced | No reproduced RLT, Thor or sim-sync result |
| Release candidate = production | The ten tags are release candidates with draft Releases; no cross-repository release QA or published Release exists | Do not treat a tag as a deployment authorization |
| Device and scenario evaluations | Devices are registry-only; scenarios are declarations with no consumer, device match or evaluation | No compatibility or task-accuracy claim |
| Research conclusions | 20 drafts and 13 experiment records; none independently reviewed | No product or hardware claim |
| Mobile navigation, drift and mount completeness | Orin/Jazzy is static only; chassis height, wheelbase/track/wheel diameter and arm overhang are unmeasured; `collision_monitor` reports `STOP (footprint)` from self-occlusion | No motion, navigation or obstacle-stop claim |
| Skill library runtime behavior | Offline only: no DDS graph, node, device, intent or motion; task success is not defined here; admission review is pending | Do not treat the schemas or mock results as a deployed contract |
| nanoAstra and analysis-replay results | nanoAstra is simulation-only on a paused protocol; the 64/68 replay is MuJoCo with a scene variant, not real-robot evidence | No manipulation result |
| Perception tracker accuracy in motion | The 10 Hz shadow run is consistency against the next measurement, camera-only, with no in-motion frame saved and no wrist view; the offline tray benchmark misses its P1 ≤1 px median criterion | No moving-target or motion accuracy claim |
| Teleop PICO adapter behavior | Device-free mapper only; no vendor SDK, device or hardware session | No input-device or hardware claim |
| Ecosystem v1.0 acceptance | Not run | No v1.0 release claim |
| Organization reusable CI breadth | Only `jcheng-interfaces` uses contract-check; security and release are implemented but unused | Adoption is one repository deep; gate logic is still duplicated elsewhere |
| Perception contract adoption | No runtime imports of `jcheng_interfaces`; explicit waiver recorded | Perception is outside the current v0.8.0 contract by declaration, not by adoption |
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

## 4b. Platform pivot and contracts (2026-12-06)

| Item | Result | Evidence |
|---|---|---|
| Platform pivot | ArmPi Ultra **Frozen**; PiPER X **P2 read-only + supervised P3 evidence**; AR5 **read-only xCore probe / identity gate**; mobile **P7 deferred** | [`docs/platform-transition.md`](docs/platform-transition.md) |
| M6 S14 / ecosystem G8 | **Retired with the platform**, not deferred | ArmPi freeze record |
| Contract v0.3.0 | Released 2026-11-28 (`sha256:8bc92d18…`): robot-profile v2, `chain_id`, gripper units; devices, scenarios and simulation remain on it | interfaces #22/#23 |
| Contract v0.4.0 | Superseded before tagging; `intent_source` folded into v0.5.0; no tag | interfaces changelog |
| Contract v0.5.0 | Released 2026-11-30 (`sha256:d2185f40…`): `SkillIntent`; tag `v0.5.0` → `ffc2272`; learning pins it | interfaces #26 |
| Contract v0.6.0 | Tagged 2026-12-01 (`sha256:60e9afd2…`): `robot-profile.v2` `ethernet_arm`; tag `v0.6.0` → `29fc545`; superseded | interfaces #28 |
| Contract v0.7.0 | Tagged 2026-12-02 (`sha256:6919c437…`): `MotionCommand.kind: SERVO` and optional `ethernet_arm` backend control-mode/impedance; tag `v0.7.0` → `63e21a0` | interfaces #30/#31 |
| Contract v0.8.0 | Tagged 2026-12-02 (`sha256:bbaf1edc…`): `ControlLease.generation`, `SafetyState.safety_generation`/`stop_kind`, `LEASE_GENERATION_STALE`; tag `v0.8.0` → `a88d261`; system, studio, applications, teleop and mobile pin it | interfaces #32 |
| PiPER X P3 | One single-trial pick/place passed and a tray retry failed at the seat; 10/10 hover repeats; a clean 3.0 s `JOINT_STEP`; a lease-loss hold; a depth-target dry run; five `SERVO` sessions (11/11 or 6/6 setpoints at 10 Hz); one two-view fused run (100/100 at 5 Hz, settled 0.84 mm / 0.16 deg); no stop-latency or repeatable pick/place | system 20261201/20261202 evidence; studio M2b/M4 evidence |
| AR5 | AR5/AR5L/AR5R profiles with official URDF limits, `data_status: partial`; read-only xCore joint-state probe on both controllers; opt-in RT backend with one 1 s impedance hold; no trajectory integration, calibration or dual-arm motion | `jcheng-devices/registry/`; `jcheng-system/configs/robots/ar5/`; `ros2_ws/src/jcheng_rt_executor/docs/ROKAE-BACKEND.md`, `ROKAE-RT-BACKEND.md` |
| Device registry | **10 profiles / 7 capabilities**; protocol-aware `device-profile.v2` with v1 still loadable; JCR-NAMING-001 identity v0.2.0 (34 identity tests / 159 total) | `jcheng-devices/registry/`; `schemas/device-profile.v2.schema.json`; `registry/identity.yaml` |
| Scenario catalog | **3 admitted scenarios / 8 schemas**, offline only; a 2026-12-01 tray task record links `reagent_transfer` | `jcheng-scenarios/registry.yaml`; `evidence/integration_20261201_reagent_pick_place/` |
| Skill library | **6 skills / 1 mock provider / 3 mock bindings / 8 schemas**, offline; v0.1.0 candidate, untagged, admission review pending; 145 tests | `jcheng-skills/ACCEPTANCE.md`; `registry/` |
| Ecosystem candidate | **`0.3.0-rc.1`** release-candidate, partially verified, no stable release; ten repository tags with draft Releases | [`releases/ecosystem-0.3.0-rc.1.json`](releases/ecosystem-0.3.0-rc.1.json) |
| Ecosystem candidate (2026-12-17) | **`0.4.0-rc.1`** release-candidate; candidate manifest with 8 commits; per-entry `partially_verified`, deployment `not_ready`; no stable release, tag or GitHub Release | [`releases/ecosystem-0.4.0-rc.1.json`](releases/ecosystem-0.4.0-rc.1.json) |
| PiPER site admission and E10/E11 (2026-12-17, corrected 2026-12-19) | **Unverified prose claims** corrected in manifest: no primary E09/E10/E11 records, signed thresholds, trials, executor or report references; original overclaim preserved; DexHand021 S-T outside 0.9.0 contract; benchmark remains draft L3/mock | `releases/corrections/ecosystem-0.4.0-rc.1.correction.json`; `jcheng-benchmark/benchmarks/admissions/fixed-cell-transfer-v1.json` |
| System servo stream | **Offline only** — ROS-free 20 Hz `ServoStream` core and opt-in gateway host; 19 tests; no hardware streaming run | `jcheng-system/docs/SERVO-STREAMING.md`; `tests/test_servo_stream.py`; `tests/test_piper_servo_host.py` |
| Mobile static stack | Jazzy Nav2 1.3 migration applied; measured mount `(-0.225, +0.200, -0.980) m` and footprint `0.66 x 0.60 m`; Orin static scan/ICP/map/Nav2 and planner-only pass; collision_monitor self-occluded; no motion | `jcheng-mobile/evidence/20261203_orin_static/`; `config/nav2_params.yaml` |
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
- Contract v0.8.0 is tagged and four consumers pin it; learning remains on
  v0.5.0 and mobile/devices/scenarios/simulation on v0.3.0, while v0.2.0 stays
  the ArmPi deployment pin. The generation/stop-kind fields are transported but
  not exercised on hardware.
- PiPER X P3 evidence includes single-trial or repeatability results — one
  pick/place pass, one failed tray retry, 10/10 hovers, one clean `JOINT_STEP`,
  one lease-loss hold, five `SERVO` sessions and one fused servo run — plus the
  original 2026-12-17 E09/E10/E11 site claims, which the 2026-12-19 correction
  marks as unverified prose (no primary records, signed thresholds, trials,
  executor, report reference or reviewer sign-off). DexHand021 S-T is outside
  the 0.9.0 gateway contract, and there is no certified e-stop, brake or
  self-collision model.
- The 2026-12-17 `0.4.0-rc.1` candidate manifest is a release-candidate record
  and a status snapshot, not a stable release, tag, GitHub Release, signed
  acceptance or deployment authorization. Reviewer sign-off remains pending.
- The 2026-12-01 depth target is static-scene evidence; the translucent reagent
  tray is not measurable in the depth band and the colour path is used.
- The 2026-12-02 perception tracker and shadow run are camera-only and
  consistency-based; the offline tray benchmark misses its P1 ≤1 px median
  criterion, and no in-motion accuracy or wrist-view fusion is claimed.
- AR5 has registry profiles, a read-only xCore probe, an opt-in RT backend with
  one 1 s hold and a dual-arm profile; no trajectory integration, calibration
  or dual-arm motion claim.
- `jcheng-perception` does not consume the interface contract at runtime; this
  is recorded as an explicit waiver in its `ROADMAP.md` and `ACCEPTANCE.md`.

## 6. Sign-off

| Role | Name | Date |
|---|---|---|
| Operator | JerichoCheng | 2026-11-27 |
| Documentation sync | ZCode agent | 2026-12-02 |
| Documentation sync | ZCode agent | 2026-12-17 |
| Reviewer | pending | — |

A signed acceptance requires a second reviewer and, for any L5 claim, the
operator's per-session authorization. This status report does not substitute
for either. The documentation sync re-ran the governance gate and updated
status text only; it accepts no new hardware claim.

## 7. Machine-readable report

[`acceptance/ecosystem-2026-12-17.json`](acceptance/ecosystem-2026-12-17.json)
follows `acceptance-report.v1` and validates against
[`acceptance-report.v1.schema.json`](https://github.com/JCHENG-Robotics/jcheng-interfaces/blob/main/schemas/acceptance-report.v1.schema.json).
Its `reviewer` is `pending` and its `result` is `inconclusive`; it is a status
record, not a signed acceptance. It records the 2026-12-17 `0.4.0-rc.1`
candidate manifest (release-candidate; deployment not ready), the E08 offline
entry, the E09 site admission and the E10/E11 supervised single-session site
results, plus the earlier progress through 2026-12-16. Earlier snapshots are
kept as history.
