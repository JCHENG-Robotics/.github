# JCHENG Robotics

**简体中文** | [English](https://github.com/JCHENG-Robotics/.github/blob/main/profile/README.md)

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/banner-zh-light.svg#gh-light-mode-only" alt="JCHENG Robotics — 可测量的运动，有边界的权限" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/banner-zh-dark.svg#gh-dark-mode-only" alt="JCHENG Robotics — 可测量的运动，有边界的权限" width="100%">
</p>

**可复现、受安全边界约束的机器人操作。**  
一个以实测运动、明确契约与可审计证据为核心的工程组织 —— 从冻结的五自由度基线，走向固定单元 PiPER X 平台。

**状态数据：** 2026-12-19 · **生态候选版本：** `0.4.0-rc.1`（发布候选；无稳定版） · **冻结基线：** `jcheng-manipulation v1.0.0` · **部署：** 未就绪<br>
**从这里开始：** [当前状态](#当前状态) · [生态架构](#生态架构) · [实验证据](#实验证据) · [数采数据](#数采数据) · [路线图](#研发路线图) · [开发者资源](#开发者资源)

---

## 项目概览

JCHENG Robotics 构建的机器人操作系统，要求每一项结论都能追溯到证据。工作始于低成本五自由度 ArmPi Ultra 上的一项长期个人发展项目，现已发展为一个独立版本化的生态：契约、特权运行时、能力模块、操作工具、仿真、基准与治理。

两条规则始终未变：

1. **每个结论都可追溯。** 结果附有命令、日志、数据或机器可读报告；未测量的量会明确标注。
2. **每个实机运动都经过同一道边界。** 运动意图先经过校验与仲裁，之后才允许发布硬件命令；任何模块都不会获得第二条通往执行器的路径。

| 这是 | 这不是 |
|---|---|
| 一个研究级工程作品集，以及可运行的离线 / Mock 生态 | 经过认证的安全系统、生产部署或通用机器人平台 |
| 一个冻结基线，以及单台 ArmPi Ultra 上范围明确的硬件证据 | 总体可靠性结论，或可迁移到 PiPER X / AR5 的证据 |
| 一个契约与证据等级明确的离线优先生态 | 已完成的 v1.0 生态：基线 1 已作为离线集成基线完成，但没有 v1.0 发布，部署未就绪 |

## 工程要点

| | |
|---|---|
| **获准的运动权威。** 在生态运动路径上，`jcheng-system` 拥有租约、安全否决、仲裁、执行与唯一的硬件发布者。MoveIt 只规划，仲裁器负责执行。 | **契约优先。** Interfaces v0.9.0 纳入已接受的技能消费数据契约。ArmPi 部署仍使用签名 v0.2.0。 |
| **先证据，后结论。** 基线同时报告未通过的 6 mm 误差预算门限，以及 3.080 mm 的实测放置均值 —— 后者是另一个统计量，不是通过。 | **实测，而非假设。** 14 位姿手眼标定（2.94 mm / 0.39°）、0.449 mm RMS 重复性、1.117 mm 回差、总线确认的运动。 |
| **平台转向。** ArmPi Ultra 于 2026-11-28 冻结。后继平台是固定单元 PiPER X；2026-12-02 受监督证据包括一次单次抓放通过、一次托盘重试失败、10/10 次悬停重复、一次干净的 `JOINT_STEP`、五次 `SERVO` 会话与一次双视角融合伺服运行；2026-12-03 增加可选的网关内 20 Hz 伺服流（离线，19 项测试）与腕部 j4 运动学扩展；AR5 已完成只读 xCore 探测与可选 RT 后端，但仍需通过六项身份事实门禁；移动化推迟。 | **默认离线。** 设备、场景、仿真、学习、基准与调研只做声明或测量，从不执行。 |

## 主线进展（2026-12-19）

[Scenarios #17](https://github.com/JCHENG-Robotics/jcheng-scenarios/pull/17) 已合并 `fixed_cell_transfer` 0.1.0 草案的进度文档与验收报告。12 月 17 日离线目录门禁记录四个登记场景（三个已准入、一个草案）、24 个 profile、零错误。站点标识仍待确认，场景参数与阈值仍待验证。

## 主线进展（2026-12-17）

- **Studio 组件发布。** [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) 已于 2026-12-17 从指向 `fef50a69` 的附注标签发布，生态候选清单也固定该提交。ST-15、ST-16、ST-22 在 Studio 侧离线与 Mock 验证范围内关闭。该版本的 Studio 实机证据为 12 月 16 日的单臂受监督回放。生态部署仍未就绪。
- **0.4.0-rc.1 候选清单。** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75)、[#76](https://github.com/JCHENG-Robotics/.github/pull/76) 与 [#77](https://github.com/JCHENG-Robotics/.github/pull/77) 记录 [`releases/ecosystem-0.4.0-rc.1.json`](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json)：渠道 `release-candidate`，8 个仓库条目绑定已合并默认分支提交，接口 v0.9.0。汇总声明候选范围的离线、集成与硬件验证，但每个条目均为 `partially_verified`，`deployment_readiness: not_ready`（`jcheng-interfaces`: `not_applicable`）。没有稳定发布、标签或 GitHub Release；复审签署仍待完成。
- **PiPER 固定单元离线入口（E08）。** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75) 增加仅 mock 的离线验收入口：校验候选 SHA、契约哈希与模式后离线运行 Devices、Scenarios、Applications 与 Benchmark。
- **E09 现场准入、E10 停止测试与 E11 正式批次。** [.github #76](https://github.com/JCHENG-Robotics/.github/pull/76) 记录现场准入（机械臂 H-V1.2-1 / S-V1.9-1，DexHand 固件 27143；手眼 1.1 mm / 0.23 deg、D435i 基座外参、桌面平面 RMS 2.05 mm）。[.github #77](https://github.com/JCHENG-Robotics/.github/pull/77) 将 E10（停止测试：N=10，`ui_to_physical_stop` 最大 30.66 ms / p95 29.81 ms，界限 100 ms，停止后位移 <=0.03 deg）与 E11（正式批次：10/10 slot->tape，edge_only/slipped/unknown/safety_abort 为 0，DexHand 相机第二视角）绑定到候选。两者均为受监督单次会话 L5 现场结果：容差为临时值，settle 覆盖 0.8 deg，接触力 0 N（2.5 N 接触闭环不可用），无独立计量参考，且无经认证的急停/抱闸/自碰撞模型。DexHand021 S-T 不属于 0.9.0 网关契约，通过现场 CAN FD 桥驱动。Studio 离线完整检查在候选提交 `fef50a69` 上通过。

部署仍为 **未就绪**，无稳定生态版本，契约固定版本与 2026-12-11 相同。

## 主线进展（2026-12-16）

- **Studio v0.13.0 与受监督回放。** [Studio v0.13.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v0.13.0) 已于 2026-12-16 发布。首次预检失败后，[Studio #81](https://github.com/JCHENG-Robotics/jcheng-studio/pull/81) 在 v0.9.0 网关上记录了一次 PiPER X 单从臂受监督会话。一次 8 秒回放完成并经总线确认，另一次运行由软件停止中止。物理急停、夹爪或负载及 UNKNOWN 恢复仍待验证，生态生产部署仍未就绪。
- **独立台架工作站。** [Studio #69](https://github.com/JCHENG-Robotics/jcheng-studio/pull/69) 记录了 12 月 14 日单台 PiPER X 与 DexHand021 S 的臂手联动。本机运动路径仍待生态运动权限审查。[Studio #71](https://github.com/JCHENG-Robotics/jcheng-studio/pull/71) 记录了手动反馈恢复及自动恢复补丁的离线测试。
- **PiPER 数据离线复核。** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) 记录了在同一平台离线重导 179 个历史片段，保留 115,989 行源数据，找回 4,345 行。正式训练准入仍待独立评审、标定绑定和动作确认。
- **Studio 局域网工作台说明更新。** [.github #72](https://github.com/JCHENG-Robotics/.github/pull/72) 记录 [Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) 与 [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) 为基于浏览器的设备、采集与评审工作台，并纳入 Thor 评审桥接；设备权限仍由 Studio 网关控制，[Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) 已在历史打包分支移除桌面包入口。实验验证未发出物理运动、新录制、转换或评审写入；该次局域网实验未验证物理回放或部署。
- **主页、质检与 OCM 证据同步。** [.github #68](https://github.com/JCHENG-Robotics/.github/pull/68) 将主页与离线数据集质检以及 [RGB-D 余量压力测试与夹具深度诊断](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md)对齐：520 组离线回放组合，标记此前全部 13 个余量超限案例，40 张干净帧通过。C5 仍受阻；实机相机标定与插入待验证。
- **系统 HTTP holder 绑定。** [System #168](https://github.com/JCHENG-Robotics/jcheng-system/pull/168) 在校验前从 `lease_id` 绑定缺失的 HTTP 运动 `holder`，与 DDS 运行时节点及 v0.9 `MotionCommand` schema 一致；显式不匹配仍返回 `NOT_LEASE_HOLDER`。System 仓库测试为离线验证，完整套件 **699 passed**（2026-12-16），仓库门禁 OK，`LOCK OK`。上文另列 Studio 单从臂受监督实机验收。
- **学习数据集来源与 session 映射。** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) 保留选中的 LeRobot 源行、精确视频 PTS、时序与变换历史，拒绝复制的总线证据，并使状态派生记录对训练保持未验证。[Learning #79](https://github.com/JCHENG-Robotics/jcheng-learning/pull/79) 要求固定的 PiPER session 映射（`jcheng.piper.session-mapping.v1`）并校验其谱系。仅离线；仓库门禁 **477 passed, 16 skipped**；不作物理时序、导出或训练批准声明。
- **仿真记录。** [Simulation #49](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/49) 将已合并的 RGB-D 夹具诊断记录进五件套文档；仓库门禁 **272 passed, 9 skipped**。仅离线 MuJoCo；C5 仍受阻。

部署仍为 **未就绪**，无稳定生态版本；契约固定版本与 2026-12-11 相同。

## Studio 局域网工作台（2026-12-13）

[Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) 和 [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) 将[局域网浏览器工作台](https://github.com/JCHENG-Robotics/jcheng-studio/blob/f463704578485779e91a0fb7b041d8070e1ab3ac/docs/LAN_WORKBENCH.md)合入主线，统一设备、采集及评审入口，并纳入 Thor 评审桥接。设备权限仍由网关控制。[#64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) 已在历史打包分支移除桌面包入口。

## Studio 分支验证（2026-12-12）

[Studio #63](https://github.com/JCHENG-Robotics/jcheng-studio/pull/63) 于 2026-12-12 合并到 `codex/studio-unified-current`。12 月 12 日的固定提交包含 [Ubuntu 24.04 桌面启动器、仅回环访问的用户服务和 `jcheng` .deb 构建器](https://github.com/JCHENG-Robotics/jcheng-studio/tree/cb38bf2626f8f794fcf68151e183f8e410b9ab80/desktop)。该软件包未公开发布，[Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) 于 12 月 13 日移除了打包入口。

## 主线进展（2026-12-11）

- **Studio 采集与评审。** [Studio #61](https://github.com/JCHENG-Robotics/jcheng-studio/pull/61)整合 Titan AGX 和 DexHand S‑T 工作区与采集、评审工作台。新增工作流已有 Mock 和离线证据，实机会话与物理回放仍待验收。
- **功能成熟度策略（advisory）。** [.github #69](https://github.com/JCHENG-Robotics/.github/pull/69) 增加功能级成熟度策略、v1 注册表 schema，以及 17 个仓库、20 项功能的注册表。八项离线能力以绑定版本的所有者批准与 ESS-G2 复审通过记录（无复审 `evidence_ref`）为 `stable`；三项 `beta`、八项 `experimental`、一项未开始。生成的[能力概览](CAPABILITY-PROFILE.md)将其分为 Stable Core、Active Development 与 Research Frontier。这些是按功能的 advisory 记录 —— 不是独立验证、仓库验收或部署授权。
- **只读审计器。** [Ops #85](https://github.com/JCHENG-Robotics/jcheng-ops/pull/85) 增加 `engineering maturity inventory|verify|render`；2026-12-11 本地运行在 17 个注册表上报告 0 错误、0 警告。CI 以 `continue-on-error` 运行，因此不能强制或阻塞验收。
- **研究与主页。** 研究 [#53](https://github.com/JCHENG-Robotics/jcheng-research/pull/53)、[#54](https://github.com/JCHENG-Robotics/jcheng-research/pull/54) 与 [#58](https://github.com/JCHENG-Robotics/jcheng-research/pull/58) 增加离线/仿真草稿记录，没有已验收结论；[#70](https://github.com/JCHENG-Robotics/.github/pull/70) 展示当前 Studio 数据审查工作台（合成示例数据）。

## 主线进展（2026-12-10）

- **OCM 离线证据。** [RGB-D 余量压力测试与夹具深度诊断](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md)已于 2026-12-10 随 [#45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45) 进入 Simulation 主线。离线诊断覆盖 520 组回放，标记此前全部 13 个超出余量的案例，40 张干净帧均通过。C5 仍受阻，实机相机标定与插入待验证。

- **离线数据集质检。** [Learning #76](https://github.com/JCHENG-Robotics/jcheng-learning/pull/76) 增加可复现的原生数据集质量门禁：`jcheng-dataset qc plan|decide` 记录 episode 审查，LeRobot 导出器只接受经批准的决策（`--qc-selection`）。仅为离线工具；未为训练重新导出数据集，也未改变任何策略结果。
- **契约状态。** 接口 v0.9.0 作为当前数据契约固定版本，在 System、Studio、Applications、Teleop 与 Skills 中一致记录；Mobile 保持 v0.8.0，Learning 保持 v0.5.0，Devices、Scenarios 与 Simulation 保持 v0.3.0。ArmPi 签名部署契约仍为 v0.2.0。
- **记录而非结果。** Ops 于 2026-12-09 发布 OCM 回归/C5 孔径与夹具深度回放的 activity 记录。这些是证据记录，不是新的实机结果；部署仍未就绪。

## 主线进展（2026-12-08）

- **PiPER X 仿真。** [KIC G1.2](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/28) 增加离线图像溯源与 Studio 诊断。[GSH seating study](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/43) 记录特定模型的入座结果。独立的 [OCM C5 geometry audit](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/44) 中，冻结的悬空接近用例仍未通过 C5。[Isaac Sim diagnosis](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/22) 仍受阻。
- **数据与工具。** [Learning audit](https://github.com/JCHENG-Robotics/jcheng-learning/pull/73) 追溯到历史图像去重中移除的 586 帧。[KIC benchmarks](https://github.com/JCHENG-Robotics/jcheng-benchmark/pull/26) 的录制数据溯源和合成求解检查通过。[Studio viewer](https://github.com/JCHENG-Robotics/jcheng-studio/pull/54) 可读取离线诊断导出。
- **验收。** [retention preregistration](https://github.com/JCHENG-Robotics/jcheng-research/pull/49) 和 [MVE2 precollection](https://github.com/JCHENG-Robotics/jcheng-research/pull/52) 属于试次准备，正式托盘盲测仍缺少可评分试次。实机标定与生态部署尚未验证。

## 主线进展（2026-12-07）

技能消费数据契约 v1 已获接受，接口 [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0) 已打附注标签（0dc7f73，sha256:e2688e93…）。System、Studio、Applications、Teleop 和 Skills 主线已固定到该版本。Mobile 的 [#13](https://github.com/JCHENG-Robotics/jcheng-mobile/pull/13) 仅改动变更日志，清单仍固定为 v0.8.0（intent_source）。Learning 保持 v0.5.0，Devices、Scenarios 和 Simulation 保持 v0.3.0，Perception 保持豁免。ArmPi 仍使用签名部署契约 v0.2.0。

[OCU 第一代报告](https://github.com/JCHENG-Robotics/.github/blob/main/docs/programs/OCU-20261206-G1.md)记录离线证据及其限制。[DTC 报告](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/3940049/docs/DTC-20261206-G1-REPORT.md)记录 MuJoCo 结果与 Isaac Sim 启动阻塞。[托盘盲测报告](https://github.com/JCHENG-Robotics/jcheng-research/blob/bf48214/experiments/20261207-piper-tray-acceptance/result.md)暂无可评分的正式盲测试次。Skills 主线为未打标签的离线 v0.2.0 候选版。截至 2026-12-07 同步，生态候选版 0.3.0-rc.1 仍为部分验证，部署未就绪。

## 当前状态

> **验证按平台限定。** ArmPi 的结果不会迁移到 PiPER X 或 AR5。`硬件已验证` 指指定范围在指定平台上通过 —— 不代表仓库或整个生态已可部署。

| 领域 | 状态 | 证据 / 下一步 |
|---|---|---|
| **冻结基线** | **Frozen** —— `jcheng-manipulation v1.0.0` @ `b3411e4`；MIT；基线完整 G8 记录于 2026-11-23 | 单台 ArmPi Ultra 上的范围限定 L5 硬件证据；平台整体从未做过端到端验证。[证据](#实验证据) |
| **平台** | **ArmPi Ultra：Frozen**（2026-11-28）· **PiPER X：P2 只读 + 受监督 P3 证据** · **AR5：只读 xCore 探测 / 身份门禁** | 一次单次抓放通过、一次托盘重试未坐入；10/10 次悬停重复、干净的 3.0 s `JOINT_STEP`、租约丢失保持与深度目标 dry run 已记录；五次 `SERVO` 会话（10 Hz 下 11/11 或 6/6 个 setpoint）与一次双视角融合运行（100/100，5 Hz，稳定 0.84 mm / 0.16 deg）为单次证据；2026-12-03 增加可选的网关内 20 Hz 伺服流（离线，19 项测试）与腕部 j4 运动学扩展；停止时延、坐入验证、流式与重复性未测量。[平台转向](https://github.com/JCHENG-Robotics/.github/blob/main/docs/platform-transition.md) |
| **生态基线 1** | **离线集成：COMPLETE**（记录 #40 已合并） | `BASELINE 1 COMPLETE: YES` · `DEPLOYMENT READY: NO`。[记录](https://github.com/JCHENG-Robotics/.github/blob/main/docs/baseline1/README.md) |
| **生态发布** | 候选 `0.4.0-rc.1`，8 个仓库条目均为部分验证 | 生态稳定发布与部署仍待完成。[候选清单](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) |
| **契约** | Interfaces [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0)；System、Studio、Applications、Teleop 和 Skills 主线已固定。Mobile v0.8.0；Learning v0.5.0；Devices、Scenarios 与 Simulation v0.3.0。 | ArmPi 保持签名契约 v0.2.0；Perception 保持豁免；契约 CI 通过。 |
| **运行时** | `jcheng-system 0.3.0` —— ArmPi M4/M5.2/S13/S17 已验证；PiPER P2 只读与受监督 P3 证据（含 2026-12-17 现场 E10 停止测试与 E11 正式批次）；2026-12-02 代际租约、CAN 健康、观察掩码、补料与可选 ROKAE RT 后端；2026-12-03 ROS-free 20 Hz `ServoStream` 核心与可选网关内宿主；R3 与 20 Hz 流均仅离线 | 既有的单次/重复性证据加单次会话 E10/E11 现场结果；无 20 Hz 硬件流运行；无生产部署。[系统仓](https://github.com/JCHENG-Robotics/jcheng-system) |
| **能力** | 感知、移动、学习、遥操作、设备、场景、仿真、操作台、任务编排 —— **实验性** | 每个仓库的最强证据见[能力矩阵](#核心能力)。 |
| **部署** | **未就绪** —— E10/E11 为单次会话受监督现场结果，容差为临时值且无独立计量参考；无多次会话重复性或生产验收，底盘桥与基于证书的 DDS 权威亦缺失 | 这不是生产系统。 |
| **安全** | **未认证。** 无急停、抱闸、独立编码器、力矩感知或自碰撞模型 | 软件停止是保持 / 零指令，不是安全等级停止。 |

**状态词表：** `Frozen` · `Hardware verified` · `Offline verified` · `Experimental` · `Planned` · `Dormant` · `Conditional` · `Not ready`。定义与证据等级见 [docs/evidence.md](https://github.com/JCHENG-Robotics/.github/blob/main/docs/evidence.md#2-status-vocabulary)。

### 发布状态

生态版本独立于各模块版本，只记录一起验证过的精确组合，不覆盖模块版本。Schema 与渠道见
[releases/README.md](https://github.com/JCHENG-Robotics/.github/blob/main/releases/README.md)。

| 项目 | 当前值 |
|---|---|
| 稳定生态发布 | **无** |
| 候选发布 | `0.4.0-rc.1`（2026-12-17）—— 清单汇总声明候选范围已验证；每条目部分验证，部署未就绪 |
| 开发基线 | 候选清单中记录的 `origin/main` SHA |
| 契约 | `jcheng-interfaces 0.9.0` · `sha256:e2688e93…` |
| 兼容性矩阵 | [跨仓兼容性](https://github.com/JCHENG-Robotics/.github/blob/main/docs/compatibility-matrix.md) |
| 硬件范围 | ArmPi Ultra（冻结）与 PiPER X（单会话受监督现场 E09/E10/E11）；AR5 只读 |
| 已知限制 | [0.4.0-rc.1 候选限制](https://github.com/JCHENG-Robotics/.github/blob/main/releases/ecosystem-0.4.0-rc.1.json) |
| 发布政策 | [Release Management Policy](https://github.com/JCHENG-Robotics/.github/blob/main/docs/release-management-policy.md) |

**2026-12-06 标签之外的进展。** 标签是候选版本，不是已发布或生产版本。标签后主线增加：
`jcheng-system` 可选网关内 20 Hz 伺服流（离线，无硬件流运行）、perception 腕部
j4 运动学扩展与预览服务退役、devices 的 JCR 身份标准 v0.2.0、learning 的可选 K27
标注 extra、simulation 的 PiPER X MuJoCo 管线，以及 research 的只读
5090/π₀.₅-RLT/Thor 源记录。`jcheng-research` 另记录 nanoAstra（仅仿真）、K27
历史经验挖掘与可复现分析场景回放（64/68 picked/placed）。`jcheng-mobile` v0.2.0
迁移到 Jazzy Nav2 1.3 并应用实测 M10 安装位/底盘轮廓；Orin 静态接入通过，但运动
未验证且 `collision_monitor` 因自遮挡不可用。`jcheng-skills` 以离线 L3 技能库
进入分类表（v0.1.0 候选、未打标签、准入待审），含 6 个技能、8 个 Schema 与 145
项测试。组织边界检查器现绑定仓库提交并记录规则目录缺口。`jcheng-interfaces`
将陈旧的 `pyproject.toml` 对齐到 `0.8.0`，契约哈希未变。部署仍为 **NOT READY**。

## 生态架构

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/architecture-light.svg#gh-light-mode-only" alt="生态分层、Studio v1.0.0 及有范围限制的 PiPER P3 证据" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/architecture-dark.svg#gh-dark-mode-only" alt="生态分层、Studio v1.0.0 及有范围限制的 PiPER P3 证据" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/architecture-light.svg">打开全尺寸架构图</a> · Studio v1.0.0 已发布，独立台架仍待运动权限审查。</sub></p>

架构把**声明**、**契约**、**特权执行**、**能力**与**应用**分开。只有 L2 发布运动。

| 层 | 仓库 | 职责 |
|---|---|---|
| **L0 治理** | `.github` | 策略、模板、复用 CI、生态记录 |
| **L1 契约** | `jcheng-interfaces` | ROS IDL、HTTP/WS Schema、契约哈希 |
| **L2 系统** | `jcheng-system` | 安全、租约、仲裁、执行、硬件桥、网关 |
| **L3 能力** | `jcheng-manipulation`（冻结）、`jcheng-perception`、`jcheng-teleop`、`jcheng-learning`、`jcheng-devices`、`jcheng-skills`（离线候选）、`jcheng-mobile`（仅静态；P7 推迟） | 感知、意图、学习、设备声明、技能语义 |
| **L4 应用** | `jcheng-studio`、`jcheng-applications` | 操作台、任务编排 |
| **侧翼平面** | `jcheng-simulation`、`jcheng-scenarios`、`jcheng-benchmark`、`jcheng-ops`、`jcheng-research` | 仿真、声明、测量、运维、调研 |

**依赖方向：** L4 → L2 API；L3 → L1 + L2 客户端；L2 → L1；L0 → 所有（仅 CI）。声明类仓库不在运行时依赖图中。声明不能覆盖系统安全包络；出现不一致即为发布阻断，而不是偏好问题。

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/dependencies-light.svg#gh-light-mode-only" alt="仓库依赖与获准的运动权限边界，含 PiPER 单现场证据" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/dependencies-dark.svg#gh-dark-mode-only" alt="仓库依赖与获准的运动权限边界，含 PiPER 单现场证据" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/dependencies-light.svg">打开全尺寸依赖图</a> · PiPER 单现场证据已记录，独立台架仍待运动权限审查。</sub></p>

### 单一运动路径

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/motion-path-light.svg#gh-light-mode-only" alt="获准的系统运动路径，含 12 月 16 日回放及 17 日 E10／E11 单会话证据" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/motion-path-dark.svg#gh-dark-mode-only" alt="获准的系统运动路径，含 12 月 16 日回放及 17 日 E10／E11 单会话证据" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/motion-path-light.svg">打开全尺寸运动路径图</a> · 图中标注 12 月 16 日回放及 17 日 E10／E11 的会话范围。</sub></p>

在获准的生态路径上，意图在 `jcheng-system` 内部转为命令：网关接受 HTTP/WS，租约指定唯一持有者，`ExecuteMotion` 检查契约与幂等性，安全监督器否决，仲裁器执行，硬件桥是唯一发布者。完成判定以总线读回为准，而不是缓存的 `/joint_states`。停止请求会锁存并拒绝新命令；它是软件停止，不是安全等级停止。

<details>
<summary><strong>仓库索引</strong> —— 17 个仓库的职责与当前状态（`0.4.0-rc.1` 候选清单列 8 个；`jcheng-manipulation`、`jcheng-mobile`、`jcheng-simulation`、`jcheng-teleop`、`jcheng-learning`、`jcheng-skills`、`jcheng-ops` 与 `jcheng-research` 不在其内）</summary>

| 仓库 | 层 | 职责 | 状态 |
|---|---|---|---|
| [`.github`](https://github.com/JCHENG-Robotics/.github) | L0 | 治理、模板、复用 CI、生态记录 | M1 完成；文档标准 v1.0 |
| [`jcheng-interfaces`](https://github.com/JCHENG-Robotics/jcheng-interfaces) | L1 | ROS IDL、HTTP/WS Schema、契约哈希 | v0.9.0 已打标签；五个主线消费仓；ArmPi v0.2.0 |
| [`jcheng-system`](https://github.com/JCHENG-Robotics/jcheng-system) | L2 | 安全、权威、运动、硬件桥、网关 | 0.3.0；ArmPi 范围已验证；PiPER P2 + 受监督 P3/SERVO 证据；20 Hz 伺服流离线 |
| [`jcheng-manipulation`](https://github.com/JCHENG-Robotics/jcheng-manipulation) | L3 | 冻结的 `v1.0.0` 实验基线与证据 | 冻结；MIT；只读参考 |
| [`jcheng-mobile`](https://github.com/JCHENG-Robotics/jcheng-mobile) | L3 | 移动底盘：激光里程计、SLAM、Nav2 意图 | v0.2.0；Jazzy Nav2 迁移；Orin 静态启动；运动未验证；P7 推迟 |
| [`jcheng-perception`](https://github.com/JCHENG-Robotics/jcheng-perception) | L3 | 边云分布式感知、建议位姿 | v0.2.0（`v0.2.0`）；部分验证；深度目标 + 单次双视图 + 12-02 跟踪/影子 + 12-03 腕部 j4 |
| [`jcheng-learning`](https://github.com/JCHENG-Robotics/jcheng-learning) | L3 | 数据集、离线训练与策略产物 | v0.3.0；M1 基础设施 + M3 Mock 闭环；K27 导入、标注与补料 |
| [`jcheng-teleop`](https://github.com/JCHENG-Robotics/jcheng-teleop) | L3 | 操作员输入到有界、租约门控的意图 | v0.4.0；M0/M1 + Mock 接入；异常退出修复；无硬件 |
| [`jcheng-devices`](https://github.com/JCHENG-Robotics/jcheng-devices) | L3 | 声明式设备与能力描述 | v0.2.0；10 个设备 / 7 个能力；协议感知 v2；JCR 身份 v0.2.0；离线 |
| [`jcheng-skills`](https://github.com/JCHENG-Robotics/jcheng-skills) | L3 | 单技能语义、Provider、绑定与 Mock 结果 | 未打标签的 v0.2.0 候选；10 个技能、11 个仓库内 Schema；仅离线 Mock 和回放 |
| [`jcheng-studio`](https://github.com/JCHENG-Robotics/jcheng-studio) | L4 | 操作台、会话、回放、意图转发 | [v1.0.0 已发布](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0)，继承单臂回放和软件停止证据 |
| [`jcheng-applications`](https://github.com/JCHENG-Robotics/jcheng-applications) | L4 | 配方校验、确定性规划、失败关闭意图 | v0.2.0；主线 v0.9.0 契约、离线参考与 8 用例 Mock 任务；无硬件 |
| [`jcheng-simulation`](https://github.com/JCHENG-Robotics/jcheng-simulation) | SIM | 域 43 上的多机器人被控对象 | v0.2.0；Mock 已验证，Gazebo 部分；PiPER X MuJoCo 管线在标签后吸收 |
| [`jcheng-scenarios`](https://github.com/JCHENG-Robotics/jcheng-scenarios) | SCEN | 声明式场景库与校验 | v0.1.1；4 个登记场景（3 个已准入，1 个草案）；8 个 Schema；仅离线 |
| [`jcheng-benchmark`](https://github.com/JCHENG-Robotics/jcheng-benchmark) | BENCH | 只读基准框架与报告 | v0.2.0；合成自测；结论不确定 |
| [`jcheng-ops`](https://github.com/JCHENG-Robotics/jcheng-ops) | OPS | 健康检查、看门狗、服务自愈 | v0.1.0；ArmPi 已部署；Engineering Ops 证据面；探针为 legacy |
| [`jcheng-research`](https://github.com/JCHENG-Robotics/jcheng-research) | RESEARCH | 文献、根因、实验设计与报告 | v0.1.0；20 份草案、13 份实验记录；nanoAstra/K27/回放与 5090/RLT/Thor 记录；无产品结论 |

`jcheng-design`、`jcheng-system-r5`、`jcheng-system-v020` 与 `jcheng-ecosystem-bootstrap` 是工作检出或暂存目录；`jcheng-mobile-bench` 是非 git 台架沙箱。它们都不属于运行时或发布矩阵中的仓库。

</details>

## 核心能力

状态以**最强证据**为准，而不是预期用途。通过 Mock 测试不等于硬件验证；部分硬件运行不等于验收。

| 能力 | 仓库 | 版本 | 最强证据 | 状态 |
|---|---|---|---|---|
| 操作基线 | `jcheng-manipulation` | 1.0.0 | ArmPi 上 L5 完整 G8；两组配对试验干预均为 24/24 | **冻结基线** |
| 系统运行时 | `jcheng-system` | 0.3.0 | ArmPi 上 L5 M4/M5.2/S13/S17；PiPER P2 只读与受监督 P3（一次抓放通过、托盘重试失败、10/10 悬停、干净 `JOINT_STEP`、五次 `SERVO` 会话与一次融合运行）；2026-12-17 单次会话现场 E10 停止测试（最大 30.66 ms / p95 29.81 ms，界限 100 ms）与 E11 10/10 批次；20 Hz 伺服流离线 | **实验性 · 范围硬件验证** |
| 契约 | jcheng-interfaces | 0.9.0 | v0.9.0 已打标签；技能消费数据契约；ArmPi 保留签名 v0.2.0 | **契约已验证 · 迁移中** |
| 感知 | `jcheng-perception` | 0.2.0 | 单次双视图；深度目标；位姿跟踪与 10 Hz 影子运行；腕部 j4 扩展；离线托盘基准（P1 未达成） | **实验性 · 部分** |
| 移动底盘 | `jcheng-mobile` | 0.2.0 | Orin 上静态 `/scan`、`/odom`、`/map`、Nav2 生命周期与仅规划器路径；Jazzy Nav2 迁移；collision_monitor 自遮挡 | **实验性 · 仅静态** |
| 学习 | `jcheng-learning` | 0.3.0 | M1 数据集契约；正式 M2 SmolVLA checkpoint + seed-0 复跑 + 留出评估（benchmark 不确定）；M3 Mock 闭环；K27 导入、标注与补料包络 | **实验性 · 离线** |
| 遥操作 | `jcheng-teleop` | 0.4.0 | M1 ROS-free 核心；Mock / 仿真 L3；异常退出停止/释放；D17 PICO 适配器 | **实验性 · 离线** |
| 设备库 | `jcheng-devices` | 0.2.0 | 10 个设备 / 7 个能力；协议感知 v2；JCR 身份 v0.2.0；校验器与 CI | **实验性 · 离线** |
| 技能库 | `jcheng-skills` | 0.1.0 候选 | 6 个参考技能；1 个确定性 Mock Provider；3 个 Mock 绑定；8 个 Schema；无硬件 | **实验性 · 离线** |
| 场景库 | `jcheng-scenarios` | 0.1.1 | 4 个登记场景（3 个已准入，1 个草案）；8 个 Schema；仅离线；12-01 任务记录 | **实验性 · 离线** |
| 仿真 | `jcheng-simulation` | 0.2.0 | 域 43；Mock 已验证，Gazebo 部分；PiPER X MuJoCo 管线（标签后） | **实验性 · 离线** |
| 操作台 | `jcheng-studio` | [1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) | 1.0.0 增量为离线与 Mock 验证，保留此前单臂回放证据 | **实验性 · 部分硬件** |
| 任务编排 | `jcheng-applications` | 0.2.0 | v0.9.0 候选固定；离线 ArmPi 参考；8 用例 Mock 任务；218+5 项测试；E11 现场批次使用现场 pilot runner，草案配方未用于硬件 | **实验性 · 无硬件** |
| 基准 | `jcheng-benchmark` | 0.2.0 | 合成自测；一次迁移的主机快照；v2 suite 已预注册；E11 现场批次单独记录（离线套件仍为 L3/mock） | **结论不确定** |
| 运维 | `jcheng-ops` | 0.1.0 | 守护已安装并验证；Engineering Ops M1.2 证据面；看门狗从未真实触发 | **已部署 · legacy** |
| 调研 | `jcheng-research` | 0.1.0 | 20 份草案；13 份实验记录；nanoAstra、K27 历史与回放；含 5090/RLT/Thor 源记录；均未评审 | **实验性 · 无产品结论** |

### 数据采集与机器人学习

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/learning-workflow-light.svg#gh-light-mode-only" alt="学习流程、固定会话映射、离线复核与待准入训练" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/learning-workflow-dark.svg#gh-dark-mode-only" alt="学习流程、固定会话映射、离线复核与待准入训练" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/learning-workflow-light.svg">打开全尺寸学习工作流</a> · 离线重导保留 115,989 行，训练准入仍待评审</sub></p>

路径默认离线：手扶 PiPER leader 录制示教，遥操作采集核心封存 provenance，`jcheng-learning` 校验不可变数据集并完成 LeRobot v3 往返，策略只能**提议**意图。自有 PiPER 数据集为 51 episodes / 25,541 frames；正式 M2 运行产出了带哈希的 SmolVLA checkpoint（`008000`）、seed-0 位级一致复跑，以及留出 teacher-forced 评估（`action_mae` 0.1680 rad / `action_rmse` 0.2557 rad）。benchmark 门禁为**不确定**（无阈值），因此不作策略质量结论；M3 意图节点仅 mock/local，且没有任何策略在硬件上运行。

## 硬件与演示

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/photos/armpi-first-grasp.jpg" alt="ArmPi Ultra 在地面上夹持 39.4 mm 木块" width="46%">
</p>
<p align="center"><sub><strong>ArmPi Ultra —— 首次实机抓取（2026-11-18）。</strong> 机械臂在地面上夹持 39.4 mm 木块；完整自主抓取—抬升—放置于 2026-11-19 完成。</sub></p>

| <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/photos/jcheng-studio-data-review.webp" alt="JCHENG Studio 数据审查工作台，使用示例数据" width="100%"> | <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/photos/ore-s1-public-overlay.jpg" alt="公开 Mendeley 40–70 mm 图像上的离线矿石场景 S1 叠加" width="100%"> |
|---|---|
| **JCHENG Studio。** 数据审查工作台展示示例批次、审核队列和回合详情。 | **矿石场景 S1 叠加（离线）。** 在公开 Mendeley `40–70 mm` 子集（CC BY 4.0）上的定性叠加；这是域差基线，不是真实矿石精度。 |
| <img src="https://raw.githubusercontent.com/JCHENG-Robotics/jcheng-system/main/deploy/piper-cell/evidence/20261201_tray_retry_pick_place/tray_after_place1_crop_1201.png" alt="PiPER X 夹爪在受监督托盘坐入尝试中位于打印托盘上方" width="100%"> | **这里没有展示的内容。** 没有 PiPER 运动视频、没有 AR5 照片、没有生产单元。这种缺失是刻意的。 |
| **PiPER X —— 托盘坐入尝试（2026-12-01）。** 一次受监督单次抓放通过；这次托盘重试未坐入。这是证据，不是已验收的生产路径。 | **PiPER X 仍不是生产单元。** follower 只有受监督证据；停止时延、坐入验证与重复性均未测量。 |

**资产入口：** [基线证据索引](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/main/evidence) · [ArmPi Debug Studio 截图](https://github.com/JCHENG-Robotics/jcheng-manipulation/tree/main/evidence/studio_g5) · [感知硬件证据](https://github.com/JCHENG-Robotics/jcheng-perception/tree/main/evidence) · [PiPER 单元证据](https://github.com/JCHENG-Robotics/jcheng-system/tree/main/deploy/piper-cell/evidence) · [早期 8 周 Panda 仿真](https://github.com/JCHENG-Robotics/jcheng-manipulation/blob/main/docs/demo.gif)（归档；不是 ArmPi 硬件）。

<sub>矿石叠加来源：Mendeley Data，“benchmark for rock blasting”，`40_70mm` 子集，CC BY 4.0。叠加由 `jcheng-perception` 离线生成，不作为指标输入。</sub>

## 数采数据

生态已在三套平台上采集遥操作示教数据。下表为登记语料；去重后约 2,389 个 episode。2026-12 命名迁移后，
只有 `jcheng.dataset.v1` 数据集重新做过校验（53 项检查、0 错误、全部 `pass`）。

| 平台 | 场景 | 数据集 | Episodes |
|---|---|---:|---:|
| `JCR-MMR-002`（AR5 双臂） | 货架取饮料（可乐 / 雪碧 / BE WTR / Fanta / Vita） | 19 | 1,801 |
| `JCR-MMR-002`（AR5 双臂） | 桌面饼干盒双臂交接 → 蓝盒 | 1 | 22 |
| `JCR-MMR-003`（PiPER X） | 桌面整理，双臂交接（`bi_piper_follower`） | 3 | 251 |
| `JCR-MMR-003`（PiPER X） | 桌面整理，单臂 + DAgger | 9 | 332 |

合计 **32 个数据集 · 2,406 listed episodes · 1,384,495 帧**；其中 16 个在操作员工作站上可直接读取，
其余在外置存储。PiPER X 双臂交接语料是 `1119` / `1123-50` / `1124-100`；AR5 的饼干盒交接集是
`jcr-mmr-002-20261109-cookie-22`（16 维，每臂 7 关节）。

**机读清单：** [data-collection-inventory.v1.json](https://github.com/JCHENG-Robotics/jcheng-learning/blob/main/docs/data-collection-inventory.v1.json) ·
[人类可读摘要](https://github.com/JCHENG-Robotics/jcheng-learning/blob/main/docs/DATA-COLLECTION.md)。
**操作员界面：** `jcheng-studio` 的 `/capture-workbench`（采集）和 `/data-review`（评审）。旧入口 `/data-collection` 会跳转到评审工作台。

## 实验证据

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/evidence-light.svg#gh-light-mode-only" alt="冻结基线证据：配对试验、未通过 6 mm 门限的误差预算与能力指标" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/evidence-dark.svg#gh-dark-mode-only" alt="冻结基线证据：配对试验、未通过 6 mm 门限的误差预算与能力指标" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/evidence-light.svg">打开全尺寸证据图</a></sub></p>

| 评估 | 报告结果 | 解读 |
|---|---|---|
| 手眼标定 | 14 个位姿 2.94 mm / 0.39°；留出 3.29 mm / 0.43° | 独立棋盘格验证，不依赖厂商默认值 |
| 固定点配对试验 | 12/24 → **24/24**，McNemar p = 0.00049 | 预注册的低构型常数修正 |
| 随机落点试验 | 9/24 → **24/24**，McNemar p = 6.1 × 10⁻⁵ | 自由摆放、腕部 / 前视相机定位、底盘接近 |
| 误差预算 | 平移 RSS **13.325 mm**，6 mm 门限未通过；实测放置均值 **3.080 mm** | 门限未满足；实测均值是另一个统计量 |
| 快速运动 | 抓取 + 放回 **11.67 s → 8.94 s**；G8 快路径落点 **2.27 mm** | S 曲线 4.0 rad/s / 20 rad/s²，总线确认 |
| 重复性 / 回差 | 0.449 mm RMS / 1.017 mm max；回差 1.117 mm | 30 次访问；joint4 ±0.1 rad |

**批判性解读。** RSS 聚合**没有**满足 6 mm 误差预算门限。报告的放置均值在 6 mm 内，但那是不同的统计量。快速路径只在一个方向上完成验证。以上结果都不构成安全认证。证据来自一台平台、一个场地和少量受监督会话。

**独立门禁。** 生态基线 1 —— 新仓库的离线集成 —— 已 **COMPLETE**（记录 #40 已合并；独立 QA PASS WITH FINDINGS，P2 已修复）。这是离线集成结果，不是 v1.0 发布、硬件验收或部署授权：`BASELINE 1 COMPLETE: YES`、`DEPLOYMENT READY: NO`。其证据在 [docs/baseline1/](https://github.com/JCHENG-Robotics/.github/blob/main/docs/baseline1/README.md)。

### PiPER X 受监督证据（2026-12-01/02）

| 项目 | 结果 | 解读 |
|---|---|---|
| 抓放 | 一次单次通过；一次托盘重试**未坐入** | 各一次，无重复性 |
| 运输悬停 | **10/10**；bus-FK ε p95 0.690 mm；ε+η p95 0.72 mm | 是悬停重复性，不是抓取 |
| `JOINT_STEP` | 一次干净的 3.0 s 步进；总线确认 | 单次运行 |
| 租约丢失 | 保持在实测位姿 | 单次运行 |
| `SERVO` | 五次会话；10 Hz 下 11/11 或 6/6 个 setpoint；末端误差 <0.0005 rad | 单次会话 |
| 融合伺服 | 一次运行；5 Hz 下 100/100；稳定 0.84 mm / 0.16° | 单次运行；生产端低于 5 Hz |
| 未测量 | 停止时延、坐入验证、可重复抓放 | 不作生产结论 |

这些是 **PiPER X** 结果，不迁移到 ArmPi 或 AR5，也不构成生产验收。

## 研发路线图

<p align="center">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/roadmap-light.svg#gh-light-mode-only" alt="P0–P7 路线图，包含 E09–E11 现场证据及未就绪的部署状态" width="100%">
  <img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/roadmap-dark.svg#gh-dark-mode-only" alt="P0–P7 路线图，包含 E09–E11 现场证据及未就绪的部署状态" width="100%">
</p>
<p align="center"><sub><a href="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/roadmap-light.svg">打开全尺寸路线图</a> · E09–E11 证据限于该现场，生态部署仍未就绪。</sub></p>

2026-11-28 批准的转向冻结 ArmPi Ultra，并把平台迁往**固定单元**：PiPER X 作为生产执行臂，AR5 作为需门禁的双臂后继，移动化推迟为独立的 P7 项目。

- **当前门禁：** 基线 1 离线集成已完成；部署未就绪。
- **进行中：** P0（ArmPi 冻结与运动权威撤销）、P1（v0.9.0 契约迁移）、P2（PiPER X 只读）与 P3（E10 停止测试与 E11 单会话批次已记录）。跨会话重复性与生产验收仍待完成。
- **矿石分拣：** S0–S1 为离线；S1 在合成与公开数据上部分验证，真实矿石精度未验证。S8 闭环分拣受 P2/P3/P6 阻断。ArmPi 结果不迁移。

不承诺日期。阶段按依赖排序，而不是按日历排序。阶段表、ArmPi 冻结记录与 AR5 身份门禁见 [docs/platform-transition.md](https://github.com/JCHENG-Robotics/.github/blob/main/docs/platform-transition.md)。

<details>
<summary><strong>阶段索引</strong> —— 范围、状态与出口证据</summary>

| 阶段 | 范围 | 状态 | 出口证据 |
|---|---|---|---|
| **P0** | ArmPi Ultra 冻结；运动权威撤销 | **进行中** | 冻结记录；只读演示；发布者集合记录 |
| **P1** | 技能消费契约 v1 与消费仓迁移 | **进行中**，五仓主线已固定 v0.9.0，Mobile 仍为 v0.8.0 | 目标消费仓完成重固定并通过门禁 |
| **P2** | PiPER X 只读：两路 CAN、零写入 | **进行中** —— 只读已验证；仅 leader | 30 分钟只读；`writes=0`；与 SDK 一致 |
| **P3** | PiPER X 生产：示教 → 回放 → 受监督执行 | **进行中**。E09 现场准入为暂定，E10 停止测试与 E11 10/10 均为单次受监督现场会话。 | 跨会话重复性、独立计量与生产验收待完成 |
| **P4** | AR5 身份门禁：六项事实 | **进行中**（可与 P1–P3 并行）；只读 xCore 关节状态探测已在两台控制器上运行；profiles 部分 | 每项事实有出处或明确未知 |
| **P5** | AR5 只读与双臂 | **门禁中** | 双臂只读；plan-only；单臂 L5 |
| **P6** | 固定单元收尾：锁、证据、发布说明 | **计划中** | 每平台证据与新锁 |
| **P7** | 移动操作 | **推迟** | 单独立项 |

| 矿石阶段 | 范围 | 状态 |
|---|---|---|
| **S0** | 调研与数据集普查 | **完成** |
| **S1** | 离线分割，合成 + 公开基线 | **部分** —— 真实矿石精度未验证 |
| **S2–S7** | 3D 几何、场景状态、多视图、主动视角、可抓取性、集成 | **计划 / 重新推导**（固定单元） |
| **S8** | 闭环分拣 | **受 P2/P3/P6 阻断** |

</details>


## 开发者资源

| 从这里开始 | 构建与测试 | 参与贡献 | 治理 |
|---|---|---|---|
| [生态路线图](https://github.com/JCHENG-Robotics/.github/blob/main/ROADMAP.md) | [基线 1 验收脚本](https://github.com/JCHENG-Robotics/.github/blob/main/dev/baseline1-acceptance.sh) | [贡献指南](https://github.com/JCHENG-Robotics/.github/blob/main/CONTRIBUTING.md) | [仓库边界](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-boundaries.md) |
| [验收报告](https://github.com/JCHENG-Robotics/.github/blob/main/ACCEPTANCE.md) | `jcheng-system` Mock 栈（无硬件） | [行为准则](https://github.com/JCHENG-Robotics/.github/blob/main/CODE_OF_CONDUCT.md) | [文档标准](https://github.com/JCHENG-Robotics/.github/blob/main/docs/documentation-standard.md) |
| [基线 1 记录](https://github.com/JCHENG-Robotics/.github/blob/main/docs/baseline1/README.md) | `jcheng-learning` 数据集 CLI（离线） | [安全策略](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md) | [仓库分类](https://github.com/JCHENG-Robotics/.github/blob/main/docs/repo-taxonomy.md) |
| [架构](https://github.com/JCHENG-Robotics/.github/blob/main/docs/architecture.md) · [证据](https://github.com/JCHENG-Robotics/.github/blob/main/docs/evidence.md) · [安全](https://github.com/JCHENG-Robotics/.github/blob/main/docs/safety-and-limitations.md) | ROS 2 Jazzy（基线）；Python 3.12 | Issue 与设计模板 | [治理](https://github.com/JCHENG-Robotics/.github/blob/main/GOVERNANCE.md) |

## 安全、局限与治理

### 安全模型与不声称的能力

平台**没有硬件急停、抱闸、独立编码器、力矩感知或自碰撞模型**。底盘为开环，没有里程计。软件停止是保持 / 零指令，不是安全等级停止。生态**未通过安全认证**，不声称 SIL/PL 合规。

- 所有实机工作都受监督，并且每次会话都需要**单独、明确的授权**。
- UI 与文档使用“软件停止”或“停止请求”，不使用“急停”。
- 厂商容器重启可能移动机械臂（`startup_check`）；系统不会自动重启厂商容器。
- ArmPi 平台已冻结。运动权威撤销**仍待操作员执行**；只读网关与回滚路径保留。

### 局限与有效性威胁

- **单一平台与场地。** 结果来自一台 ArmPi Ultra、一个桌面设置和少量受监督会话。
- **未通过的门限。** 6 mm RSS 误差预算门限未满足；3.080 mm 放置均值是另一个统计量。
- **快速路径范围。** 4.0/20 配置经过总线确认，但只在一个方向上验证。
- **M6 未完成。** S14 与生态 G8 复验从未开始；平台冻结是退役，不是推迟。基线自身的完整 G8 是另一个已冻结结果。
- **残余未验证项。** S7 陈旧状态注入与 S9 运行时发布者检测仍未验证。
- **PiPER P3 仍部分通过。** E10 停止测试与 E11 10/10 批次均为单会话受监督结果，独立计量、跨会话重复性与生产验收待完成。
- **契约迁移进行中。** 五个仓库主线固定到 v0.9.0，Mobile 仍为 v0.8.0。
- **能力仍部分。** 移动只有 Jazzy 静态接入（实测安装位/轮廓、仅规划器路径、collision_monitor 自遮挡）且无运动；感知只有一次双视图运行、一次相机侧跟踪/影子运行，腕部深度读取仍可能卡死；技能库为未打标签的离线 v0.2.0 候选；设备与场景仅为声明；基准已有一条历史试验的回放门禁结果；运维看门狗从未在真实卡死中触发；调研报告均为未评审草案，包括 nanoAstra、K27 历史与 5090/RLT/Thor 源记录。
- **许可证状态。** 冻结基线与 `jcheng-mobile` 带有 MIT（移动仓保留待审）。**包括本仓在内的 14 个仓库没有 `LICENSE`**，在审查结束前不授予复用。详见[许可证状态](https://github.com/JCHENG-Robotics/.github/blob/main/docs/safety-and-limitations.md#8-license-status)。

### 治理

每个仓库的 `main` 都受保护：Pull Request、独立评审、CODEOWNERS、线性历史、禁止 force-push 或删除，并启用组织合并队列。第二位评审人（`@JerichoSwaine`）拥有维护权限，并在每个仓库担任 CODEOWNER。安全报告遵循 [`SECURITY.md`](https://github.com/JCHENG-Robotics/.github/blob/main/SECURITY.md)；不要在公开 Issue 中披露利用细节或凭据。

## 引用与联系

如果引用该实验基线，请使用：

```bibtex
@software{jcheng_manipulation_2026,
  author  = {Cheng, Kewei (Jericho)},
  title   = {JCHENG Manipulation: A ROS 2-Based Robotic Manipulation System with Quantitative Reliability Evaluation},
  year    = {2026},
  version = {1.0.0},
  url     = {https://github.com/JCHENG-Robotics/jcheng-manipulation}
}
```

- **设计与契约问题：** 在相关仓库提交 `design` Issue。
- **安全：** 遵循 `SECURITY.md`；不要提交公开的利用 Issue。
- **实机工作：** 与操作员协调；不接受远程运动请求。

基线证据索引、失效模式分类与完整实验记录，仍是该平台实测行为的权威参考。
