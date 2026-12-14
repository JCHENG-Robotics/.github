# Ecosystem capability profile (preview)

> Generated from `features/registries/*.yaml` — **do not hand-edit**.
> Status: preview for owner review; not a published release.

## Stable Core

| Feature | Scope | State | Entry point |
|---|---|---|---|
| `benchmark.offline_suite_harness.offline` | offline | stable | `jcheng-benchmark validate --spec <suite>` |
| `devices.registry_and_profile_validation.offline` | offline | stable | `jcheng-devices validate` |
| `interfaces.schema_and_contract_validation.offline` | offline | stable | `python3 tools/check_schemas.py` |
| `learning.dataset_qc_and_export.offline` | offline | stable | `jcheng-dataset validate <dataset>` |
| `ops.readonly_release_and_audit.offline` | offline | stable | `python3 -m engineering release compatibility` |
| `scenarios.registry_and_task_declaration_validation.offline` | offline | stable | `jcheng-scenarios validate` |
| `skills.offline_mock_library.offline` | offline | stable | `jcheng-skills validate` |
| `studio.offline_diagnostic_viewer.offline` | offline | stable | `backend offline diagnostics API` |

## Active Development

| Feature | Scope | State | Entry point |
|---|---|---|---|
| `governance.feature_maturity_standard.offline` | offline | beta | `docs/feature-maturity-policy.md` |
| `ops.feature_maturity_audit.offline` | offline | beta | `python3 -m engineering maturity inventory|verify|render` |
| `teleop.rosfree_core_and_mock_intent.offline` | offline | beta | `jcheng-teleop` |

## Research Frontier

| Feature | Scope | State | Entry point |
|---|---|---|---|
| `applications.offline_task_plan_and_mock_runner.offline` | offline | experimental | `jcheng-applications <subcommand>` |
| `manipulation.frozen_baseline.evidence_index` | hardware_motion | frozen | `docs/` |
| `mobile.intent_schema_and_static_config.offline` | offline | experimental | `ros2_ws config` |
| `perception.offline_calibration_math.offline` | offline | experimental | `ros2_ws perception tools` |
| `research.reproducible_experiment_tools.offline` | offline | experimental | `scripts/` |
| `research.research_assets.analysis` | offline | experimental | `reports/` |
| `simulation.mujoco_asset_and_replay_validation.offline` | offline | experimental | `ros2_ws simulation tools` |
| `studio.live_operator_control.hardware_motion` | hardware_motion | experimental | `live gateway` |
| `system.rosfree_core_and_mock_lease.offline` | offline | experimental | `python3 tools/verify_lock.py` |

## Release and deployment

- Ecosystem release: `0.3.0-rc.1` (historical, partially verified).
- Deployment readiness: **not ready** (no approved stable manifest).
- No stable ecosystem release exists. No v1.0.

---

# 生态能力概览（预览）

> 由 `features/registries/*.yaml` 自动生成，请勿手工修改。仅供所有者审阅，非正式发布。

## Stable Core（稳定核心）

| 功能 | 范围 | 状态 | 入口 |
|---|---|---|---|
| `benchmark.offline_suite_harness.offline` | offline | stable | `jcheng-benchmark validate --spec <suite>` |
| `devices.registry_and_profile_validation.offline` | offline | stable | `jcheng-devices validate` |
| `interfaces.schema_and_contract_validation.offline` | offline | stable | `python3 tools/check_schemas.py` |
| `learning.dataset_qc_and_export.offline` | offline | stable | `jcheng-dataset validate <dataset>` |
| `ops.readonly_release_and_audit.offline` | offline | stable | `python3 -m engineering release compatibility` |
| `scenarios.registry_and_task_declaration_validation.offline` | offline | stable | `jcheng-scenarios validate` |
| `skills.offline_mock_library.offline` | offline | stable | `jcheng-skills validate` |
| `studio.offline_diagnostic_viewer.offline` | offline | stable | `backend offline diagnostics API` |

## Active Development（活跃开发）

| 功能 | 范围 | 状态 | 入口 |
|---|---|---|---|
| `governance.feature_maturity_standard.offline` | offline | beta | `docs/feature-maturity-policy.md` |
| `ops.feature_maturity_audit.offline` | offline | beta | `python3 -m engineering maturity inventory|verify|render` |
| `teleop.rosfree_core_and_mock_intent.offline` | offline | beta | `jcheng-teleop` |

## Research Frontier（研究前沿）

| 功能 | 范围 | 状态 | 入口 |
|---|---|---|---|
| `applications.offline_task_plan_and_mock_runner.offline` | offline | experimental | `jcheng-applications <subcommand>` |
| `manipulation.frozen_baseline.evidence_index` | hardware_motion | frozen | `docs/` |
| `mobile.intent_schema_and_static_config.offline` | offline | experimental | `ros2_ws config` |
| `perception.offline_calibration_math.offline` | offline | experimental | `ros2_ws perception tools` |
| `research.reproducible_experiment_tools.offline` | offline | experimental | `scripts/` |
| `research.research_assets.analysis` | offline | experimental | `reports/` |
| `simulation.mujoco_asset_and_replay_validation.offline` | offline | experimental | `ros2_ws simulation tools` |
| `studio.live_operator_control.hardware_motion` | hardware_motion | experimental | `live gateway` |
| `system.rosfree_core_and_mock_lease.offline` | offline | experimental | `python3 tools/verify_lock.py` |

## 发布与部署

- 生态发布：`0.3.0-rc.1`（历史候选，部分验证）。
- 部署就绪：**未就绪**（无已批准的 stable manifest）。
- 不存在稳定生态版本，也没有 v1.0。
