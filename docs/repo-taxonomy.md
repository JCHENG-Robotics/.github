# 仓库分类与依赖方向

| 层 | 仓库 | 职责 | 禁止 |
|---|---|---|---|
| L0 | `.github` | 治理、模板、复用 CI、组织策略、生态级文档 | 产品代码、机器人配置、密钥 |
| L1 | `jcheng-interfaces` | ROS IDL、HTTP/WS/配置/证据 Schema、契约哈希 | 节点、硬件访问、厂商依赖 |
| L2 | `jcheng-system` | 安全、仲裁、运动、硬件桥、网关、部署、锁 | 运行时依赖 L3/L4 |
| L3 | `jcheng-manipulation` | 冻结 `v1.0.0` 实验基线（参考） | 被新系统运行时依赖 |
| L3 | `jcheng-mobile` | 移动底盘：激光里程计、SLAM、Nav2 底盘意图 | 发布厂商话题、打开串口、伪造里程计 |
| L3 | `jcheng-perception` | 边云分布式感知，输出建议位姿 | 发布运动命令、打开相机设备、伪造深度/TF |
| L3 | `jcheng-learning` | 学习能力：数据集、训练、策略产物（离线） | 运行时节点、硬件访问、直接运动 |
| L3 | `jcheng-simulation` | 离线多机器人被控对象，固定在域 43 | 打开设备、加入域 0/41/42、向真实系统发运动 |
| L3 | `jcheng-teleop` | 遥操作意图：输入调理与 `TeleopCommand` 流（v0.3.0：离线核心；无运行时发布） | 发布厂商话题、打开串口、访问设备、加入硬件域、直接运动 |
| L3 | `jcheng-devices` | 设备库：显式设备注册、声明式设备/能力描述、型号与能力建模、离线校验（v0.1.0 实验性） | 打开设备、发布厂商话题、加入 DDS 域、运动命令、独立控制通道 |
| L3 | `jcheng-skills` | 技能库：单技能语义、技能定义/Provider/绑定/调用/结果、离线校验与确定性 mock（v0.1.0 候选，未打标签） | 任务编排、任务成功判定、运动执行、设备事实、感知/学习算法、DDS/ROS 节点 |
| L4 | `jcheng-studio` | 操作台：连接诊断、关节调试、轨迹检查与实验记录；只调用网关 HTTP/WS | 加入 DDS 域、ROS 硬件话题、rclpy 直连、访问设备、执行运动 |
| L4 | `jcheng-applications` | 任务编排：配方校验、确定性规划、失败关闭的网关意图序列（v0.1.0：离线核心 + 受监督 mock 网关意图） | ROS 硬件话题、rclpy 直连、加入 DDS 域、直接执行运动 |
| OPS | `jcheng-ops` | 无人值守巡检、看门狗、服务自愈 | 发送运动命令、加入 DDS 图、访问设备 |
| BENCH | `jcheng-benchmark` | 跨层只读基准：suite 声明、离线 runner、阈值与证据报告 | 运行时依赖、硬件访问、运动命令、生成测量数据 |
| BENCH | `jcheng-mobile-bench` | 台架材料沙箱（不发布） | 被能力仓库或运行时依赖 |
| SCEN | `jcheng-scenarios` | 声明式场景库：注册表、环境/语义/任务/能力/运行/评测 Profile、离线 Schema 校验（v0.1.0） | 运行时任务执行、DDS/ROS 节点、设备访问、控制指令、重复实现 applications/simulation/benchmark |
| RESEARCH | `jcheng-research` | 公开调研：文献、根因、实验设计、报告与决策 | 运行时代码、硬件访问、运动命令 |

依赖方向：L4 -> L2 API；L3 -> L1 + L2 客户端；L2 -> L1；OPS -> 仅 HTTP 健康端点；L0 -> 所有（仅 CI）。
本表只定义分层与依赖方向；**职责所有权、事实源、运行时权限、Schema 归属与评测归属**以
[`repo-boundaries.md`](repo-boundaries.md) 为准。
`jcheng-benchmark`、`jcheng-mobile-bench`、`jcheng-scenarios`、`jcheng-skills`
与 `jcheng-research` 不在运行时依赖图中；`jcheng-simulation` 只使用域 43。
`jcheng-studio`（L4，2026-11-26 准入，v0.7.0）只经系统网关的 HTTP/WS 接口
访问机器人，不加入任何 DDS 域，也不成为运动来源。
`jcheng-applications`（L4，2026-11-26 准入，v0.1.0 离线核心 + 受监督 mock 网关意图）
只经系统网关的 HTTP/WS 接口提交任务意图，不加入任何 DDS 域、不打开设备，
也不成为运动来源。
`jcheng-teleop`（L3，2026-11-26 准入，v0.3.0 离线核心）计划在域 42 发布遥操作意图；
当前无运行时节点、无输入适配器、无设备访问，也不发布运动命令。
`jcheng-devices`（L3，2026-11-27 准入，v0.1.0 实验性）是生态设备库：显式注册表、
设备与能力描述 Schema、离线校验器与 CLI。它不打开设备、不加入 DDS 域、没有
运行时节点或控制通道；设备 I/O 与运动仍归 `jcheng-system`。每机器人的
`robot-profile.v1` 仍是运行时权威，设备描述只用于能力匹配、规划与仿真配置；
在 `jcheng-interfaces` 完成契约评审前，设备描述 Schema 只是仓库内数据。
`jcheng-scenarios`（SCEN，2026-11-27 准入，v0.1.0）是离线声明式场景库：场景注册表、
环境/语义/任务/能力/运行/评测 Profile 与仓库内 JSON Schema 校验器。它不加入任何
DDS 域、不启动 ROS 2 节点、不打开设备、不执行任务，也不发布控制或运动意图。
场景约束不能替代 `jcheng-system` 的运行时安全机制；applications、simulation、
benchmark 与设备库只读取固定版本的声明文件，跨仓库消费前必须走
`jcheng-interfaces` 评审。
`jcheng-skills`（L3，2026-12-05 准入提案，v0.1.0 候选，未打标签）是离线技能库：
显式技能/Provider/绑定注册表、八个仓库内 Schema、能力匹配、结果分类与确定性
Mock Provider。它不加入 DDS 域、不启动节点、不打开设备、不发布意图或运动，
也不定义任务成功；任务成功仍归 `jcheng-scenarios`，编排归
`jcheng-applications`，执行归 `jcheng-system`。八个技能 Schema 在跨仓库消费前
只是仓库内 v1 文档；首个外部消费者必须先完成 `jcheng-interfaces` 提案。

## 文档要求

每个产品仓库（L1–L4 与 OPS）必须具备，且结构遵循
[`documentation-standard.md`](documentation-standard.md)：

- [ ] `README.md`（英文主文档）与 `README.zh-CN.md`（中文对照）。
- [ ] `ROADMAP.md`：里程碑、状态、证据链接、下一步与范围外事项。
- [ ] `CHANGELOG.md`：Keep a Changelog 1.1.0 + SemVer，仅英文。
- [ ] `ACCEPTANCE.md`：L0–L5 分层、已验证/未验证、限制与签署；仅英文。
- [ ] 上述文档中的状态只使用标准词汇（Complete / In progress / Planned /
      Not started；Verified / Partially verified / Unverified / Inconclusive）。

`.github` 作为治理仓库维护生态级 `ROADMAP.md`、`CHANGELOG.md`、`ACCEPTANCE.md`
与双语组织主页；`jcheng-mobile-bench` 只需 `README.md` 明确标注沙箱状态。
`jcheng-benchmark` 是版本化的 BENCH 仓，自行维护完整四件套文档，但不因此成为产品仓，
也不作出产品验收结论。`jcheng-research` 是公开调研仓，保留完整四件套，但不在运行时
依赖图中，也不作出产品验收结论。`jcheng-scenarios` 是 SCEN 仓，同样维护完整四件套
文档，但不在运行时依赖图中，也不作出产品验收结论；其场景 Schema 在跨仓库消费前
只是仓库内 v1 文档。

## 新仓库准入检查

- [ ] 职责不与现有仓库重叠。
- [ ] 在 `repo-boundaries.md` 的 Repository Ownership Matrix 与 Source of Truth Matrix 中登记。
- [ ] 只通过 `jcheng-interfaces` 表达跨仓库契约。
- [ ] 默认 `hardware_access: none`。
- [ ] 有 `capability.yaml`、CI、失败语义、契约握手测试。
- [ ] 有 `SCHEMA_OWNERSHIP.md`（Schema、版本、owner、消费者、contract/repo-local）。
- [ ] 具备完整四件套文档（见上）。
- [ ] 首次接入有受监督实机证据（如涉及运动）。
- [ ] SCEN/声明式仓库：场景有唯一 ID、版本与 provenance；每个参数标注
      `design_target` / `measured` / `derived` / `assumed`。
- [ ] SCEN/声明式仓库：场景文件不写执行计划、设备兼容性结论或评测结果。
- [ ] SCEN/声明式仓库：与设备能力词汇版本化对齐；跨仓库消费先提案。
