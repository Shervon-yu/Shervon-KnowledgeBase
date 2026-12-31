---
type: concept
title: Fluent多相流模型启用选项与体积分数离散格式速查
question: Fluent 多相流模型启用入口与各模型输入项有哪些，不同模型与界面类型下体积分数可选哪种离散格式？
description: 多相流模型启用与 VOF/Mixture/Eulerian 输入项、表 26.1 各模型×界面类型的体积分数离散格式、共形网格与零厚度壁面限制及 Rocky/Workspaces 延伸。
aliases: ["多相流模型启用", "体积分数离散格式选择", "Geo-Reconstruct"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.1
    lines: "#L85036-#L85269"
related: ["[[Fluent多相流体积分数格式与界面建模类型选型]]", "[[Fluent多相流模型设置流程与体积分数格式]]", "[[Ansys Fluent User's Guide]]", "[[Fluent体积分数截断与专家选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相流模型启用选项与体积分数离散格式速查

> 覆盖：《Ansys Fluent User's Guide》（#L85036-#L85269）。页型：P-04 查表页。

## 查询对象与口径
查询键为模型类型、界面建模类型与离散格式选项；值取自 §26.2.1–§26.2.2.2 与表 26.1。

## 键值表


### 模型启用与各模型输入（§26.2.1，`#L85036-#L85112`）

- 在 Multiphase Model 对话框 Models 标签选择 Volume of Fluid、Mixture 或 Eulerian；切换标签前须先点 **Apply**，否则其他标签可能不出现相关模型、设置可能丢失（`#L85038-#L85046`）。
- 相数最多 **20**（`#L85112`）。VOF 输入：相数、可选 Coupled Level Set + VOF、体积分数格式及参数、可选明渠/波浪子模型、界面建模类型与选项、Expert Options、Implicit Body Force（`#L85056-#L85068`）。Mixture 输入：相数、可选 Slip Velocity、格式、界面类型、Expert Options、Implicit Body Force（`#L85078-#L85088`）。Eulerian 输入：相数、可选 DDPM、Boiling、Multi-Fluid VOF（界面类型仅开启 Multi-Fluid VOF 时可用）、格式、Expert Options（`#L85098-#L85110`）。

### 体积分数离散格式选择表（§26.2.2.2，`#L85224-#L85269`）

| 模型/界面类型 | 隐式格式 | 显式格式 |
|:--|:--|:--|
| VOF 或带 Multi-Fluid VOF 的 Eulerian，Sharp | Compressive、BGM（仅稳态）、Modified HRIC | Geo-Reconstruct、CICSAM、Compressive、Modified HRIC |
| VOF/带 Multi-Fluid VOF 的 Eulerian，Sharp/Dispersed | Compressive、Modified HRIC | （同 Sharp 行所列为准，表 26.1 此处未列） |
| VOF/带 Multi-Fluid VOF 的 Eulerian，Dispersed | First Order Upwind、Second Order Upwind、QUICK | First Order Upwind、QUICK |
| Eulerian（无 Multi-Fluid VOF） | First Order Upwind、QUICK、Modified HRIC | 另加 Compressive |
| Mixture，Sharp/Dispersed | Compressive、Modified HRIC | — |
| Mixture，Dispersed | First Order Upwind、QUICK | — |

- **Geo-Reconstruct** 是基于几何信息的界面追踪格式，最精确但最贵，是差质量网格上的首选；CICSAM、Modified HRIC、Compressive 为基于代数信息的界面捕获格式（`#L85255-#L85257`）。
- **Donor-Acceptor** 仅适用于四边形/六面体网格，已视为过时、默认不在 GUI 出现，可用 TUI `solve/set/advanced/showall-discretization-schemes` 显示（`#L85259`）。
- 几何重构与 donor-acceptor 在共形网格上使用时，域内不得有双侧（零厚度）壁面，须劈开（slit）处理（`#L85261-#L85267`）。

### 延伸

- DEM 颗粒侧的操作入口与耦合设置见 Rocky User Manual。
- Workspaces 环境中涉及多相流/材料加工的算例流程见 Fluent Workspaces Tutorials。
- Workspaces 界面、仿真设置与后处理参考见 Fluent Workspaces User's Guide。

## 相关
- [[Fluent多相流体积分数格式与界面建模类型选型]]
- [[Fluent多相流模型设置流程与体积分数格式]]
- [[Ansys Fluent User's Guide]]
