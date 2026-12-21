# JCHENG Robotics

**English** · [简体中文](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.zh-CN.md) · [Design](#how-it-works) · [Capabilities](#capabilities-in-practice) · [Repositories](#repository-guide)

**JCHENG Robotics is a modular ROS 2 ecosystem for perception, robot control and learning from demonstrations.** Its architecture separates how a task is planned, who can move the robot and how the outcome is measured. That lets developers test a new planner or sensor while keeping the same motion controls and evaluation criteria.

Creator and architect · [Kewei (Jericho) Cheng](https://jerichocheng.github.io/en/about/) · [Research](https://jerichocheng.github.io/en/research/) · [CV & contact](https://jerichocheng.github.io/en/cv/)

<p align="center">
  <a href="https://github.com/JCHENG-Robotics/jcheng-manipulation/blob/v1.0.0/README.md"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/85881c8e416e37fb56a8472668189f392171696f/profile/assets/photos/armpi-first-grasp.jpg" alt="ArmPi Ultra grasping a wooden cube" width="22.5%"></a>
  <a href="https://jerichocheng.github.io/en/datasets/#batch-review"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/85881c8e416e37fb56a8472668189f392171696f/profile/assets/photos/jcheng-studio-data-review.webp" alt="Studio reviewing a synthetic dataset" width="45%"></a>
  <a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-preview.webp" alt="PiPER X transferring a tray at 2× speed" width="28.6%"></a>
</p>

*ArmPi Ultra grasping a cube · Studio reviewing synthetic data · PiPER X transferring a tray (2×)*

## How it works

**Define the task.** Device profiles describe what each robot can do. Skills define individual actions, and scenarios specify the conditions for success. The Interfaces repository holds the shared ROS 2 messages and API schemas.

**Use one motion gateway.** Perception supplies object poses to planners. Applications, Studio and Teleop submit requests. On the standard execution path, System alone can command the robot. It checks control ownership and motion limits, then resolves competing requests before dispatch.

```mermaid
flowchart TD
    A["Applications · Teleop"] --> G["System · Gateway"]
    S["Studio"] --> G
    S -->|Demonstrations| L["Review · Learning"]
    G -->|Checked motion| H["Robot"]
    H -.->|Feedback| G
    G -->|Run logs| B["Benchmark"]
    M["Simulation"] -->|Offline traces| B
```

**Check the outcome.** Joint feedback tells us where the arm stopped. Checking whether an object moved requires another observation. Benchmark scores recorded observations against task criteria and identifies which data came from hardware or simulation.

[Architecture and interfaces](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md) · [Follow a mock task from device selection to scoring](https://github.com/JCHENG-Robotics/.github/blob/main/dev/piper-fixed-cell-offline.sh)

## Capabilities in practice

- **Multi-camera perception.** The system aligns detections, depth and camera poses by capture time. Two cameras tracked a tag for 60 seconds in [one run](https://github.com/JCHENG-Robotics/jcheng-perception/blob/beae633f41a3a72b114544dfc710405c08fbf83d/ACCEPTANCE.md#L105-L106). The wrist depth stream stalled during the repeat.
- **Visual manipulation.** On [ArmPi Ultra](https://github.com/JCHENG-Robotics/jcheng-manipulation/blob/v1.0.0/README.md), correcting the target at a low grasp pose raised cube grasp success from 12/24 to 24/24 in a paired hardware experiment.
- **Supervised control.** In [one PiPER X session](https://github.com/JCHENG-Robotics/jcheng-studio/tree/9afbffcc8592531225573ff5f09906bb7c967188/evidence/20261216_piper_replay_v013_hardware_acceptance), Studio replayed an eight-second trajectory with bus feedback and tested a software stop during a separate move.
- **Data and learning.** Studio records [batch reviews](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86). Learning [exports selected episodes](https://github.com/JCHENG-Robotics/jcheng-learning/blob/4e8420830d2f56a58cfbbbc169b6d2db3eb6eb75/docs/DATASET-QC.md), [maps LeRobot frames to source rows](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83) and supports [offline SmolVLA training](https://github.com/JCHENG-Robotics/jcheng-learning/blob/4e8420830d2f56a58cfbbbc169b6d2db3eb6eb75/README.md).
- **Robot simulation.** A [shared launcher](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/docs/MULTI_ROBOT.md) builds mock or Gazebo environments from three robot profiles. [MuJoCo replays](https://jerichocheng.github.io/en/evidence/tray-replays/) and [paired experiments](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/docs/GSH-C5-SEATING-REVIEW.md) explore grip, contact and feedback.
- **Task evaluation.** The PiPER X [tray study](https://jerichocheng.github.io/en/projects/piper-x-manipulation/) documents [one supervised placement](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_pick_place) and [a retry](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_tray_retry_pick_place) where all placement commands completed but the tray failed to seat. [Stills](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-stages.webp) · [34 s recording](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4). The side view cannot confirm seating or identify the trial.

## Repository guide

| Area | Repositories and responsibilities |
| --- | --- |
| **Inputs** | [jcheng-studio](https://github.com/JCHENG-Robotics/jcheng-studio) · Demonstration capture, replay and review<br>[jcheng-applications](https://github.com/JCHENG-Robotics/jcheng-applications) · Recipe validation, task planning and run logs<br>[jcheng-teleop](https://github.com/JCHENG-Robotics/jcheng-teleop) · Operator input and bounded teleoperation requests |
| **Models** | [jcheng-devices](https://github.com/JCHENG-Robotics/jcheng-devices) · Device profiles, kinematics and capabilities<br>[jcheng-scenarios](https://github.com/JCHENG-Robotics/jcheng-scenarios) · Task constraints and success criteria<br>[jcheng-skills](https://github.com/JCHENG-Robotics/jcheng-skills) · Skill inputs, outputs and completion conditions |
| **Vision and maps** | [jcheng-perception](https://github.com/JCHENG-Robotics/jcheng-perception) · Object pose estimation from images and depth<br>[jcheng-mobile](https://github.com/JCHENG-Robotics/jcheng-mobile) · Localization, mapping and navigation requests |
| **Control** | [jcheng-interfaces](https://github.com/JCHENG-Robotics/jcheng-interfaces) · ROS 2 messages, gateway APIs and data formats<br>[jcheng-system](https://github.com/JCHENG-Robotics/jcheng-system) · Gateway, leases, safety checks and hardware execution |
| **Experiments** | [jcheng-learning](https://github.com/JCHENG-Robotics/jcheng-learning) · Dataset checks, LeRobot export and offline training<br>[jcheng-simulation](https://github.com/JCHENG-Robotics/jcheng-simulation) · MuJoCo, Gazebo and mock environments<br>[jcheng-benchmark](https://github.com/JCHENG-Robotics/jcheng-benchmark) · Trial scoring and reports |
| **Tools** | [jcheng-ops](https://github.com/JCHENG-Robotics/jcheng-ops) · Service monitoring, recovery and activity tracking<br>[jcheng-agent-harness](https://github.com/JCHENG-Robotics/jcheng-agent-harness) · Offline checks for engineering tasks and review evidence<br>[.github](https://github.com/JCHENG-Robotics/.github) · Policies, shared CI workflows and release manifests |
| **Research** | [jcheng-research](https://github.com/JCHENG-Robotics/jcheng-research) · Research reports and experiment design<br>[jcheng-manipulation](https://github.com/JCHENG-Robotics/jcheng-manipulation) · Frozen ArmPi Ultra v1.0.0 baseline and experiment records |

Hardware trials require individual authorization and on-site supervision. A software stop cannot replace a hardware emergency stop.

**Development freeze · 21 December 2026**<br>
[Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) is a component release. The ecosystem candidate [`0.4.0-rc.1`](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) has passed offline checks only. [Integration and hardware acceptance](https://github.com/JCHENG-Robotics/.github/blob/main/releases/corrections/ecosystem-0.4.0-rc.1.owner-attestation-20261221.json) still require primary records and independent review. Deployment remains on hold.

[Repository boundaries](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-boundaries.md) · [ArmPi baseline evidence](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/v1.0.0/evidence) · [Roadmap](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) · [Changelog](https://github.com/JCHENG-Robotics/.github/blob/main/CHANGELOG.md) · [Contributing](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) · [Report a vulnerability](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)
