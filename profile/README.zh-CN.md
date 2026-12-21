# JCHENG Robotics

**简体中文** · [English](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.md)

我们用 ROS 2 研究机械臂抓放。当前平台是 PiPER X 固定工位，工具覆盖示教采集、轨迹回放和离线仿真。

> **开发冻结中 · 2026-12-21**<br>
> 生态候选版 [`0.4.0-rc.1`](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) 仅通过离线检查。[集成与实机验证](https://github.com/JCHENG-Robotics/.github/blob/main/releases/corrections/ecosystem-0.4.0-rc.1.correction.json)仍缺少原始记录和评审签署。生态尚无稳定版，未达到部署条件。

## PiPER X 托盘抓放

在[一次受监督的实机试验](https://github.com/JCHENG-Robotics/jcheng-system/tree/main/deploy/piper-cell/evidence/20261201_pick_place)中，机械臂把托盘放进了定位框。[重试时](https://github.com/JCHENG-Robotics/jcheng-system/tree/main/deploy/piper-cell/evidence/20261201_tray_retry_pick_place)，所有放置指令都返回了 `COMPLETED`，现场操作员却发现托盘并未入槽。

[![MuJoCo 仿真对照。左侧托盘一角碰到槽沿，右侧托盘对准槽口。](https://jerichocheng.github.io/media/projects/piper-tray/dock-poster.webp)](https://jerichocheng.github.io/evidence/tray-replays/#dock)

**MuJoCo 仿真** · 左侧托盘碰到槽沿，机械手保持夹持。右侧控制器根据间隙微调位置，待托盘触底后松手。[观看五段仿真回放](https://jerichocheng.github.io/evidence/tray-replays/)

## 从哪里开始

- **离线测试** · [固定工位脚本](https://github.com/JCHENG-Robotics/.github/blob/main/dev/piper-fixed-cell-offline.sh)检查设备和场景，运行模拟搬运任务，再用样例数据测试 [Benchmark](https://github.com/JCHENG-Robotics/jcheng-benchmark)。
- **数据复核** · [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) 独立发布后，Studio 主线支持[保存批次复核快照](https://github.com/JCHENG-Robotics/jcheng-studio/pull/86)，Learning 主线支持[追溯 LeRobot 导出帧的来源](https://github.com/JCHENG-Robotics/jcheng-learning/pull/83)。
- **运动控制** · [Interfaces](https://github.com/JCHENG-Robotics/jcheng-interfaces) 定义指令格式，[System](https://github.com/JCHENG-Robotics/jcheng-system) 负责校验、仲裁和执行。[单臂回放记录](https://github.com/JCHENG-Robotics/jcheng-studio/tree/main/evidence/20261216_piper_replay_v013_hardware_acceptance)展示了如何用总线反馈确认终点。
- **托盘对位** · [Simulation](https://github.com/JCHENG-Robotics/jcheng-simulation) 的[入槽对照实验](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/main/docs/GSH-C5-SEATING-REVIEW.md)比较了两种姿态反馈方案对放置结果的影响。

每次实机试验都需要操作员单独授权并现场监督。软件停止不能替代硬件急停。

[全部仓库](https://github.com/orgs/JCHENG-Robotics/repositories) · [ArmPi Ultra 冻结基线 v1.0.0](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/v1.0.0/evidence) · [系统架构](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md) · [路线图](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) · [变更记录](https://github.com/JCHENG-Robotics/.github/blob/main/CHANGELOG.md) · [贡献指南](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) · [报告安全问题](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)
