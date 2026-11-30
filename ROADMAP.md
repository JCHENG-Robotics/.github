# JCHENG ecosystem roadmap

> Status: **Baseline 1 COMPLETE (2026-11-28; record #40 merged)**. This is an
> offline integration baseline, not a v1.0 release or a deployment authorization.
> Contract **v0.5.0** was released 2026-11-30 (additive `SkillIntent` message);
> five consumers re-pinned to v0.5.0, three remain on v0.3.0, perception keeps
> its waiver, and the ArmPi runtime remains on the signed v0.2.0 deployment pin.
> The earlier v0.4.0 `intent_source` change was superseded before tagging.
> **Platform pivot (2026-11-28):** ArmPi Ultra is `Frozen`; the active platform
> plan is **P0–P7**; M6 S14 and the ecosystem G8 re-run are retired with the
> platform, not deferred; mobile is P7, deferred. PiPER X has P2 read-only plus
> early partial P3 evidence; AR5 remains behind its identity gate.
> Deployment remains **NOT READY**. No v1.0 release claim; no release/tag.
> English canonical. Repository-local roadmaps live in each repository.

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
| Contracts `jcheng-interfaces` v0.3.0 | Complete release (P1, 2026-11-28) — consumer pin | Multi-chain contract (`sha256:8bc92d18…`): robot-profile v2, `chain_id`, gripper units; 8 consumers declare `>=0.3,<0.4` |
| Contracts `jcheng-interfaces` v0.4.0 | Superseded before tagging (2026-11-30) | `intent_source` capability class on `main`; no tag; folded into v0.5.0 |
| Contracts `jcheng-interfaces` v0.5.0 | **Released 2026-11-30** — five consumer re-pins | Additive `SkillIntent` message; manifest `sha256:d2185f40…`; system, studio, learning, teleop and applications pin `>=0.5,<0.6`; mobile, simulation and devices remain `>=0.3,<0.4`; perception waived |
| Mock system runtime `jcheng-system` | Complete (M3) | 15 scenarios pass, 2 skipped, 0 required failures |
| Read-only robot integration | Complete (M4) | 30 min, 1799/1799 `measured`, `writes=0` |
| Mock ROS transport (lease, safety, ExecuteMotion, stop latch) | Complete (M5.1) | 5 ROS tests; CI `m5-mock` |
| Supervised hardware single-joint / gripper | Complete, core (M5.2) | joint1 505 vs 512 pulses; gripper 183→645/647→183; stop hold 0.266 ms |
| Replay and plan-only verification | Stopped by platform freeze (M6); S13/S17 verified | S13 21/21; S17 plan-only and real MoveIt pass; S14 base and full G8 retired with ArmPi, not deferred |
| ArmPi Ultra runtime image | Complete (2026-11-25) | `armpi-ultra:flatten-20261125`, 7.1 GB, `linux/arm64`; 20 nodes / 60 topics preserved; `jcheng-system/deploy/armpi-ultra/` |
| Frozen experimental baseline | Frozen | `jcheng-manipulation` `v1.0.0` at `b3411e4`; full G8 acceptance |
| PiPER X platform | P2 read-only in progress; P3 early partial evidence (2026-11-29/30) | Two CAN channels, `writes=0` read-only; offline trajectory/gateway/DDS stack; first system supervised trajectory (`bus_verified`); first Studio replay; auto-lease replay/intent verified in one 8 s smoke; `JOINT_STEP` and skill-intent runtime are mock/local; a real 3.0 s step was aborted and the arm needs physical recovery; stop path fix pending hardware |
| Mobile capability | Experimental, dormant | `jcheng-mobile` v0.1.0; static `/scan`, `/odom` and `/map` pass; motion, mount pose and navigation unverified; P7 deferred |
| Perception capability | Experimental | `jcheng-perception` v0.1.0; ADR 0004 aligned depth, split edge, one dual-view run, offline ore-scene S0/S1, measured cell frame/TCP/top-camera/wrist calibration (partially verified) and a 1.5 mm cell-target check; repeatability, real-ore accuracy, multi-pose, cell absolute accuracy and motion unverified |
| Operations | Deployed on ArmPi; legacy | `jcheng-ops` v0.1.0; guards installed and verified; the watchdog has never fired in a real wedge; ArmPi probes are legacy |
| Benchmark harness | Experimental, inconclusive | `jcheng-benchmark` v0.1.0; offline read-only harness and synthetic self-test; `m2-action-error-v2` pre-registered but unrun; no suite result |
| Operator console | Experimental | `jcheng-studio` v0.10.0; device-first workspaces for ArmPi/PiPER X/AR5, PiPER capture and replay relay; auto-lease replay/intent verified in one supervised smoke; first supervised replay partially verified; no hardware acceptance |
| Application orchestration | Experimental | `jcheng-applications` v0.1.0; v0.5.0 contract, offline ArmPi × ore_sorting reference, eight-case mock task and acceptance gates; no hardware |
| Learning | Experimental | `jcheng-learning` v0.2.0; M1 offline dataset infrastructure, formal M2 training (benchmark inconclusive), `piper_x` 1.1.0 profile, and the M3 core/`SkillIntent`/Jazzy node + one-frame adapter smoke; no consumer, cell deployment or hardware |
| Teleoperation | Experimental | `jcheng-teleop` v0.3.0, v0.5.0 contract; M0 design and M1 ROS-free core complete; system mock intake and test-only ArmPi/Gate-2 simulation bridge pass L3; no hardware |
| Device library | Experimental | `jcheng-devices` v0.1.0; offline registry (10 device profiles / 7 capabilities), validator and CI; no adapter, runtime or hardware |
| Simulation | Experimental | `jcheng-simulation` v0.1.0; offline multi-robot plant on domain 43; mock verified, Gazebo partial; no hardware |
| Research workspace | Experimental | `jcheng-research` v0.1.0; public; 14 draft reports (including Manifold AI WorldScape) and 9 experiment records, review pending; no product/hardware claim |
| Scenario catalog | Experimental | `jcheng-scenarios` v0.1.0; 3 admitted scenarios (`ore_sorting`, `reagent_transfer`, `merchandise_organizing`), eight local schemas, offline validation; no consumer, evaluation or hardware |
| License | Pending for most repositories | Frozen baseline and `jcheng-mobile` carry MIT (mobile retained pending review); `jcheng-interfaces`, `jcheng-system`, `jcheng-perception`, `jcheng-ops`, `jcheng-learning`, `jcheng-teleop`, `jcheng-devices`, `jcheng-simulation`, `jcheng-scenarios`, `jcheng-research`, `jcheng-benchmark`, `jcheng-studio`, `jcheng-applications` and `.github` have no `LICENSE` |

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
| M7 | First integrated capability module on the system API | Not started / superseded by P0–P7 — mobile dormant; scaffold repositories admitted | A capability passes L3 and supervised L5 through the system boundary | `jcheng-mobile`, `jcheng-perception`, `jcheng-studio`, `jcheng-applications`, `jcheng-learning`, `jcheng-teleop`, `jcheng-simulation`, `jcheng-devices`, `jcheng-scenarios` roadmaps |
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
   (interfaces v0.5.0, studio v0.10.0, applications v0.1.0 data, system
   skill-intent runtime, learning M2/M3) are tracked as progress, not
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
| P0 | ArmPi freeze and motion-authority revocation | In progress |
| P1 | Contracts: v0.3.0 migration, then v0.5.0 re-pin | In progress — v0.3.0 on 3 consumers; five consumers (including the system runtime) pin v0.5.0; perception waived |
| P2 | PiPER X read-only | In progress — two CAN channels, `writes=0`; leader read-only |
| P3 | PiPER X production: teach → replay → supervised execution | In progress, early partial — offline stack, first supervised trajectory/replay (2026-11-29), auto-lease replay/intent (2026-11-30), skill-intent runtime and `JOINT_STEP` mock/local; a real 3.0 s step was aborted and the arm needs physical recovery; no pick-place, gripper or stop-latency acceptance |
| P4 | AR5 identity gate | Planned (parallel with P1–P3); AR5L/AR5R profiles partial |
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
- `jcheng-interfaces` v0.3.0 (`sha256:8bc92d18…`) remains pinned by mobile,
  simulation and devices (`>=0.3,<0.4`).
- `jcheng-interfaces` v0.5.0 was released 2026-11-30 (manifest
  `sha256:d2185f40…`, additive `SkillIntent` message); system, studio,
  learning, teleop and applications pin `>=0.5,<0.6`. The v0.4.0
  `intent_source` change was superseded before tagging.
- `jcheng-system` `>=0.1,<0.4` for capability repositories; system API range
  declared per `capability.yaml`.
- Every real-robot session requires separate, explicit operator authorization.
