# JCHENG-Robotics/.github

**简体中文** | [English](README.md)

组织级治理仓库：组织主页、社区健康文件、issue/PR 模板、可复用 CI 工作流、
复合 Action 骨架，以及生态级 README、ROADMAP、CHANGELOG 与验收报告。
**不包含产品代码、机器人配置或密钥。**

组织主页：[profile/README.md](profile/README.md) | [profile/README.zh-CN.md](profile/README.zh-CN.md)

## 生态进展（2026-11-30）

- **Baseline 1 已完成（COMPLETE）**，范围是离线集成基线。记录 #40 已合并；
  这不是 v1.0 发布、部署授权或硬件验收。
- **契约：** `jcheng-interfaces` **v0.5.0** 于 2026-11-30 发布（新增
  `SkillIntent` 消息；manifest `sha256:d2185f40…`）。v0.4.0 的 `intent_source`
  变更在打 tag 前即被 v0.5.0 取代，因此 v0.5.0 是 v0.3.0 之后第一个打 tag 的
  版本。5 个消费仓已重固定到 **v0.5.0**（system、studio、learning、teleop、
  applications）；mobile、simulation 与 devices 仍固定 **v0.3.0**
  （`sha256:8bc92d18…`），perception 保留豁免。ArmPi 部署仍使用已签名的
  **v0.2.0** pin（`sha256:afca22…`）。
- **平台：** ArmPi Ultra 为 `Frozen`。PiPER X 处于 P2 只读，并有早期 P3 证据：
  离线轨迹/网关/DDS 栈、首次系统层受监督轨迹与首次 Studio 回放，均发生于
  2026-11-29，且均为**部分验证**。AR5 仍受身份门禁约束，AR5L/AR5R profile
  已登记，但没有后端、标定或实机会话。
- **第二波（2026-11-30，post-sync）：**
  - `jcheng-system`：ROS-free `SkillIntake` 与域 42 技能意图运行时（mock/仿真）、
    域 42 状态中继（本机 Jazzy 测试）、cell-target transport MVE 客户端与
    `JOINT_STEP` 支持。一次真实 3.0 s 步进被 Studio 当时的 2 s 超时中止，机械臂
    越出包络，任何后续 CAN 运动前必须先做物理恢复。无生产部署。
  - `jcheng-studio`：replay 与 intent 每次调用自动申请/释放租约，并通过一次
    受监督的 8 s 真网关烟测（validate/execute/release，末端 bus verified）；
    execute 超时已按命令时长放大。
  - `jcheng-perception`：实测 PiPER X 单元世界系、TCP、顶视外参/内参、腕部内参
    与手眼（**部分验证**；世界系 5 mm 留出门限未通过，实测 8.83 mm）、顶视平面
    cell-target 求解器（相对独立 PnP 1.5 mm）与本机域 42 上行中继。
  - `jcheng-learning`：正式 M2 训练与 `inconclusive` benchmark；`piper_x` 1.1.0
    profile 标定修复；M3 core、`SkillIntent` 映射、Jazzy 节点与单帧运行时适配器
    烟测。
  - `jcheng-benchmark`：预注册 `m2-action-error-v2`（首步 MAE ≤1°），尚未运行。
    `jcheng-teleop` 与 `jcheng-applications` 仅重固定 v0.5.0，无运行时变更。
- **新仓库：** `jcheng-devices` v0.1.0（10 个设备 profile / 7 个能力 profile，
  PiPER X 与 AR5 官方数据拉取，仅离线）与 `jcheng-scenarios` v0.1.0（3 个已准入
  场景、8 个 schema，仅离线）。
- **近期版本：** `jcheng-studio` v0.10.0、`jcheng-system` 0.3.0-dev0、
  `jcheng-applications` v0.1.0、`jcheng-research` v0.1.0。
- **调研：** 已有 14 份带日期草案报告（含 Manifold AI WorldScape 评估）和 9 份
  实验记录；均未经独立评审，也不支持任何产品或硬件结论。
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
- **后继为固定单元 PiPER X。** P2 只读进行中（两路 CAN；leader 只读）。P3
  已有早期证据：离线轨迹/网关/DDS 栈、首次系统层受监督轨迹（joint2 0 →
  +0.02 → 0 rad，2.0 s，`bus_verified`）与首次 Studio 回放，均发生于
  2026-11-29。follower 仅在该受监督会话中被下发指令；尚无抓放、夹爪、
  停止时延或 domain-41 验收。
- **AR5 需通过六项身份门禁**（厂商/型号、控制器拓扑、SDK 与许可、
  EtherCAT/实时性、URDF/关节符号/限位、夹爪接口）。AR5/AR5L/AR5R profile
  已带官方 URDF 限位，`data_status: partial`；没有后端、标定或实机会话。
- **移动化 P7 推迟。** `jcheng-mobile` 保持休眠。
- **M6 S14 与生态 G8 复验随平台退役**，不是推迟；S13/S17 仍是有效的
  ArmPi 证据。
- **契约：** `jcheng-interfaces` v0.5.0 于 2026-11-30 发布（新增 `SkillIntent`
  消息；manifest `sha256:d2185f40…`）。5 个消费仓已重固定到 v0.5.0；mobile、
  simulation 与 devices 仍固定 v0.3.0（`sha256:8bc92d18…`），perception 保留
  豁免；已签名的 v0.2.0（`afca22…`）仍是 ArmPi 运行时的部署契约。设备库现有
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
| [acceptance/ecosystem-2026-11-30.json](acceptance/ecosystem-2026-11-30.json) | 当前机器可读验收（schema v1；reviewer pending） |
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
