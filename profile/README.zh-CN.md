# JCHENG Robotics

**简体中文** · [English](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.md) · [生态设计](#生态如何运作) · [能力与案例](#能力与案例) · [仓库导航](#仓库导航)

**JCHENG Robotics 是一套基于 ROS 2 的模块化机器人生态，涵盖感知、控制与示教学习。** 系统将任务规划、实机执行和结果评测分开。更换传感器或尝试新的规划算法时，开发者可以沿用同一套运动控制和评测标准。

由[程科玮（Jericho Cheng）](https://jerichocheng.github.io/about/)创建并设计架构 · [研究方向](https://jerichocheng.github.io/research/) · [简历与联系](https://jerichocheng.github.io/cv/)

<p align="center">
  <a href="https://github.com/JCHENG-Robotics/jcheng-manipulation/blob/v1.0.0/README.md"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/85881c8e416e37fb56a8472668189f392171696f/profile/assets/photos/armpi-first-grasp.jpg" alt="ArmPi Ultra 实机抓取木块" width="22.5%"></a>
  <a href="https://jerichocheng.github.io/datasets/#batch-review"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/85881c8e416e37fb56a8472668189f392171696f/profile/assets/photos/jcheng-studio-data-review.webp" alt="Studio 使用合成数据演示批次复核" width="45%"></a>
  <a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-preview.webp" alt="PiPER X 实机搬运托盘，2 倍速节选" width="28.6%"></a>
</p>

*ArmPi Ultra 实机抓取木块 · Studio 复核合成数据 · PiPER X 实机搬运托盘（2 倍速）*

## 生态如何运作

**定义任务。** 设备配置描述机器人能做什么，技能定义单个动作，场景规定任务怎样才算成功。各模块共用 Interfaces 仓库中的 ROS 2 消息和接口规范。

**统一运动入口。** 感知模块提供物体位姿，任务编排程序、Studio 操作台和遥操作工具提出运动请求。在标准执行路径中，只有 System 能下发指令。它检查控制权和运动限制，对并发请求进行仲裁，再通过硬件桥驱动机器人。

```mermaid
flowchart TD
    A["Applications · Teleop"] --> G["System · 网关"]
    S["Studio"] --> G
    S -->|示教数据| L["数据复核与学习"]
    G -->|校验后的指令| H["机器人"]
    H -.->|状态反馈| G
    G -->|运行记录| B["Benchmark · 评测"]
    M["Simulation · 仿真"] -->|离线记录| B
```

**独立评估结果。** 关节反馈能确认机械臂停在哪里，物体是否随之移动还需单独观察。Benchmark 根据任务判据对观测记录评分，并区分实机数据和仿真数据。

[分层架构与接口](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md) · [从选择设备到评测，查看一次离线模拟任务](https://github.com/JCHENG-Robotics/.github/blob/main/dev/piper-fixed-cell-offline.sh)

## 能力与案例

- **多相机感知。** 系统按采集时间对齐检测结果、深度和相机位姿。[一次双视角试验](https://github.com/JCHENG-Robotics/jcheng-perception/blob/beae633f41a3a72b114544dfc710405c08fbf83d/ACCEPTANCE.md#L105-L106)连续观测标记 60 秒，复测时深度数据流中断。
- **视觉抓取。** 在 [ArmPi Ultra](https://github.com/JCHENG-Robotics/jcheng-manipulation/blob/v1.0.0/README.md) 的 24 组实机配对试验中，修正低位抓取的目标偏差后，木块抓取成功次数从 12 次提高到 24 次。
- **实机控制。** 在[一次受监督的 PiPER X 试验](https://github.com/JCHENG-Robotics/jcheng-studio/tree/9afbffcc8592531225573ff5f09906bb7c967188/evidence/20261216_piper_replay_v013_hardware_acceptance)中，Studio 回放了 8 秒轨迹，通过总线反馈确认到位，并在另一次运动中测试了软件停止。
- **数据与学习。** Studio 保存[批次复核结果](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86)。Learning 支持[选择性导出](https://github.com/JCHENG-Robotics/jcheng-learning/blob/4e8420830d2f56a58cfbbbc169b6d2db3eb6eb75/docs/DATASET-QC.md)、[逐帧追溯 LeRobot 样本来源](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83)和[离线训练 SmolVLA](https://github.com/JCHENG-Robotics/jcheng-learning/blob/4e8420830d2f56a58cfbbbc169b6d2db3eb6eb75/README.md)。
- **机器人仿真。** [同一套启动程序](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/docs/MULTI_ROBOT.md)可读取三种机器人配置，构建模拟设备或 Gazebo 环境。[MuJoCo 回放](https://jerichocheng.github.io/evidence/tray-replays/)与[配对实验](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/docs/GSH-C5-SEATING-REVIEW.md)展示了接触过程和控制方法对放置结果的影响。
- **任务评估。** PiPER X [托盘抓放](https://jerichocheng.github.io/projects/piper-x-manipulation/)曾在[一次试验](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_pick_place)中成功入槽。[复测](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_tray_retry_pick_place)时指令全部完成，托盘却未入槽。[关键帧](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-stages.webp) · [34 秒实机录像](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4)（侧拍无法确认入槽或场次）。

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

实机试验需要逐次授权和现场监督。软件停止不能替代硬件急停。

**开发冻结中 · 2026 年 12 月 21 日**<br>
[Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) 为独立组件版本。生态候选版 [`0.4.0-rc.1`](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) 仅通过离线检查。[集成与实机验收](https://github.com/JCHENG-Robotics/.github/blob/main/releases/corrections/ecosystem-0.4.0-rc.1.owner-attestation-20261221.json)仍需原始记录及独立评审，部署暂缓。

[仓库职责边界](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-boundaries.md) · [ArmPi 基线证据](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/v1.0.0/evidence) · [路线图](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) · [变更记录](https://github.com/JCHENG-Robotics/.github/blob/main/CHANGELOG.md) · [贡献指南](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) · [报告安全问题](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)
