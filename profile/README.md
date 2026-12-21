# JCHENG Robotics

**English** · [简体中文](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.zh-CN.md)

We build ROS 2 tools to record demonstrations, replay arm trajectories and simulate pick-and-place tasks for a fixed PiPER X workcell.

> **Development freeze · 2026-12-21**<br>
> The [`0.4.0-rc.1` ecosystem candidate](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) passed offline checks only. [Integration and hardware verification](https://github.com/JCHENG-Robotics/.github/blob/main/releases/corrections/ecosystem-0.4.0-rc.1.correction.json) still lack primary records and reviewer sign-off. The ecosystem has no stable release and is not ready for deployment.

## Tray handling with PiPER X

In [one supervised hardware trial](https://github.com/JCHENG-Robotics/jcheng-system/tree/main/deploy/piper-cell/evidence/20261201_pick_place), the arm seated a tray in its fixture. [On a retry](https://github.com/JCHENG-Robotics/jcheng-system/tree/main/deploy/piper-cell/evidence/20261201_tray_retry_pick_place), every placement command returned `COMPLETED`, but the operator confirmed the tray was still out of alignment.

[![MuJoCo comparison. One tray corner catches on the rim on the left. The tray lines up with the opening on the right.](https://jerichocheng.github.io/media/projects/piper-tray/dock-poster.webp)](https://jerichocheng.github.io/en/evidence/tray-replays/#dock)

**MuJoCo simulation** · On the left, the hand keeps its grip when the tray hits the rim. On the right, the controller adjusts the tray’s position using the gap around it, then releases it on contact with the bottom. [Watch all five simulations](https://jerichocheng.github.io/en/evidence/tray-replays/)

## Where to start

- **Offline testing** · The [fixed-cell script](https://github.com/JCHENG-Robotics/.github/blob/main/dev/piper-fixed-cell-offline.sh) checks the device and scenario, runs a mock transfer and tests [Benchmark](https://github.com/JCHENG-Robotics/jcheng-benchmark) against sample trials.
- **Data review** · [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) was released independently. Subsequent updates let you [save batch review snapshots](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86) and [trace exported LeRobot frames back to source rows](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83).
- **Motion control** · [Interfaces](https://github.com/JCHENG-Robotics/jcheng-interfaces) defines the command format. [System](https://github.com/JCHENG-Robotics/jcheng-system) validates, arbitrates and executes commands. A [single-arm replay](https://github.com/JCHENG-Robotics/jcheng-studio/tree/main/evidence/20261216_piper_replay_v013_hardware_acceptance) shows how bus feedback confirmed the final position.
- **Tray alignment** · The [Simulation](https://github.com/JCHENG-Robotics/jcheng-simulation) repository includes a [seating study](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/main/docs/GSH-C5-SEATING-REVIEW.md) comparing placements with and without additional orientation feedback.

Each hardware session requires explicit operator authorization and on-site supervision. A software stop cannot replace a hardware emergency stop.

[All repositories](https://github.com/orgs/JCHENG-Robotics/repositories) · [Frozen ArmPi Ultra baseline v1.0.0](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/v1.0.0/evidence) · [Architecture](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md) · [Roadmap](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) · [Changelog](https://github.com/JCHENG-Robotics/.github/blob/main/CHANGELOG.md) · [Contributing](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) · [Report a vulnerability](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)
