# JCHENG Robotics

**简体中文** · [English](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.md) · [PyRUA](#pyrua-实机演示) · [生态设计](#生态如何运作) · [生态能力](#生态能力) · [仓库导航](#仓库导航)

**JCHENG Robotics 是一套基于 ROS 2 的模块化机器人生态，涵盖感知、控制与示教学习。** 系统将任务规划、实机执行和结果评测分开。更换传感器或尝试新的规划算法时，开发者可以沿用同一套运动控制和评测标准。

由[程科玮（Jericho Cheng）](https://jerichocheng.github.io/about/)创建并设计架构 · [研究方向](https://jerichocheng.github.io/research/) · [简历与联系](https://jerichocheng.github.io/cv/)

## PyRUA 实机演示

<table>
  <tr>
    <th width="50%">PyRUA-PiPER-X<br>彩色木块叠放</th>
    <th width="50%">PyRUA-LabTray<br>透明托盘入槽</th>
  </tr>
  <tr>
    <td width="50%"><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-piper-x.mp4"><img width="100%" src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-piper-x.webp" alt="PiPER X 把绿块叠到红块上，松爪后撤离。"></a></td>
    <td width="50%"><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-labtray.mp4"><img width="100%" src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-labtray.webp" alt="夹爪提起透明托盘，将其放入 B2 槽位。"></a></td>
  </tr>
  <tr>
    <td valign="top">PiPER X 将绿块叠在红块上，蓝块留在原位。另存的 6 条判定记录涵盖成功、失败和不确定三种结果。</td>
    <td valign="top">多视角引导托盘入槽。38 条记录含 35 次全程任务，B2 选定时段通过 21/21，A2 跨版本通过 8/14。</td>
  </tr>
  <tr>
    <td align="center"><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-piper-x.mp4">25 秒 MP4</a> · <a href="https://github.com/JCHENG-Robotics/jcheng-research/tree/7fd82e3bd0530f3a9f8ad6961765956079302060/experiments/20261222-pyrua-piper-x">实验记录</a></td>
    <td align="center"><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/7bbcf7a3f054d02da1447965eb080c2e3ae6e6f7/profile/assets/video/pyrua-labtray.mp4">30 秒 MP4</a> · <a href="https://github.com/JCHENG-Robotics/jcheng-research/tree/7fd82e3bd0530f3a9f8ad6961765956079302060/experiments/20261224-pyrua-labtray">实验记录</a></td>
  </tr>
</table>

*两项独立研究原型，动图为 2 倍速节选。点击预览可下载原速静音录像。*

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

## 生态能力

- **感知与规划。** [多相机感知](https://github.com/JCHENG-Robotics/jcheng-perception/blob/beae633f41a3a72b114544dfc710405c08fbf83d/ACCEPTANCE.md#L105-L106)按采集时间对齐检测结果、深度与相机位姿，Applications 将任务配方编排为执行计划。
- **操作与控制。** Studio 支持示教采集、[受监督的轨迹回放和软件停止](https://github.com/JCHENG-Robotics/jcheng-studio/tree/9afbffcc8592531225573ff5f09906bb7c967188/evidence/20261216_piper_replay_v013_hardware_acceptance)。Teleop 将操作员输入转为受限的运动请求。
- **数据与学习。** Studio 保存[批次复核结果](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86)。Learning 支持[选择性导出](https://github.com/JCHENG-Robotics/jcheng-learning/blob/4e8420830d2f56a58cfbbbc169b6d2db3eb6eb75/docs/DATASET-QC.md)、[逐帧追溯 LeRobot 样本来源](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83)和[离线训练 SmolVLA](https://github.com/JCHENG-Robotics/jcheng-learning/blob/4e8420830d2f56a58cfbbbc169b6d2db3eb6eb75/README.md)。
- **仿真与评测。** [同一套启动程序](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/docs/MULTI_ROBOT.md)支持模拟设备和 Gazebo 环境。MuJoCo 用于模拟接触过程，Benchmark 按统一判据比较试验记录。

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
