# JCHENG Robotics

**English** · [简体中文](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.zh-CN.md)<br>
[Workflow](#how-it-works) · [Repositories](#repositories) · [Tray demo](#tray-handling-with-piper-x)

JCHENG Robotics builds ROS 2 tools for robot manipulation. We use a fixed PiPER X workcell to study perception, pick-and-place tasks and learning from demonstrations.

> **Development freeze · 2026-12-21**<br>
> The [`0.4.0-rc.1` ecosystem candidate](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) passed offline checks only. [Integration and hardware verification](https://github.com/JCHENG-Robotics/.github/blob/main/releases/corrections/ecosystem-0.4.0-rc.1.correction.json) still lack primary records and reviewer sign-off. The ecosystem has no stable release and is not ready for deployment.

## How it works

For a tray transfer, **Devices** describes what the arm and gripper can do, **Scenarios** defines a successful placement, and **Applications** plans the grasp, transfer and release. The [fixed-cell script](https://github.com/JCHENG-Robotics/.github/blob/main/dev/piper-fixed-cell-offline.sh) runs a mock transfer offline.

**Interfaces** defines shared messages and APIs. **Perception** estimates object poses, and applications submit motion requests through the gateway. In the [approved hardware path](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md), only **System** can execute motion. It routes commands through `ExecuteMotion` and the hardware bridge.

```mermaid
flowchart TD
    A["Applications · Task plan"] --> G["System · Gateway"]
    S["Studio · Replay"] --> G
    G --> C["Lease · Safety · Arbitration"]
    C -->|Hardware bridge| P["PiPER X"]
    P -.->|Bus feedback| G
```

- **Verifying placement** · System uses [bus feedback](https://github.com/JCHENG-Robotics/jcheng-studio/tree/main/evidence/20261216_piper_replay_v013_hardware_acceptance) to confirm the arm’s final position. Seating requires a separate observation. Benchmark scores the recorded trials against the scenario criteria.
- **Reusing demonstrations** · After the independent [Studio v1.0.0 release](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0), Studio added [batch review snapshots](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86) on its main branch. Learning reads the snapshots and [maps each exported LeRobot frame to its source row](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83).

Each hardware session requires explicit operator authorization and on-site supervision. A software stop cannot replace a hardware emergency stop.

## Repositories

| Area | Repositories and responsibilities |
| --- | --- |
| **Inputs** | [jcheng-studio](https://github.com/JCHENG-Robotics/jcheng-studio) · Demonstration capture, replay and review<br>[jcheng-applications](https://github.com/JCHENG-Robotics/jcheng-applications) · Recipe validation, task planning and run logs<br>[jcheng-teleop](https://github.com/JCHENG-Robotics/jcheng-teleop) · Operator input and bounded teleoperation requests |
| **Models** | [jcheng-devices](https://github.com/JCHENG-Robotics/jcheng-devices) · Device profiles, kinematics and capabilities<br>[jcheng-scenarios](https://github.com/JCHENG-Robotics/jcheng-scenarios) · Task constraints and success criteria<br>[jcheng-skills](https://github.com/JCHENG-Robotics/jcheng-skills) · Skill inputs, outputs and completion conditions |
| **Vision and maps** | [jcheng-perception](https://github.com/JCHENG-Robotics/jcheng-perception) · Object pose estimation from images and depth<br>[jcheng-mobile](https://github.com/JCHENG-Robotics/jcheng-mobile) · Localization, mapping and navigation requests |
| **Control** | [jcheng-interfaces](https://github.com/JCHENG-Robotics/jcheng-interfaces) · ROS 2 messages, gateway APIs and data formats<br>[jcheng-system](https://github.com/JCHENG-Robotics/jcheng-system) · Gateway, leases, safety checks and hardware execution |
| **Experiments** | [jcheng-learning](https://github.com/JCHENG-Robotics/jcheng-learning) · Dataset checks, LeRobot export and offline training<br>[jcheng-simulation](https://github.com/JCHENG-Robotics/jcheng-simulation) · MuJoCo, Gazebo and mock environments<br>[jcheng-benchmark](https://github.com/JCHENG-Robotics/jcheng-benchmark) · Trial scoring and reports |
| **Tools** | [jcheng-ops](https://github.com/JCHENG-Robotics/jcheng-ops) · Service monitoring, recovery and activity tracking<br>[jcheng-agent-harness](https://github.com/JCHENG-Robotics/jcheng-agent-harness) · Offline checks for engineering tasks and review evidence<br>[.github](https://github.com/JCHENG-Robotics/.github) · Policies, shared CI workflows and release manifests |
| **Research** | [jcheng-research](https://github.com/JCHENG-Robotics/jcheng-research) · Research reports and experiment design<br>[jcheng-manipulation](https://github.com/JCHENG-Robotics/jcheng-manipulation) · Frozen ArmPi Ultra v1.0.0 baseline and experiment records |

## Tray handling with PiPER X

In [one supervised hardware trial](https://github.com/JCHENG-Robotics/jcheng-system/tree/main/deploy/piper-cell/evidence/20261201_pick_place), the arm seated a tray in its fixture. [On a retry](https://github.com/JCHENG-Robotics/jcheng-system/tree/main/deploy/piper-cell/evidence/20261201_tray_retry_pick_place), every placement command returned `COMPLETED`, but the operator confirmed the tray was still out of alignment.

[![MuJoCo comparison. One tray corner catches on the rim on the left. The tray lines up with the opening on the right.](https://jerichocheng.github.io/media/projects/piper-tray/dock-poster.webp)](https://jerichocheng.github.io/en/evidence/tray-replays/#dock)

**MuJoCo simulation** · On the left, the hand keeps its grip when the tray hits the rim. On the right, the controller adjusts the tray’s position using the gap around it, then releases it on contact with the bottom. [Watch all five simulations](https://jerichocheng.github.io/en/evidence/tray-replays/) · [Read the seating study](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/main/docs/GSH-C5-SEATING-REVIEW.md)

[Architecture layers](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md) · [Repository boundaries](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-boundaries.md) · [ArmPi baseline evidence](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/v1.0.0/evidence) · [Roadmap](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) · [Changelog](https://github.com/JCHENG-Robotics/.github/blob/main/CHANGELOG.md) · [Contributing](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) · [Report a vulnerability](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)
