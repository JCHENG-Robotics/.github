# JCHENG Robotics

**English** · [简体中文](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.zh-CN.md) · [Research](https://jerichocheng.github.io/en/research/) · [CV & contact](https://jerichocheng.github.io/en/cv/)<br>
[Hardware](#piper-x-hardware) · [MuJoCo study](#mujoco-seating-study) · [System design](#how-the-ecosystem-works) · [Repositories](#repositories)

**The arm reached its target. Did the tray settle into the frame?**

I’m [Kewei (Jericho) Cheng](https://jerichocheng.github.io/en/about/), creator of JCHENG Robotics, an independent ROS 2 project on robotic manipulation. I designed the architecture, built the Studio operator console and integrated PiPER X motion control.

## PiPER X hardware

**Hardware recording** · [Download the full video (34 s, real time, silent MP4)](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4)

[![PiPER X on the workbench. The gripper closes on the tray, lifts it over the black fixture and withdraws after release.](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-stages.webp)](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4)

<details>
<summary>Watch the grasp, transfer and release at 2× speed</summary>

<p align="center"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-preview.webp" width="462" alt="Hardware footage from 10.5 to 31.5 seconds. The gripper moves the tray from the table to the fixture and withdraws."></p>

</details>

*The side view shows pickup and release. Full seating and the trial ID cannot be confirmed from this clip.*

On 1 December 2026, I tested open-loop placement with an operator-supplied tray pose. In [one supervised trial](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_pick_place), the tray seated in the frame. On a [later retry](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_tray_retry_pick_place), every placement command returned `COMPLETED`, yet the tray was misaligned.

I record **motion completion** and **observed placement** separately. I also [corrected the workcell-to-base transform](https://github.com/JCHENG-Robotics/jcheng-system/pull/75) and [made the task stop if a motion fails to complete](https://github.com/JCHENG-Robotics/jcheng-system/pull/88). [Read the engineering case](https://jerichocheng.github.io/en/projects/piper-x-manipulation/)

## MuJoCo seating study

I added roll feedback about the world X axis to a controller that already corrected position and pitch. At each observation bias, I compared both controllers on the [same 24 off-centre grasps](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/evidence/20261208_gsh_c5_roll_review/negative-edge.json) with negative X offsets. A pass required contact with the fixture floor and alignment before release and after withdrawal.

| X bias | Baseline | With roll feedback |
| --- | ---: | ---: |
| 0 mm | 18/24 | **24/24** |
| +0.010 mm | 14/24 | **24/24** |

For central and positive-X grasps, both controllers passed every case. The closest pass with roll feedback was just **0.013 mm** inside the 0.40 mm lateral limit. The gain is specific to the simulated conditions and remains untested on hardware.

[Reproduction guide and full results](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/docs/GSH-C5-SEATING-REVIEW.md) · [Controller and seating checks](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/scripts/gsh_c5.py#L361-L389)

<details>
<summary>Explore five separate MuJoCo demonstrations</summary>

[![MuJoCo comparison. One tray corner catches on the rim on the left. The tray lines up with the opening on the right.](https://jerichocheng.github.io/media/projects/piper-tray/dock-poster.webp)](https://jerichocheng.github.io/en/evidence/tray-replays/#dock)

In this illustration, a corner catches on the rim on the left. On the right, the controller uses the gap around the tray to adjust its position. [Watch the five simulations](https://jerichocheng.github.io/en/evidence/tray-replays/)

</details>

**Next question** · Can a camera detect a tray resting on the rim after release? I would count incorrect reports of successful placement using independent labels from reviewers who cannot see the motion status. [Research plan](https://jerichocheng.github.io/en/research/)

## How the ecosystem works

**Devices** describes the hardware and **Scenarios** defines success. **Applications** can plan a transfer using poses from **Perception**. In [this architecture](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md), Studio and Applications submit requests through the gateway. Only **System** can command the arm through `ExecuteMotion`.

```mermaid
flowchart TD
    A["Applications · Task plan"] --> G["System · Gateway"]
    S["Studio · Replay"] --> G
    G --> C["Lease · Safety · Arbitration"]
    C -->|Hardware bridge| P["PiPER X"]
    P -.->|Bus feedback| G
```

- **Execution and evaluation** · [Bus feedback](https://github.com/JCHENG-Robotics/jcheng-studio/tree/9afbffcc8592531225573ff5f09906bb7c967188/evidence/20261216_piper_replay_v013_hardware_acceptance) checks the arm’s final position. Benchmark scores recorded observations against task criteria. [Trace a mock transfer offline](https://github.com/JCHENG-Robotics/.github/blob/main/dev/piper-fixed-cell-offline.sh)
- **Demonstration data** · The main branch of Studio saves [review decisions](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86) for each batch. Learning [maps exported LeRobot frames to source rows](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83) so each training example can be traced back to the recording.

Hardware trials require separate authorization and on-site supervision. A software stop cannot replace a physical emergency stop.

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

**Development freeze · 21 December 2026**<br>
[Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) is a component release. The ecosystem candidate [`0.4.0-rc.1`](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) has passed offline checks only. [Integration and hardware acceptance](https://github.com/JCHENG-Robotics/.github/blob/main/releases/corrections/ecosystem-0.4.0-rc.1.owner-attestation-20261221.json) still require primary records and independent review. Deployment remains on hold.

[Repository boundaries](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-boundaries.md) · [ArmPi baseline evidence](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/v1.0.0/evidence) · [Roadmap](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) · [Changelog](https://github.com/JCHENG-Robotics/.github/blob/main/CHANGELOG.md) · [Contributing](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) · [Report a vulnerability](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)
