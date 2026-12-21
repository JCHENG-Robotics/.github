# JCHENG Robotics

**简体中文** · [English](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.md) · [研究方向](https://jerichocheng.github.io/research/) · [简历与联系](https://jerichocheng.github.io/cv/)<br>
[实机录像](#piper-x-实机抓放) · [仿真实验](#mujoco-入槽对照实验) · [生态如何运作](#生态如何运作) · [仓库导航](#仓库导航)

**机械臂到位了，托盘也入槽了吗？**

我是[程科玮（Jericho Cheng）](https://jerichocheng.github.io/about/)。JCHENG Robotics 是我创建的机器人操作研究项目。我基于 ROS 2 设计了系统架构，开发了 Studio 操作台，并集成了 PiPER X 运动控制。

## PiPER X 实机抓放

**实机录像** · [下载完整视频（34 秒，原速，静音 MP4）](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4)

[![PiPER X 实机侧拍。夹爪夹住托盘，抬起并移至黑色定位框上方，松开后撤离。](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-stages.webp)](https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-hardware.mp4)

<details>
<summary>展开观看抓取、搬运与松爪（2 倍速节选）</summary>

<p align="center"><img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/9c948b753ba184f5b8c25d6564db6c992d076da5/profile/assets/video/piper-x-tray-preview.webp" width="462" alt="实机录像第 10.5 至 31.5 秒，夹爪将托盘从桌面搬到定位框上后撤离。"></p>

</details>

*侧拍可见抓取、搬运和松爪，无法确认托盘底部是否完全入槽，也无法确定对应场次。*

2026 年 12 月 1 日，我用操作员提供的托盘位姿测试了开环放置。[一次受监督的试验](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_pick_place)中，托盘顺利入槽。[后续复测](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_tray_retry_pick_place)中，所有放置指令都返回了 `COMPLETED`，现场观察却发现托盘没有对准槽口。

我将**动作执行结果**与**托盘实际位置**分开记录，还[修正了工位到机械臂基座的坐标变换](https://github.com/JCHENG-Robotics/jcheng-system/pull/75)，并让[任务在动作未完成时停止](https://github.com/JCHENG-Robotics/jcheng-system/pull/88)。[查看工程案例](https://jerichocheng.github.io/projects/piper-x-manipulation/)

## MuJoCo 入槽对照实验

我在已有的位置与俯仰反馈基础上，加入了绕世界坐标系 X 轴的滚转反馈。在每档观测偏差下，两种控制器都测试[同一组 24 个抓取点沿 X 轴负向偏移的工况](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/evidence/20261208_gsh_c5_roll_review/negative-edge.json)。松爪前和夹爪撤离后，托盘都要接触槽底且位置对准，才算通过。

| X 轴观测偏差 | 基线 | 加入滚转反馈 |
| --- | ---: | ---: |
| 0 mm | 18/24 | **24/24** |
| +0.010 mm | 14/24 | **24/24** |

抓取点居中或沿 X 轴正向偏移时，两种控制器均通过全部工况。加入滚转反馈后，最接近 0.40 mm 横向误差上限的一例只剩 **0.013 mm** 余量。改善仅见于上述仿真条件，实机效果仍待验证。

[复现步骤与完整结果](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/docs/GSH-C5-SEATING-REVIEW.md) · [控制器与入槽判据](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/e0aa2a479d441507695a625bae31586ae3d8bfb1/scripts/gsh_c5.py#L361-L389)

<details>
<summary>另看五段 MuJoCo 仿真演示</summary>

[![MuJoCo 仿真对照。左侧托盘一角碰到槽沿，右侧托盘对准槽口。](https://jerichocheng.github.io/media/projects/piper-tray/dock-poster.webp)](https://jerichocheng.github.io/evidence/tray-replays/#dock)

这组演示中，左侧托盘一角卡在槽沿，右侧控制器根据托盘周围的间隙微调位置。[观看五段仿真回放](https://jerichocheng.github.io/evidence/tray-replays/)

</details>

**下一步研究** · 松爪后，相机能否识别搭在槽沿上的托盘？我计划让评审者在看不到运动指令返回值的情况下独立标注，再统计视觉系统将未入槽误判为成功的次数。[研究计划](https://jerichocheng.github.io/research/)

## 生态如何运作

**Devices** 描述设备能力，**Scenarios** 定义成功条件，**Perception** 估计物体位姿，**Applications** 编排任务步骤。在[这套架构](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md)中，Studio 和 Applications 通过网关提交请求，只有 **System** 能经由 `ExecuteMotion` 向机械臂下发指令。

```mermaid
flowchart TD
    A["Applications · 任务计划"] --> G["System · 网关"]
    S["Studio · 轨迹回放"] --> G
    G --> C["租约检查 · 安全校验 · 仲裁"]
    C -->|硬件桥下发指令| P["PiPER X"]
    P -.->|总线反馈| G
```

- **执行与评估** · [总线反馈](https://github.com/JCHENG-Robotics/jcheng-studio/tree/9afbffcc8592531225573ff5f09906bb7c967188/evidence/20261216_piper_replay_v013_hardware_acceptance)用于确认机械臂的最终位置。Benchmark 根据任务判据评估记录中的观测结果。[离线查看模拟搬运流程](https://github.com/JCHENG-Robotics/.github/blob/main/dev/piper-fixed-cell-offline.sh)
- **示教数据** · Studio 主线为每个批次保存[复核快照](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86)。Learning 将[导出的 LeRobot 数据逐帧映射回源记录](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83)，便于追溯每条训练样本。

实机试验需要逐次授权和现场监督。软件停止不能替代硬件急停。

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

**开发冻结中 · 2026 年 12 月 21 日**<br>
[Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) 为独立组件版本。生态候选版 [`0.4.0-rc.1`](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) 仅通过离线检查。[集成与实机验收](https://github.com/JCHENG-Robotics/.github/blob/main/releases/corrections/ecosystem-0.4.0-rc.1.owner-attestation-20261221.json)仍需原始记录及独立评审，部署暂缓。

[仓库职责边界](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-boundaries.md) · [ArmPi 基线证据](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/v1.0.0/evidence) · [路线图](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) · [变更记录](https://github.com/JCHENG-Robotics/.github/blob/main/CHANGELOG.md) · [贡献指南](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) · [报告安全问题](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)
