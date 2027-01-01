# JCHENG Robotics

**English** · [简体中文](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.zh-CN.md) · [Demos](#hardware-demos) · [Design](#how-it-works) · [Capabilities](#capabilities) · [Repositories](#repository-guide)

**JCHENG Robotics is a modular ROS 2 ecosystem for perception, robot control and learning from demonstrations.** It separates planning, execution and evaluation so developers can test new sensors or planners with the same motion controls and success criteria.

Creator and architect · [Kewei (Jericho) Cheng](https://jerichocheng.github.io/en/about/) · [Research](https://jerichocheng.github.io/en/research/) · [CV & contact](https://jerichocheng.github.io/en/cv/)

> **Current Hardware Focus (2027-01-01):** Active development targets **AgileX NERO** and **PiPER X**. Other platforms (`ArmPi Ultra`, `Rokae AR5`, `LSLIDAR M10`) and legacy repos (`jcheng-manipulation`, `jcheng-mobile`) are **frozen / archived**.

## Hardware demos

<table>
  <tr>
    <th width="50%">PiPER-X<br>Cube stacking</th>
    <th width="50%">LabTray<br>Transparent tray placement</th>
  </tr>
  <tr>
    <td width="50%"><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-piper-x.mp4"><img width="100%" src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-piper-x.webp" alt="PiPER X puts a green cube on a red cube and withdraws the gripper."></a></td>
    <td width="50%"><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-labtray.mp4"><img width="100%" src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-labtray.webp" alt="The gripper lifts a transparent tray and lowers it into the B2 slot."></a></td>
  </tr>
  <tr>
    <td valign="top">PiPER X stacks green on red and leaves blue in place. Six separate checks record success, failure or uncertainty.</td>
    <td valign="top">Fixed-policy 4-slot run (A1–B2, 120 attempts): 112/120 pass, 114/115 descents field-seated, 0 FP (plus 2 voided camera faults).</td>
  </tr>
  <tr>
    <td align="center"><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-piper-x.mp4">25 s MP4</a> · <a href="https://github.com/JCHENG-Robotics/jcheng-research/tree/7fd82e3bd0530f3a9f8ad6961765956079302060/experiments/20261222-pyrua-piper-x">Experiment</a></td>
    <td align="center"><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-labtray.mp4">30 s MP4</a> · <a href="https://github.com/JCHENG-Robotics/jcheng-research/tree/bb957aa14b79dadef92e3d21b9469ecf0542b74b/experiments/20261225-pyrua-labtray">Experiment</a></td>
  </tr>
</table>

*Two research prototypes. Click a 2× preview to download the silent recording at original speed.*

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

## Capabilities

- **Perception and planning.** [Multi-camera perception](https://github.com/JCHENG-Robotics/jcheng-perception/blob/beae633f41a3a72b114544dfc710405c08fbf83d/ACCEPTANCE.md#L105-L106) aligns detections with depth and camera poses at capture time. The planner in Applications turns task recipes into execution steps.
- **Operator tools.** Studio supports demonstration capture, [supervised replay and software stop](https://github.com/JCHENG-Robotics/jcheng-studio/tree/9afbffcc8592531225573ff5f09906bb7c967188/evidence/20261216_piper_replay_v013_hardware_acceptance). Teleop translates operator input into bounded requests.
- **Data and learning.** Studio stores [batch reviews](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86). Learning [exports selected episodes](https://github.com/JCHENG-Robotics/jcheng-learning/blob/4e8420830d2f56a58cfbbbc169b6d2db3eb6eb75/docs/DATASET-QC.md), [traces LeRobot frames to their source](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83) and supports [offline SmolVLA training](https://github.com/JCHENG-Robotics/jcheng-learning/blob/4e8420830d2f56a58cfbbbc169b6d2db3eb6eb75/README.md).
- **Simulation and evaluation.** One [launcher](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/docs/MULTI_ROBOT.md) supports mock and Gazebo environments. MuJoCo models contact, and Benchmark compares recorded trials against the same criteria.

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
