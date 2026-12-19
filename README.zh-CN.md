# JCHENG-Robotics/.github

**简体中文** | [English](README.md)

组织级治理仓库：组织主页、社区健康文件、issue/PR 模板、可复用 CI 工作流、
复合 Action 骨架，以及生态级 README、ROADMAP、CHANGELOG 与验收报告。
**不包含产品代码、机器人配置或密钥。**

组织主页：[profile/README.md](profile/README.md) | [profile/README.zh-CN.md](profile/README.zh-CN.md)

## 主线进展（2026-12-19）

[Scenarios #17](https://github.com/JCHENG-Robotics/jcheng-scenarios/pull/17) 已合并 `fixed_cell_transfer` 0.1.0 草案的进度文档与验收报告。12 月 17 日离线目录门禁记录四个登记场景（三个已准入、一个草案）、24 个 profile、零错误。站点标识仍待确认，场景参数与阈值仍待验证。

## 主线进展（2026-12-17）

- **Studio 组件发布。** [Studio v1.0.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v1.0.0) 已于 2026-12-17 从指向 `fef50a69` 的附注标签发布，生态候选清单也固定该提交。ST-15、ST-16、ST-22 在 Studio 侧离线与 Mock 验证范围内关闭。该版本的 Studio 实机证据为 12 月 16 日的单臂受监督回放。生态部署仍未就绪。
- **0.4.0-rc.1 候选清单。** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75)、[#76](https://github.com/JCHENG-Robotics/.github/pull/76) 与 [#77](https://github.com/JCHENG-Robotics/.github/pull/77) 增加 8 个仓库的候选清单 [`releases/ecosystem-0.4.0-rc.1.json`](releases/ecosystem-0.4.0-rc.1.json)（渠道 `release-candidate`，schema 校验通过），绑定已合并的默认分支提交，契约固定为 `jcheng-interfaces` v0.9.0。清单汇总声明候选范围的离线、集成与硬件验证，但每个仓库条目的 `validation_status` 均为 `partially_verified`，`deployment_readiness` 为 `not_ready`（`jcheng-interfaces` 为 `not_applicable`）。它不是稳定发布；没有为其发布标签或 GitHub Release，复审签署仍待完成。
- **PiPER 固定单元离线入口（E08）。** [.github #75](https://github.com/JCHENG-Robotics/.github/pull/75) 增加 [`dev/piper-fixed-cell-offline.sh`](dev/piper-fixed-cell-offline.sh)，这是仅 mock 的离线验收入口：先校验候选提交 SHA、契约哈希与 mock 模式，再离线运行 Devices、Scenarios、Applications 与 Benchmark。它会拒绝类硬件环境，不发出运动、设备或 DDS 指令。
- **E09 现场准入。** [.github #76](https://github.com/JCHENG-Robotics/.github/pull/76) 记录 PiPER 固定单元现场准入：机械臂 H-V1.2-1 / S-V1.9-1，DexHand 固件 27143（board id 1）；手眼离散度 1.1 mm / 0.23 deg、D435i 基座外参、桌面平面 RMS 2.05 mm。标识、容差与不确定度由所有者/QA 于 2026-12-17 临时签署；正式参考测量仍待完成。现场末端 DexHand021 S-T 不在候选 devices 提交中，也不属于 0.9.0 网关契约；通过现场 CAN FD 桥驱动。
- **E10 停止专项测试与 E11 正式批次。** [.github #77](https://github.com/JCHENG-Robotics/.github/pull/77) 将受监督现场硬件结果绑定到候选：E10 记录 10 次停止试验，`ui_to_physical_stop` 最大 30.66 ms / p95 29.81 ms（界限 100 ms），停止后位移 <=0.03 deg；E11 记录 10/10 成功（slot->tape），`edge_only`/`slipped`/`unknown`/`safety_abort` = 0，第二视角为 DexHand 相机（非 Studio）。这些是单次会话、受监督的 L5 现场结果：判定不是独立计量参考，容差为临时值，settle 容差覆盖为 0.8 deg，接触力保持 0 N，因此 2.5 N 接触闭环不可用（改用深抓 + 堵转保持），且不存在经认证的急停、抱闸或自碰撞模型。`jcheng-applications` 草案配方仍为占位目标，未用于硬件。
- **Studio 离线检查。** Studio 离线完整检查在候选提交 `fef50a69` 上通过（OFFLINE VERIFICATION OK，8 步；日志 sha256 `d32096be…`）；仅为离线验证。候选清单为 Studio 记录 `fef50a69`。

部署仍为 **未就绪**，无稳定生态版本；契约固定版本与 2026-12-11 相同（interfaces v0.9.0；system/studio/applications/teleop/skills 为 `>=0.9,<0.10`；mobile v0.8.0；learning v0.5.0；devices/scenarios/simulation v0.3.0；ArmPi 签名固定 v0.2.0）。复审签署仍待完成；按日期的机器可读快照为 `acceptance/ecosystem-2026-12-17.json`。

## 主线进展（2026-12-16）

- **Studio v0.13.0 与受监督回放。** [Studio v0.13.0](https://github.com/JCHENG-Robotics/jcheng-studio/releases/tag/v0.13.0) 已于 2026-12-16 发布。首次预检失败后，[Studio #81](https://github.com/JCHENG-Robotics/jcheng-studio/pull/81) 在 v0.9.0 网关上记录了一次 PiPER X 单从臂受监督会话。一次 8 秒回放完成并经总线确认，另一次运行由软件停止中止。物理急停、夹爪或负载及 UNKNOWN 恢复仍待验证，生态生产部署仍未就绪。
- **独立台架工作站。** [Studio #69](https://github.com/JCHENG-Robotics/jcheng-studio/pull/69) 记录了 12 月 14 日单台 PiPER X 与 DexHand021 S 的臂手联动。本机运动路径仍待生态运动权限审查。[Studio #71](https://github.com/JCHENG-Robotics/jcheng-studio/pull/71) 记录了手动反馈恢复及自动恢复补丁的离线测试。
- **PiPER 数据离线复核。** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) 记录了在同一平台离线重导 179 个历史片段，保留 115,989 行源数据，找回 4,345 行。正式训练准入仍待独立评审、标定绑定和动作确认。
- **Studio 局域网工作台说明更新。** [.github #72](https://github.com/JCHENG-Robotics/.github/pull/72) 记录 [Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) 与 [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) 为基于浏览器的设备、采集与评审工作台，并纳入 Thor 评审桥接；设备权限仍由 Studio 网关控制，[Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) 已在历史打包分支移除桌面包入口。实验验证覆盖设备目录、四个只读采集状态端点、5090 目录、Thor 批次、现有预览与共享评审入口；未发出物理运动、新录制、转换或评审写入；该次局域网实验未验证物理回放或部署。
- **主页、质检与 OCM 证据同步。** [.github #68](https://github.com/JCHENG-Robotics/.github/pull/68) 将主页与验收页面与离线数据集质检（Learning #76）以及 [RGB-D 余量压力测试与夹具深度诊断](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md)（Simulation [#45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45)）对齐：520 组离线回放组合，标记此前全部 13 个余量超限案例，40 张干净帧通过。C5 仍受阻；实机相机标定与插入待验证。主页图示替代文本已更新，未改变任何声明。
- **系统 HTTP holder 绑定。** [System #168](https://github.com/JCHENG-Robotics/jcheng-system/pull/168) 使 `POST /v1/motion/validate` 与 `/v1/motion/execute` 在校验前从 `lease_id` 绑定缺失的 `holder`，与 DDS 运行时节点及 v0.9 `MotionCommand` schema 一致；显式不匹配的 holder 仍返回 `NOT_LEASE_HOLDER`，`require_holder` 保持启用。System 仓库测试为离线验证，未运行 ROS/DDS、设备、CAN 或硬件。问题由 Studio v0.13 针对已部署 v0.8.0 网关的回放预检发现。完整离线套件 **699 passed**（2026-12-16 本地运行），仓库门禁 OK，`tools/verify_lock.py` 输出 `LOCK OK`。上文另列 Studio 单从臂受监督实机验收。
- **学习数据集来源与 session 映射。** [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78) 在相机图像重复时保留选中的 LeRobot 源行，并记录源/原生索引、精确视频 PTS、时序与源绑定的变换历史；状态派生记录对训练仍为未验证，拒绝复制的总线证据并处理损坏的来源信息。[Learning #79](https://github.com/JCHENG-Robotics/jcheng-learning/pull/79) 要求单独固定的 PiPER session 映射（`jcheng.piper.session-mapping.v1`），通过 `--session-mapping` 与 `--mapping-sha256` 导入，并由 DQ-P02 校验谱系；通用范围表与宽松夹爪覆盖不再接受。仅离线：仓库门禁 OK，**477 passed, 16 skipped**（缺少可选 extra）；不作物理时序、导出或训练批准声明。
- **仿真记录。** [Simulation #49](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/49) 将已合并的 RGB-D 夹具诊断记录进五件套文档；仓库门禁 OK，**272 passed, 9 skipped**，64 份文档相对链接均可解析。全部仍为离线 MuJoCo，未打开任何设备。

部署仍为 **未就绪**，无稳定生态版本；契约固定版本与 2026-12-11 相同。复审签署仍待完成；按日期的机器可读快照为 `acceptance/ecosystem-2026-12-16.json`。

## Studio 局域网工作台（2026-12-13）

[Studio #65](https://github.com/JCHENG-Robotics/jcheng-studio/pull/65) 和 [#66](https://github.com/JCHENG-Robotics/jcheng-studio/pull/66) 将[局域网浏览器工作台](https://github.com/JCHENG-Robotics/jcheng-studio/blob/f463704578485779e91a0fb7b041d8070e1ab3ac/docs/LAN_WORKBENCH.md)合入主线，统一设备、采集及评审入口，并纳入 Thor 评审桥接。设备权限仍由网关控制。[#64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) 已在历史打包分支移除桌面包入口。

## Studio 分支验证（2026-12-12）

[Studio #63](https://github.com/JCHENG-Robotics/jcheng-studio/pull/63) 于 2026-12-12 合并到 `codex/studio-unified-current`。12 月 12 日的固定提交包含 [Ubuntu 24.04 桌面启动器、仅回环访问的用户服务和 `jcheng` .deb 构建器](https://github.com/JCHENG-Robotics/jcheng-studio/tree/cb38bf2626f8f794fcf68151e183f8e410b9ab80/desktop)。该软件包未公开发布，[Studio #64](https://github.com/JCHENG-Robotics/jcheng-studio/pull/64) 于 12 月 13 日移除了打包入口。

## 主线进展（2026-12-11）

- **Studio 采集与评审。** [Studio #61](https://github.com/JCHENG-Robotics/jcheng-studio/pull/61)整合 Titan AGX 和 DexHand S‑T 工作区与采集、评审工作台。新增工作流已有 Mock 和离线证据，实机会话与物理回放仍待验收。
- **功能成熟度策略与注册表。** [.github #69](https://github.com/JCHENG-Robotics/.github/pull/69) 增加 advisory 的功能级成熟度策略、[ADR-0001](docs/adr/ADR-0001-feature-maturity-registry.md)、v1 功能注册表 schema，以及 17 个仓库、20 项功能的注册表。G2/G3 证据文件持久化在 `features/evidence/` 下，生成的[能力概览](profile/CAPABILITY-PROFILE.md)区分 Stable Core、Active Development 与 Research Frontier。八项离线能力（A1–A8）以绑定版本的所有者批准记录为 `stable`，并承诺 90 天维护。这些是按功能、按版本的 advisory 成熟度记录，不是仓库验收、独立验证或部署授权。
- **仅 advisory CI。** `feature-registry-advisory` 工作流与 `features/verify.sh` 以 `continue-on-error` 运行只读的 `jcheng-ops maturity` 工具；它们不会阻塞合并、提升功能或授予批准。
- **Ops 审计器。** [Ops #85](https://github.com/JCHENG-Robotics/jcheng-ops/pull/85) 增加只读的 `python3 -m engineering maturity inventory|verify|render` 审计器与矩阵渲染器，并加固规则（硬件 `stable` 需要 G9、证据绑定版本、失败证据不计入、拒绝重复 gate 与外部依赖环、schema 随安装包分发；release 验证器接受可达的历史提交）。2026-12-11 本地 331 项 engineering + 9 项 runtime 测试通过；不写入任何目标仓库。
- **研究记录仍为草稿。** 研究 [#53](https://github.com/JCHENG-Robotics/jcheng-research/pull/53)（实测托盘/槽口接触包络）、[#54](https://github.com/JCHENG-Robotics/jcheng-research/pull/54)（PiPER X 运动学身份）与 [#58](https://github.com/JCHENG-Robotics/jcheng-research/pull/58)（OCM Generation-1 物理仿真证据）增加离线与仿真记录。全部仍为草稿、复审待定；没有一项成为已验收的研究、硬件或产品结论。
- **组织主页。** [.github #70](https://github.com/JCHENG-Robotics/.github/pull/70) 用当前 JCHENG Studio 数据审查工作台（合成示例数据）替换了冻结的 ArmPi 调试控制台截图。

部署仍为 **未就绪**，不存在稳定生态版本；契约固定版本与 2026-12-10 相同。

## 主线进展（2026-12-10）

- **OCM 离线证据。** [RGB-D 余量压力测试与夹具深度诊断](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/d050e1e5b023cff7efec913f6e9fb2fcbd78fd41/docs/OCM-C5-FIXTURE-DEPTH-CHECK.md)已于 2026-12-10 随 [#45](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/45) 进入 Simulation 主线。离线诊断覆盖 520 组回放，标记此前全部 13 个超出余量的案例，40 张干净帧均通过。C5 仍受阻，实机相机标定与插入待验证。

- **离线数据集质检。** [Learning #76](https://github.com/JCHENG-Robotics/jcheng-learning/pull/76) 增加可复现的原生数据集质量门禁：`jcheng-dataset qc plan|decide` 记录 episode 审查与批次决策，LeRobot 导出器只接受经批准的决策（`--qc-selection`）。仅为离线工具；未为训练重新导出数据集，也未改变任何策略结果。
- **契约状态。** v0.9.0 技能消费数据契约现已在路线图、兼容性矩阵与各消费方文档中一致记录。System、Studio、Applications、Teleop 与 Skills 固定 `>=0.9,<0.10` 与 `sha256:e2688e93…`；Mobile 保持 v0.8.0，Learning 保持 v0.5.0，Devices、Scenarios 与 Simulation 保持 v0.3.0。ArmPi 签名部署契约仍为 v0.2.0。
- **记录而非结果。** Ops 于 2026-12-09 发布 OCM 回归/C5 孔径与夹具深度回放的 activity 记录（[#79](https://github.com/JCHENG-Robotics/jcheng-ops/pull/79)、[#81](https://github.com/JCHENG-Robotics/jcheng-ops/pull/81)）；这些是证据记录，不是新的实机结果。除 Learning 质检变更外，本次同步的仓库主线在 2026-12-08 之后均未移动。

以上为快照后的进展记录。部署仍为 **未就绪**，生态没有稳定版本，带日期的机器可读基线保持原有范围。

## 主线进展（2026-12-08）

- **PiPER X 仿真。** [KIC G1.2](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/28) 增加离线图像溯源与 Studio 诊断。[GSH seating study](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/43) 记录特定模型的入座结果。独立的 [OCM C5 geometry audit](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/44) 中，冻结的悬空接近用例仍未通过 C5。[Isaac Sim diagnosis](https://github.com/JCHENG-Robotics/jcheng-simulation/pull/22) 仍受阻。
- **数据与工具。** [Learning audit](https://github.com/JCHENG-Robotics/jcheng-learning/pull/73) 追溯到历史图像去重中移除的 586 帧。[KIC benchmarks](https://github.com/JCHENG-Robotics/jcheng-benchmark/pull/26) 的录制数据溯源和合成求解检查通过。[Studio viewer](https://github.com/JCHENG-Robotics/jcheng-studio/pull/54) 可读取离线诊断导出。
- **验收。** [retention preregistration](https://github.com/JCHENG-Robotics/jcheng-research/pull/49) 和 [MVE2 precollection](https://github.com/JCHENG-Robotics/jcheng-research/pull/52) 属于试次准备，正式托盘盲测仍缺少可评分试次。实机标定与生态部署尚未验证。

## 主线进展（2026-12-07）

技能消费数据契约 v1 已获接受，接口 [v0.9.0](https://github.com/JCHENG-Robotics/jcheng-interfaces/tree/v0.9.0) 已打附注标签（0dc7f73，sha256:e2688e93…）。System、Studio、Applications、Teleop 和 Skills 主线已固定到该版本。Mobile 的 [#13](https://github.com/JCHENG-Robotics/jcheng-mobile/pull/13) 仅改动变更日志，清单仍固定为 v0.8.0（intent_source）。Learning 保持 v0.5.0，Devices、Scenarios 和 Simulation 保持 v0.3.0，Perception 保持豁免。ArmPi 仍使用签名部署契约 v0.2.0。

[OCU 第一代报告](docs/programs/OCU-20261206-G1.md)记录离线证据及其限制。[DTC 报告](https://github.com/JCHENG-Robotics/jcheng-simulation/blob/3940049/docs/DTC-20261206-G1-REPORT.md)记录 MuJoCo 结果与 Isaac Sim 启动阻塞。[托盘盲测报告](https://github.com/JCHENG-Robotics/jcheng-research/blob/bf48214/experiments/20261207-piper-tray-acceptance/result.md)暂无可评分的正式盲测试次。Skills 主线为未打标签的离线 v0.2.0 候选版。截至 2026-12-07 同步，生态候选版 0.3.0-rc.1 仍为部分验证，部署未就绪。

## 生态进展（2026-12-06）

- **技能库进入分类表（离线）：** `jcheng-skills` 于 2026-12-05 登记为 L3 SKILL
  仓库（PR #60，决策 D-11）：6 个参考技能（`pick`、`transport`、`align`、
  `insert`、`retreat`、`verify_insertion`）、1 个确定性 mock provider、3 个
  mock 绑定、8 个仓库内 Schema 与 145 项测试。五件套文档齐备；它是 v0.1.0
  候选、未打标签、离线，且**准入仍在评审中**。它不加入 DDS 图、不启动节点、
  不打开设备、不定义任务成功；任务成功仍归 `jcheng-scenarios`，编排归
  `jcheng-applications`，执行归 `jcheng-system`。
- **边界发现绑定仓库提交（2026-12-04）：** 仅报告的架构检查器为每条发现记录
  扫描时的仓库 HEAD（`repo_commit`），并输出已实现的 `rule_catalog` 与
  `coverage_gaps`（设计 B9 评测声明、B11 资产 provenance、B12 文档尚未完整
  实现）。B11 跳过 `FROZEN` 仓库，消除一个误报（2026-12-04 工作区 27 → 26 条
  发现）。报告明确说明：一条规则干净不代表设计规则已存在或仓库已合规。23 项
  检查器测试与 `scripts/check_org_files.sh` 通过；不修改任何目标仓库。
- **可复用 ROS 构建默认 Jazzy（2026-12-05）：** 组织
  `reusable-ros-build.yml` 的默认发行版与主页工具链行由 Humble 改为 Jazzy，
  与 2026-12-02 的生态基线一致。
- **调研仓库（2026-12-04）：** `jcheng-research` 新增 nanoAstra VLM 评估
  （仅仿真、协议已暂停；17.8% 标题数字不是实机结果）、K27 历史经验挖掘与整合
  报告（h8 上经典 CV 优于神经基线；ACT 欠拟合；SE(3) 朝向失败）以及可复现的
  分析场景回放参考（`jcheng-simulation` PR #13 `--scene-variant analysis`；
  64 picked / 68 placed / 0 errors，逐局与 2026-12-03 相同）。现有 20 份草案
  报告与 13 份实验记录，均未经独立评审。
- **移动底盘 Jazzy 迁移与静态几何（2026-12-03）：** `jcheng-mobile` v0.2.0
  迁移到 Jazzy Nav2 1.3 —— `nav2_navfn_planner::NavfnPlanner` 与
  `nav2_behaviors::*` 类名、BT 插件自动发现、`collision_monitor` 保留在速度链、
  docking/route 参数段，以及移除这两个 server 的裁剪版
  `navigation_launch_mobile.launch.py`。实测 M10 安装位
  `(-0.225, +0.200, -0.980) m`、yaw 0 与底盘轮廓 `0.66 x 0.60 m` 已应用到
  launch、URDF 与代价地图（inflation 0.75 m）。Orin/Jazzy 静态接入已记录
  （10 Hz 扫描、10 Hz ICP 里程计、亚毫米静态噪声、地图、Nav2 active、仅规划器
  路径成功）。`collision_monitor` 可配置但**不可用**：自遮挡的 M10 在无障碍时
  仍报 `STOP (footprint)`。运动、导航、漂移与其余底盘几何仍未验证。
- **部署仍为 NOT READY。** 本仓库不授权真实运动或硬件输出。

## 上一进展（2026-12-03）

- **发布登记册：** 首个机器可读的生态候选 `0.3.0-rc.1`（release-candidate，
  部分验证；部署 **NOT READY**）记录在
  [`releases/ecosystem-0.3.0-rc.1.json`](releases/ecosystem-0.3.0-rc.1.json)。
  **没有稳定生态发布**，也没有 v1.0。清单固定提交与契约哈希，不覆盖任何仓库
  版本。
- **仓库候选版本：** 以下注解标签与草稿 Release 已创建：
  `jcheng-perception v0.2.0`（`5966847`）、`jcheng-system v0.3.0`（`4e33e69`）、
  `jcheng-studio v0.11.0`（`89e32ef`）、`jcheng-teleop v0.4.0`（`b696eac`）、
  `jcheng-learning v0.3.0`（`5c31ed3`）、`jcheng-applications v0.2.0`
  （`b3f1bca`）、`jcheng-benchmark v0.2.0`（`db281be`）、`jcheng-devices v0.2.0`
  （`d5ec428`）、`jcheng-simulation v0.2.0`（`faf7e12`）与
  `jcheng-scenarios v0.1.1`（`370b5a5`）。Release 均未发布；这些标签是候选，
  不是生产或部署验收。
- **契约版本对齐：** `jcheng-interfaces` #34 将 `pyproject.toml` 中陈旧的
  `0.2.0` 声明修正为 `0.8.0`；IDL、Schema 与契约哈希均未改变
  （`sha256:bbaf1edc…`）。
- **系统伺服流（P5，离线）：** `jcheng-system` 增加 ROS-free 的 20 Hz
  `ServoStream` 循环核心与可选的网关内 `servo_stream_target` 宿主。循环在进程内
  保留租约、安全否决、步长与时长限制，并在租约丢失、安全锁存、setpoint 被拒或
  保持预算耗尽时以锁存保持停止。这是软件与测试证据（19 项测试）；
  **没有硬件 20 Hz 流运行**。
- **PiPER X 与标定（2026-12-03，标签后主线）：** perception 将腕部运动学包扩展到
  j4 工作带（标定板离散 43.46 → 4.32 mm；13 个位姿上留一最大 5.10 mm；j4
  55–56° 仍为外推）。P3 双视角托盘判据仍未达成（顶视-腕视残差 52.6 mm；原因在
  腕部深度/平面拟合，而非外参），半透明托盘仍不可深度测量。
- **Studio 与 perception 相机预览：** Studio 移除 2026-12-02 加入的独立 PiPER
  相机预览中继（后端路由、前端卡片与测试删除；总览相机画面保留）。perception
  退役独立操作员预览服务，改由 producer 独占相机并发布 `<top|wrist>.jpg` 供其他
  工具读取。两项变更都不在 Studio 打开设备，也不增加运动权威。
- **设备 JCR 身份 v0.2.0：** `jcheng-devices` 主线加入 JCR-NAMING-001 身份索引与
  v0.2.0 标准：组件角色/数量、`kind: asset`、强制 category↔profile 映射、
  `JCR-MMR-003`（双 PiPER X 采集平台）与 `JCR-EDGE-001`（Jetson AGX Thor
  资产）。仅增量；34 项身份测试，总计 159 项。它位于 `v0.2.0` 标签之后的主线。
- **学习 K27 标注：** `jcheng-learning` 主线增加可选 `annot` extra，用于 K27
  离线瓶体标注与数据集 QA（配置、检测、标注、组装、QA；6 项测试，总计 222）。
  Ultralytics YOLO-World 为 AGPL-3.0 且需显式启用；仓库不提交权重、参考图像或
  数据集。
- **仿真：** `jcheng-simulation` 吸收 PiPER X MuJoCo replay/RL/DSRL 管线，并记录
  其来源与 baseline-scene 限制（`agx_arm_sim` 派生代码已获所有者许可）。
  `v0.2.0` 标签早于该吸收，因此标签不包含它。
- **调研 5090 / RLT / Thor：** `jcheng-research` 吸收来自所有者 5090 工作树的
  只读源记录：π₀.₅ + RL-token 第一阶段（视觉塔键不匹配、teacher forcing 捷径、
  逐样本 `prev_dropout`）、Jetson Thor FP16 π₀.₅/FlashRT 记录（828 与 968 掩码
  陷阱、双 PiPER 14 键驱动接口）以及 Piper X v1.1 几何同步（真实 57.0 mm 与
  仿真 81.26 mm 夹持开度；0/101 回放抓取）。未执行任何操作，也未复制权重或厂商
  资产。现有 18 份草案报告与 12 份实验记录，均未经独立评审。
- **部署仍为 NOT READY。** 本仓库不授权真实运动或硬件输出。

## 上一进展（2026-12-02）

- **契约：** `jcheng-interfaces` **v0.7.0**（新增 `SERVO` 运动 kind，以及可选的
  `ethernet_arm` backend 控制模式/阻抗块；manifest `sha256:6919c437…`；
  标签 `v0.7.0` → `63e21a0`）与 **v0.8.0**（代际绑定租约与分类停止 kind——
  `ControlLease.generation`、`SafetyState.safety_generation`/`stop_kind`、
  `LEASE_GENERATION_STALE`；manifest `sha256:bbaf1edc…`；标签 `v0.8.0` →
  `a88d261`）于 2026-12-02 打标签。`jcheng-system`、`jcheng-studio`、
  `jcheng-applications` 与 `jcheng-teleop` 固定 `>=0.8,<0.9`；
  `jcheng-learning` 仍为 v0.5.0；mobile、devices、scenarios 与 simulation 仍为
  v0.3.0；perception 保留已记录的豁免。ArmPi 部署仍使用已签名的 **v0.2.0**
  pin。
- **系统运行时（自 2026-12-01 起 65 个主线提交）：** 代际绑定租约与分类停止、
  停止生命周期排序与反馈新鲜度修复、CAN 健康分类与受控 TX、观察掩码、R8 补料
  身份/回环、D19 执行身份、可选的 D41 ROKAE RT 后端（一次 1 s 硬件保持；RT 启动
  默认关闭）、有界幂等准入与仿真桥修复。离线测试为 506 项。
- **PiPER X：** 五次受监督 `SERVO` 会话（10 Hz 下 11/11 或 6/6 个 setpoint 完成；
  最终逐关节误差 <0.0005 rad），以及一次双视角融合笛卡尔伺服运行（100/100 个
  setpoint，tick 中位数 0.1998 s，稳定在 0.84 mm / 0.16 deg）。融合运行仅为单次，
  不是重复性或抓取结论；第二次探测在 2.0 deg/tick 触发 `STEP_LIMIT`。
- **感知（自 2026-12-01 起 28 个主线提交）：** 恒速位姿跟踪器与约 2 倍加速的边缘
  拟合、一次 10 Hz 移动目标相机影子运行（100 ms 预测误差中位数 0.015 mm，零阶
  保持约 7 mm）、一次离线托盘目标基准（P1 ≤1 px 中位数判据**未达成**），以及
  伺服融合证据包。仅相机；无机械臂运动。
- **Studio 与 Ops（各 12 个主线提交）：** Studio 采用 v0.8.0，对未知设备状态失败
  关闭并串行化设备切换，锁存的 PiPER 停止保持只读而非降级。Ops 增加主机侧只读
  Engineering Ops M1/M1.1/M1.2 证据面（97 项测试）、Pilot 01 汇总与试点后过渡
  报告；运行时运维不变。
- **设备、应用与遥操作：** `jcheng-devices` 增加协议感知的
  `device-profile.v2`（协议/控制器/节点映射、安全包络、挂载与安装；v1 profile
  仍可加载；134 项测试）。`jcheng-applications` 与 `jcheng-teleop` 采用 v0.8.0，
  无运行时变化；teleop 修复异常退出与录制器故障时的停止/释放，并增加 D17 PICO
  输入适配器。
- **学习与调研：** learning 增加旧 K27 双臂语料导入（A17）、观察绑定的补料包络、
  规范事件流适配器与统一验收词表。research 发布时间质量/时钟域报告；现有 15 份
  草案报告与 9 份实验记录，均未经独立评审。
- **部署仍为 NOT READY。** 本仓库不授权真实运动或硬件输出。

## 上一进展（2026-12-01）

- **Baseline 1 已完成（COMPLETE）**，范围是离线集成基线。记录 #40 已合并；
  这不是 v1.0 发布、部署授权或硬件验收。
- **契约：** `jcheng-interfaces` **v0.6.0** 于 2026-12-01 打标签（新增
  `robot-profile.v2` 的 `ethernet_arm` kind；manifest `sha256:60e9afd2…`；
  标签 `v0.6.0` → `29fc545`）。`jcheng-system`、`jcheng-studio`、
  `jcheng-applications` 与 `jcheng-teleop` 已固定；`jcheng-learning` 仍为
  v0.5.0（`SkillIntent`；`sha256:d2185f40…`）；mobile、devices、scenarios 与
  simulation 仍为 v0.3.0（`sha256:8bc92d18…`）；perception 保留已记录的豁免。
  ArmPi 部署仍使用已签名的 **v0.2.0** pin（`sha256:afca22…`）。
- **平台：** ArmPi Ultra 为 `Frozen`。PiPER X 处于 P2 只读并已有 P3 受监督证据：
  一次单次抓取/放置通过（抓取、搬运、坐入、释放），随后一次托盘重试**未坐入**；
  10/10 次搬运悬停完成（总线 FK ε p95 0.690 mm；含相机 η 重复性的合计 p95
  0.72 mm）；一次干净的 3.0 s `JOINT_STEP`、一次运动中租约丢失保持与一次深度
  目标 dry run 已记录。停止时延、坐入验证与重复性尚未测量。AR5 已在两台控制器上
  完成只读 xCore 关节状态探测并登记双臂 profile，但仍受身份门禁约束。
- **新仓库：** `jcheng-devices` v0.1.0（10 个设备 profile / 7 个能力 profile，
  PiPER X 与 AR5 官方数据拉取，仅离线）与 `jcheng-scenarios` v0.1.0（3 个已准入
  场景、8 个 schema，仅离线；2026-12-01 的托盘抓放任务记录关联
  `reagent_transfer`，但不是场景结果）。
- **近期版本：** `jcheng-studio` v0.10.0（一次受监督 M4 硬件验收 step）、
  `jcheng-system` 0.3.0-dev0、`jcheng-learning` v0.2.0（M3 mock 闭环）、
  `jcheng-applications` v0.1.0、`jcheng-teleop` v0.3.0、`jcheng-research`
  v0.1.0。
- **调研：** 已有 14 份带日期草案报告和 9 份实验记录；均未经独立评审，也不支持
  任何产品或硬件结论。
- **部署仍为 NOT READY。** 本仓库不授权真实运动或硬件输出。

## Baseline 1（2026-11-28）

生态已完成第一个**离线集成基线**：

- **DEVELOPMENT READY：YES**
- **OFFLINE INTEGRATION READY：YES**
- **BASELINE 1 COMPLETE：YES** — 记录 #40 已合并，状态在 ratified main 上生效
- **DEPLOYMENT READY：NO**

| Baseline 1 结果 | 证据 |
|---|---|
| 离线工件契约 1.0.0 **Accepted**，vocabulary `contracted` | interfaces #20/#21（`426f371`）；scenarios #5（`1c21885`） |
| 真实 CLI cell 集成 | arm + gripper + camera；`matched_with_unverified` |
| 8 场景合成 Mock 矿石分拣 | 8/8 分类正确；仅 `normal` 成功；benchmark INCONCLUSIVE / test PASS/FAIL |
| 三臂登记 | ArmPi 5-DOF reference、PiPER X 6-DOF candidate、ROKAE **AR5L/AR5R** 7-DOF planned 双臂 |
| 最终 main 回归 | interfaces 22、devices 123、scenarios 116、applications 218+5 等全部通过 |
| 开发交接 | Quick Start、Developer Guide、统一验收入口、首个人工任务 |
| 部署 | **NOT READY**，无真实运动/硬件输出授权 |

详细记录见 [`docs/baseline1/ratification/`](docs/baseline1/ratification/README.md)。
本轮不创建 Release/Tag。

## 平台转向（2026-11-28）

所有者于 2026-11-28 批准平台转向。它改变硬件计划，不改变 Baseline 1 记录：

- **ArmPi Ultra：`Frozen`。** 只读演示、部署文件、镜像摘要与回滚路径保留；
  运动权威撤销待操作员执行。不要重启厂商容器。
- **后继为固定单元 PiPER X。** P2 只读进行中（两路 CAN；leader 只读）。P3 已有
  截至 2026-12-01 的受监督证据：一次单次抓取/放置通过（抓取、搬运、坐入与释放，
  均有总线复核），随后一次托盘重试未坐入；10/10 次悬停重复、干净的 3.0 s
  `JOINT_STEP`、租约丢失保持与深度目标 dry run 已记录。这些是单次或重复性记录，
  不是生产验收；停止时延、坐入验证与可重复抓放仍未测量。
- **AR5 需通过六项身份门禁**（厂商/型号、控制器拓扑、SDK 与许可、
  xCore Ethernet/实时性、URDF/关节符号/限位、夹爪接口）。AR5/AR5L/AR5R profile
  已带官方 URDF 限位，`data_status: partial`；只读 xCore 关节状态探测已在两台
  控制器上运行，双臂 profile 仅为描述；没有实时切片、标定或运动会话。
- **移动化 P7 推迟。** `jcheng-mobile` 保持休眠。
- **M6 S14 与生态 G8 复验随平台退役**，不是推迟；S13/S17 仍是有效的
  ArmPi 证据。
- **契约：** `jcheng-interfaces` v0.7.0（`SERVO` kind 与可选 `ethernet_arm`
  backend）与 v0.8.0（安全代际与分类停止 kind）于 2026-12-02 打标签。
  当前 v0.9.0 与各消费仓主线版本见本文「主线进展」；
  mobile、devices、scenarios 与 simulation 仍为 v0.3.0；perception 保留豁免。
  已签名的 v0.2.0（`afca22…`）仍是 ArmPi 运行时的部署契约。设备库现有
  10 个设备 profile / 7 个能力 profile；场景目录有 3 个已准入场景。

公开摘要见 [`docs/platform-transition.md`](docs/platform-transition.md)；架构见
[`docs/architecture.md`](docs/architecture.md)。不承诺日期。

## 上一状态（2026-11-26）

> 历史快照。当前平台状态见上节“平台转向”；当前版本以各仓 `VERSION` 为准。

- M1–M5.2 已完成；M6 S13 回放 21/21 与 S17 实机 MoveIt plan-only 已通过；
  S14 底盘与完整 G8 复跑待做。
- 生态仓库：`.github`、`jcheng-interfaces`、`jcheng-system`、
  `jcheng-manipulation`（冻结基线）、`jcheng-mobile`、`jcheng-perception`、
  `jcheng-learning`、`jcheng-simulation`、`jcheng-studio`、
  `jcheng-applications` 与 `jcheng-ops`。`jcheng-research` 是公开调研工作区；
  `jcheng-mobile-bench` 是明确的台架沙箱，不参与发布。
- `jcheng-learning`（v0.1.0）是离线的数据集/训练/策略产物边界：没有运行时节点、
  策略或硬件访问。
- `jcheng-simulation`（v0.1.0）是域 43 上的离线多机器人被控对象引擎：确定性 mock
  已验证，Gazebo Harmonic 部分验证；不访问硬件，也不向真实系统发送运动。
- `jcheng-benchmark` 是 BENCH 层的离线只读基准工具（v0.1.0，实验性），在运行时依赖
  图之外，尚无可记录数据或硬件结果。
- `jcheng-studio`（操作台，v0.7.0）与 `jcheng-applications`（任务编排，v0.1.0）是
  L4 仓库。两者只经网关 HTTP/WS 边界访问机器人；不加入 DDS 域、不打开设备、不执行
  运动。Studio 已迁入控制台、只读 REST/WS、会话存储与回放；Applications 有离线
  配方/规划/运行器核心与只读传输。`jcheng-research`（公开，v0.1.0）只产出报告与
  决策，不在运行时图中。
- 文档标准：所有产品仓库必须有 `README.md`、`README.zh-CN.md`、`ROADMAP.md`、
  `CHANGELOG.md`、`ACCEPTANCE.md`；语言切换固定放在 H1 之后第一行。规范见
  [docs/documentation-standard.md](docs/documentation-standard.md)。
- 本仓库没有 `LICENSE`；策略是审查完成前不添加 `LICENSE`。`jcheng-mobile` 是初始化时
  的例外（MIT），保留待审查，其余仓库不添加、不宣称 MIT。许可证审查见
  [docs/license-review.md](docs/license-review.md)。
- 复用工作流已用于三个仓库的 M1–M6 门禁；新增仓库按
  [docs/repo-taxonomy.md](docs/repo-taxonomy.md) 准入。

## 文档

| 文档 | 内容 |
|---|---|
| [profile/README.md](profile/README.md) | 生态主页（英文主文档） |
| [profile/README.zh-CN.md](profile/README.zh-CN.md) | 生态主页（中文对照） |
| [profile/assets/README.md](profile/assets/README.md) | 主页 SVG/照片来源与维护 |
| [docs/architecture.md](docs/architecture.md) | 分层、仓库职责、依赖规则与单一运动路径 |
| [docs/evidence.md](docs/evidence.md) | 状态词表、证据等级、冻结基线与 Baseline 1 |
| [docs/platform-transition.md](docs/platform-transition.md) | ArmPi 冻结、PiPER X、AR5 门禁与 P0–P7 |
| [docs/safety-and-limitations.md](docs/safety-and-limitations.md) | 安全 non-claims、局限、许可证与治理 |
| [docs/baseline1/ratification/README.md](docs/baseline1/ratification/README.md) | Baseline 1 验收、Manifest、QA 与冻结记录 |
| [ROADMAP.md](ROADMAP.md) | 生态里程碑 M0–M8、Baseline 1 与当前状态 |
| [CHANGELOG.md](CHANGELOG.md) | 生态级变更记录 |
| [ACCEPTANCE.md](ACCEPTANCE.md) | 生态级验收状态与证据 |
| [releases/ecosystem-0.4.0-rc.1.json](releases/ecosystem-0.4.0-rc.1.json) | 生态候选发布清单 0.4.0-rc.1（机器可读） |
| [releases/ecosystem-0.3.0-rc.1.json](releases/ecosystem-0.3.0-rc.1.json) | 上一版生态候选发布清单 0.3.0-rc.1（历史） |
| [docs/release-management-policy.md](docs/release-management-policy.md) | 仓库发布规则与生态发布登记册 |
| [docs/ecosystem-version-roadmap.md](docs/ecosystem-version-roadmap.md) | 候选生态 0.2.0–1.0.0 路线 |
| [docs/compatibility-matrix.md](docs/compatibility-matrix.md) | 声明的契约与 system-API 兼容性 |
| [acceptance/ecosystem-2026-12-17.json](acceptance/ecosystem-2026-12-17.json) | 2026-12-17 机器可读验收快照（schema v1；reviewer pending） |
| [acceptance/ecosystem-2026-12-16.json](acceptance/ecosystem-2026-12-16.json) | 上一版机器可读验收（历史） |
| [acceptance/ecosystem-2026-12-11.json](acceptance/ecosystem-2026-12-11.json) | 上一版机器可读验收（历史） |
| [acceptance/ecosystem-2026-12-10.json](acceptance/ecosystem-2026-12-10.json) | 上一版机器可读验收（历史） |
| [acceptance/ecosystem-2026-12-06.json](acceptance/ecosystem-2026-12-06.json) | 上一版机器可读验收（历史） |
| [acceptance/ecosystem-2026-12-03.json](acceptance/ecosystem-2026-12-03.json) | 上一版机器可读验收（历史） |
| [acceptance/ecosystem-2026-12-02.json](acceptance/ecosystem-2026-12-02.json) | 上一版机器可读验收（历史） |
| [acceptance/ecosystem-2026-11-30.json](acceptance/ecosystem-2026-11-30.json) | 上一版机器可读验收（历史） |
| [acceptance/ecosystem-2026-11-27b.json](acceptance/ecosystem-2026-11-27b.json) | 上一版机器可读验收（历史） |
| [acceptance/ecosystem-2026-11-26.json](acceptance/ecosystem-2026-11-26.json) | 更早的机器可读验收（历史） |
| [docs/documentation-standard.md](docs/documentation-standard.md) | 文档标准与状态词汇 |
| [docs/repo-taxonomy.md](docs/repo-taxonomy.md) | 仓库分层、依赖方向与准入检查 |
| [docs/templates/](docs/templates/) | README / ROADMAP / CHANGELOG / ACCEPTANCE 模板 |

## 目录

```text
profile/README.md                 组织主页（英文）
profile/README.zh-CN.md           组织主页（中文对照）
ROADMAP.md                        生态路线图
CHANGELOG.md                      生态变更日志
ACCEPTANCE.md                     生态验收报告
CONTRIBUTING.md                   贡献流程
SECURITY.md                       漏洞与密钥处理
GOVERNANCE.md                     角色、评审、发布权限
CODEOWNERS.template               各仓库复制后生效
.github/workflows/                可复用工作流 + 组织健康检查
actions/                          复合 Action
ISSUE_TEMPLATE/                   问题/特性/设计/配置模板
docs/                             组织级策略、文档标准与模板
```

## 约束

- 任何实机运动必须有单独、明确的授权；本仓库不包含运动代码。
- 第三方 Action 使用完整 commit SHA；复用工作流用组织标签 `v1`。
- 不提交令牌、私钥、真实站点 IP、机器人凭据。
- 许可证审查完成前，不添加 `LICENSE`，不宣称 MIT。
- 文档语言：英文为主文档；产品仓库的 `README.zh-CN.md` 为中文对照。
