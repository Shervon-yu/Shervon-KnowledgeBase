---
type: concept
title: Fluent重叠网格-最佳实践与限制兼容性
question: Fluent 重叠网格明确不支持哪些模型、边界与求解器选项，又兼容哪些求解器特性；求解器是否对重叠网格自动完成拓扑检测？
description: 依据 §6.7.7：自动检测拓扑；硬限制含无 solid zones、component 禁周期 BC、background 禁 overset 边界、禁 FMG/FAS/隐式残差光顺、不可压封闭不支持、节点梯度 node weights 不可用、DPM 须 High-Res Tracking。
aliases: [overset limitations, overset compatibilities, overset solver options]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.7.6–§6.7.7
    lines: "#L38852-#L39048"
related: ["[[Fluent重叠网格-最佳实践选型]]", "[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-初始化故障诊断与自适应]]", "[[Fluent重叠网格-设置后处理与文件读写]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent重叠网格-最佳实践与限制兼容性

## 单点断言

**重叠网格的可用性按“白名单”判定：§6.7.7.2 显式列出的求解器选项、模型、边界与初始化才兼容，未列出的特性一律视为不支持；§6.7.7.1 的硬限制任一条违反即不可用（如不能含 solid cell zones、封闭域不可压不支持、DPM 必须 High-Res Tracking）。**（`#L38902-#L39048`）

## 硬限制清单（§6.7.7.1）

| 类别 | 明确不支持/必须满足 | 出处 |
|:---|:---|:---|
| 区域/边界 | 不含 solid cell zones；overset 内非共形界面只可在不与 overset interface 空间重叠处存在；component 不得带周期 BC；background 不得带 overset 边界；component 边界不得与 coupled walls 重叠 | `#L38906-#L38914` |
| 求解/初始化 | 不可 FMG 初始化；不用 FAS 多重网格；不能启用隐式残差光顺；不支持封闭域不可压流 | `#L38916-#L38924` |
| 后处理 | node-based gradients 使用 node weights 不可用 | `#L38926` |
| 模型组合 | 不兼容 Coupled Level Set + VOF 混合模型；兼容的湍流模型不能与 SRS 模型/选项同用 | `#L38928-#L38930` |
| DPM | 必须启用 High-Res Tracking；wall film 粒子不能跨 overset meshes 移动 | `#L38932-#L38936` |

## 兼容白名单（§6.7.7.2）

- **求解器**：瞬态与稳态；层流/带传热湍流、单相、VOF 与 mixture 多相（`#L38938-#L38940`）。
- **压力基**：2D 平面/轴对称、3D 绝对速度；可压缩；Green-Gauss Cell Based 与 Least Squares Cell Based 梯度；所有压力插值格式；一/二阶空间；SIMPLE/SIMPLEC/PISO/Fractional Step/Coupled；两种 Rhie-Chow 质量通量；拟时间；一/二阶及 bounded second-order 瞬态；NITA 与 hybrid NITA（含 VOF）（`#L38944-#L38966`）。
- **密度基**：2D 平面/轴对称、3D 绝对速度；可压缩；上述两种单元梯度；Roe-FDS、AUSM、Low Diffusion Roe-FDS；一/二阶空间；拟时间；一/二阶及 bounded second-order 瞬态（`#L38968-#L38984`）。
- **模型/BC**：原文列出的湍流模型（Standard/RNG/Realizable、Standard/BSL/SST、Spalart-Allmaras；转捩 SST、Intermittency Transition 等）与 DO 辐射；Species transport 仅单相且禁用反应；VOF 明渠/表面重力波/空化/传质；Mixture 非颗粒流及空化/传质；动态与滑移网格配一阶瞬态；Gap model、UDS、UDF；除 Laplace Coarsening 外的 AMG（`#L38986-#L39026`）。
- **边界**：除 exhaust fan、inlet vent、intake fan、outflow、outlet vent（非 interior）及 fan、porous-jump、radiator（interior）外的所有边界（`#L39028-#L39034`）。
- **区域条件**：源项与固定值只能定义在不参与 overset interface 的 cell zones；MRF；porous zone 的 superficial velocity 形式；支持 hybrid 与 standard 初始化；任意网格类型含自适应后网格（`#L39036-#L39048`）。

## 边界

- 实践建议（尺寸、时间步、插值等）见 [[Fluent重叠网格-最佳实践选型]]。原文湍流模型条目符号 OCR 缺失，本页仅照录模型名。
- 硬限制与 §6.7.1–§6.7.3 拓扑约束的区别：前者是模型/格式兼容性，后者是网格拓扑合法性。

## 相关

- [[Fluent重叠网格-最佳实践选型]]
- [[Fluent重叠网格-拓扑约束与域连通性]]
- [[Ansys Fluent User's Guide]]
