# Ecosystem version roadmap (candidate)

Status: **candidate**, not a commitment. This revises the 0.1.0–1.0.0 proposal
against the actual 2026-12-17 evidence. It does not create or back-date any
historical release.

## 1. Assessment of the proposed route

| Version | Proposed goal | Actual state (2026-12-17) | Verdict |
|---|---|---|---|
| 0.1.0 | Architecture and module split | Complete: L0–L4 split, repo taxonomy, design record | **Achieved** (no manifest existed) |
| 0.2.0 | Unified contracts and offline integration | Complete: Baseline 1 offline integration; Baseline 1 froze interfaces `426f3713` at contract 0.2.0, while current main is at 0.9.0 (tagged) | **Achieved** (recorded as Baseline 1) |
| 0.3.0 | Initial hardware integration and data loop | Partial: single-trial PiPER pick/place, five SERVO sessions, one fused run; data loop mock only | **Recorded as `0.3.0-rc.1`** |
| 0.4.0 | Reproducible real-machine task loop and cross-repo baseline | Candidate `0.4.0-rc.1` corrected 2026-12-19: E08 mock offline integration only; E09/E10/E11 claims unverified (no primary records/signed thresholds/report refs); no independent metrology/QA, no multi-session repeatability, deployment not ready | **Candidate recorded; not stable** |
| 0.5.0 | Multi-device, multi-scenario adaptation | Not met: 3 declared scenarios, 0 scenario results; devices offline | **Planned** |
| 0.6.0 | Data, learning, training, evaluation, deployment loop | Not met: learning mock only; M2 benchmark inconclusive | **Planned** |
| 0.7.0 | Mobile manipulation and complex orchestration | Deferred: mobile dormant, P7 | **Deferred** |
| 0.8.0 | Cross-scenario generalization and reliability | Not started | **Planned** |
| 0.9.0 | Release candidate and stability closure | Not started | **Planned** |
| 1.0.0 | First mature, reproducible, deliverable ecosystem | Not started | **Planned** |

The proposed route is directionally sound but **0.2.0 and 0.3.0 were being used
as if released when no tag, manifest or GitHub Release existed**. This roadmap
records the gap instead of fabricating history.

## 2. Revised candidate route

### 0.2.0 — Offline integration baseline (achieved, unrecorded)

- Exit: Baseline 1 offline integration complete; contracts tagged; mock task and
  regression pass.
- Evidence: `docs/baseline1/ratification/`, `acceptance/ecosystem-2026-11-28…`.
- Missing to record it as an ecosystem release: a machine-readable manifest.
  **Decision: do not back-date a release.** The Baseline 1 record stands as the
  historical evidence snapshot; the registry starts at the next candidate.

### 0.3.0-rc.1 — Initial hardware integration (current candidate)

- Exit criteria:
  - interfaces 0.9.0 pinned consistently by the five L2/L4/SKILL consumers;
  - system 0.3.0 release candidate with a regenerated lock;
  - one named task with a supervised hardware pass **and** a recorded failure
    mode (already true: pick/place pass + tray retry failure);
  - Studio single-joint acceptance linked;
  - no unresolved contract mismatch.
- Current status: the `jcheng-system` lock was regenerated for interfaces 0.9.0
  on 2026-12-07 (`verify_lock` reports `LOCK OK`), the devices/scenarios
  `system_api` range was repaired (C-01) and the interfaces `pyproject.toml`
  version was reconciled to `0.9.0`. The remaining blocker is independent
  cross-repository release QA; every repository acceptance is still
  self-assessed with `Reviewer: pending`.
- Deployment: **not ready**.
- Feature maturity (2026-12-11, advisory): 8 offline capabilities are recorded
  `stable` in the repository feature registries with owner approval; this is a
  per-feature maturity record, not a stable ecosystem release, and it does not
  change the `0.3.0-rc.1` candidate or its exit criteria.
- Offline progress through 2026-12-16 (Studio LAN clarification, OCM RGB-D
  fixture diagnostic, System HTTP holder binding, Learning row/session mapping
  provenance, and Simulation doc sync) adds no hardware or motion result and
  does not change the `0.3.0-rc.1` candidate or its exit criteria.

### 0.4.0-rc.1 — Candidate recorded (2026-12-17)

- Manifest: [`releases/ecosystem-0.4.0-rc.1.json`](../releases/ecosystem-0.4.0-rc.1.json);
  channel `release-candidate`; eight repository entries bound to merged
  default-branch commits; interfaces v0.9.0. Corrected 2026-12-19: the
  summary is `partially_verified` (offline verified only; integration and
  hardware **not verified**), every entry is `partially_verified` and
  `deployment_readiness: not_ready` (`jcheng-interfaces`: `not_applicable`).
  The original overclaim is preserved at
  `releases/corrections/ecosystem-0.4.0-rc.1.original.json` with a correction
  record. There is no stable release, tag or GitHub Release; reviewer sign-off
  is pending.
- Evidence scope: E08 mock-only offline entry only. The original E09 site
  admission, E10 stop test and E11 formal batch claims are **unverified prose**:
  no primary E09/E10/E11 records, signed protocol/thresholds, effective time,
  raw trials, executor, report reference or site pilot runner exists, and the
  pinned benchmark suite is draft L3/mock with no hardware run.
- Offline progress through 2026-12-16 remains recorded above and does not change
  the candidate.

### 0.4.0 — Reproducible task loop

- Exit criteria (not negotiable):
  - ≥10 consecutive supervised trials of one named task on one named platform;
  - success rate and failure taxonomy recorded, including seating failures;
  - stop-latency and repeatability measured with a pre-registered bound;
  - cross-repository integration pipeline runs from a fixed manifest;
  - independent QA signs the result.
- Explicitly not required: multi-device, mobile, policy quality.

### 0.5.0 — Multi-device and multi-scenario adaptation

- Exit: two platforms (PiPER X + one of ArmPi/AR5) and two scenarios with the
  same declared interface; device profiles promoted through a contract review.
- Blockers today: AR5 identity gate, device profiles offline-only.

### 0.6.0 — Data/learning/evaluation loop

- Exit: a dataset → training → evaluation → deployment artifact chain with a
  reproducible evaluation report; benchmark suite result exists.
- Blockers today: M2 benchmark inconclusive, learning mock-only.

### 0.7.0 — Mobile manipulation

- Deferred by the 2026-11-28 platform pivot (P7). Re-enter only with a new
  platform decision.

### 0.8.0 — Generalization and reliability

- Exit: cross-scenario success with a reliability bound; no single-run evidence.

### 0.9.0 — Release candidate closure

- Exit: all repositories `Release Ready`; no known release blocker; rollback
  drill recorded; signing and SBOM complete.

### 1.0.0 — First mature release

- Exit: `Deployment Ready` on a named cell, with an approved stable manifest,
  runbook, rollback and independent acceptance. Nothing today meets this.

## 3. Rules for moving a version

1. A version moves only when its exit criteria are met and evidenced.
2. If only a subset is met, publish a smaller version honestly.
3. Never lower an exit criterion to reach a number.
4. A failed bound stays failed and is carried into the next version's notes.
5. No release is back-dated; an unrecorded historical state stays unrecorded.

## 4. Current recommendation

- Keep `0.3.0-rc.1` as the first candidate record and `0.4.0-rc.1` as the
  current **release-candidate** record with candidate-scope evidence.
- Do **not** record 0.2.0 retroactively.
- Do **not** promote to `stable` until 0.4.0 exit criteria are met, including
  independent QA/metrology and multi-session repeatability; deployment remains
  not ready.
- Keep repository versions independent; the next repository bumps are listed in
  the REVR-01 version plan, not forced by the ecosystem version.
