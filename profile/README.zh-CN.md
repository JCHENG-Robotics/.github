# JCHENG Robotics

**简体中文** · [English](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.md)<br>
[实机录像](#piper-x-托盘抓放) · [生态如何运作](#生态如何运作) · [仓库导航](#仓库导航) · [仿真对照](#mujoco-仿真对照)

JCHENG Robotics 基于 ROS 2 开发机械臂操作工具。我们在 PiPER X 固定工位上研究机器人的感知、抓放与示教学习。

## PiPER X 托盘抓放

**实机录像** · [下载完整视频（34 秒，原速，静音 MP4）](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4)

[![PiPER X 实机侧拍。夹爪夹住托盘，抬起并移至黑色定位框上方，松开后撤离。](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-stages.webp)](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4)

<details>
<summary>展开观看抓取、搬运与松爪（2 倍速节选）</summary>

<p align="center"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-preview.webp" width="462" alt="实机录像第 10.5 至 31.5 秒，夹爪将托盘从桌面搬到定位框上后撤离。"></p>

</details>

松爪后，托盘留在黑色定位框上。侧拍角度看不清底部是否完全入槽，录像对应的试验场次也未确认。

**2026-12-01 实机记录** · 在[一次受监督的试验](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_pick_place)中，操作员提供托盘位姿，机械臂完成了抓取、搬运、入框和松爪。[后续复测](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_tray_retry_pick_place)的放置指令均返回 `COMPLETED`，但操作员确认托盘未入槽。

> **开发冻结中 · 2026-12-21**<br>
> 生态候选版 [`0.4.0-rc.1`](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) 的[自动校验结果](https://github.com/JCHENG-Robotics/.github/blob/main/releases/corrections/ecosystem-0.4.0-rc.1.owner-attestation-20261221.json)仅确认离线检查通过。集成与实机验收仍缺原始记录和独立评审签署。生态尚无稳定版，未达到部署条件。

## 生态如何运作

以搬运托盘为例，**Devices** 描述机械臂和夹爪的能力，**Scenarios** 定义托盘怎样才算放好，**Applications** 将抓取、搬运和放置编排成计划。可以先用[固定工位脚本](https://github.com/JCHENG-Robotics/.github/blob/main/dev/piper-fixed-cell-offline.sh)离线跑一遍模拟任务。

**Interfaces** 定义各模块共用的消息和接口。**Perception** 提供物体的位姿估计，应用通过网关提交运动请求。在[获准的实机路径](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md)上，只有 **System** 能执行运动。指令经 `ExecuteMotion` 校验后，由硬件桥下发给机械臂。

```mermaid
flowchart TD
    A["Applications · 任务计划"] --> G["System · 网关"]
    S["Studio · 轨迹回放"] --> G
    G --> C["租约检查 · 安全校验 · 仲裁"]
    C -->|硬件桥下发指令| P["PiPER X"]
    P -.->|总线反馈| G
```

- **验证放置结果** · System 用[总线反馈](https://github.com/JCHENG-Robotics/jcheng-studio/tree/main/evidence/20261216_piper_replay_v013_hardware_acceptance)确认机械臂是否到位。托盘是否入槽还要单独观测。Benchmark 按场景定义的成功条件评测每次试验。
- **复用示教数据** · [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) 独立发布后，Studio 主线增加了[批次复核快照](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86)。Learning 读取快照，导出 LeRobot 数据时保留[每帧到源数据的映射](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83)。

每次实机试验都需要操作员单独授权并现场监督。软件停止不能替代硬件急停。

## 仓库导航

| 环节 | 仓库与职责 |
| --- | --- |
| **操作** | [jcheng-studio](https://github.com/JCHENG-Robotics/jcheng-studio) · 示教采集、回放与数据复核<br>[jcheng-applications](https://github.com/JCHENG-Robotics/jcheng-applications) · 任务配方、步骤编排与运行记录<br>[jcheng-teleop](https://github.com/JCHENG-Robotics/jcheng-teleop) · 将操作员输入转为受限的运动请求 |
| **建模** | [jcheng-devices](https://github.com/JCHENG-Robotics/jcheng-devices) · 设备型号、运动学与能力描述<br>[jcheng-scenarios](https://github.com/JCHENG-Robotics/jcheng-scenarios) · 场景、任务约束与成功判据<br>[jcheng-skills](https://github.com/JCHENG-Robotics/jcheng-skills) · 单个技能的输入、输出与完成条件 |
| **感知导航** | [jcheng-perception](https://github.com/JCHENG-Robotics/jcheng-perception) · 融合相机与深度数据，估计物体位姿<br>[jcheng-mobile](https://github.com/JCHENG-Robotics/jcheng-mobile) · 底盘定位、建图与导航请求 |
| **控制** | [jcheng-interfaces](https://github.com/JCHENG-Robotics/jcheng-interfaces) · ROS 2 消息、网关接口与数据格式<br>[jcheng-system](https://github.com/JCHENG-Robotics/jcheng-system) · 网关、控制租约、安全检查与实机执行 |
| **实验** | [jcheng-learning](https://github.com/JCHENG-Robotics/jcheng-learning) · 数据质检、LeRobot 导出与离线训练<br>[jcheng-simulation](https://github.com/JCHENG-Robotics/jcheng-simulation) · MuJoCo、Gazebo 与模拟设备环境<br>[jcheng-benchmark](https://github.com/JCHENG-Robotics/jcheng-benchmark) · 读取试验记录、计算指标并生成报告 |
| **工程** | [jcheng-ops](https://github.com/JCHENG-Robotics/jcheng-ops) · 服务监控、故障恢复与活动登记<br>[jcheng-agent-harness](https://github.com/JCHENG-Robotics/jcheng-agent-harness) · 离线校验工程任务与评审证据<br>[.github](https://github.com/JCHENG-Robotics/.github) · 组织规范、共享 CI 工作流与版本清单 |
| **研究** | [jcheng-research](https://github.com/JCHENG-Robotics/jcheng-research) · 技术调研、实验设计与分析报告<br>[jcheng-manipulation](https://github.com/JCHENG-Robotics/jcheng-manipulation) · ArmPi Ultra v1.0.0 冻结基线与实验记录 |

## MuJoCo 仿真对照

[![MuJoCo 仿真对照。左侧托盘一角碰到槽沿，右侧托盘对准槽口。](https://jerichocheng.github.io/media/projects/piper-tray/dock-poster.webp)](https://jerichocheng.github.io/evidence/tray-replays/#dock)

左侧托盘碰到槽沿，机械手保持夹持。右侧控制器根据间隙微调位置，待托盘触底后松手。[观看五段仿真回放](https://jerichocheng.github.io/evidence/tray-replays/) · [查看入槽对照实验](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/main/docs/GSH-C5-SEATING-REVIEW.md)

[分层架构](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md) · [仓库职责边界](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-boundaries.md) · [ArmPi 基线证据](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/v1.0.0/evidence) · [路线图](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) · [变更记录](https://github.com/JCHENG-Robotics/.github/blob/main/CHANGELOG.md) · [贡献指南](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) · [报告安全问题](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)
