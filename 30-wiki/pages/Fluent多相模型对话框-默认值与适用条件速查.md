---
type: concept
title: Fluent多相模型对话框-默认值与适用条件速查
question: Fluent 2024 R2 的 Multiphase Model 对话框各页签中，模型选项、相定义与相间作用力有哪些默认值、限制和出现条件？
description: 依据 §51.4.1，速查多相模型与求解器/网格条件、Apply 规则、Transition Factor 0.75、Friction/Packing 默认值及 Virtual Mass 等选项。
aliases: [Multiphase Model Dialog Box, Fluent多相模型, Multiphase 默认值, Transition Factor, Virtual Mass Implicit Options]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.4 Models Task Page
    lines: "#L134468-#L141595"
  - book: Ansys Fluent User's Guide
    section: §51.4.1 Multiphase Model Dialog Box
    lines: "#L134678-#L135249"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent湍流模型对话框-默认值与适用条件速查]]"
  - "[[Fluent辐射模型对话框-默认值与出现条件速查]]"
  - "[[Fluent组分模型对话框-默认值与条件速查]]"
  - "[[Fluent离散相模型对话框-默认值与条件速查]]"
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent材料物性-默认值与本地数据库生效规则速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent多相模型对话框-默认值与适用条件速查

> 覆盖《Ansys Fluent User's Guide》§51.4.1（`#L134678-#L135249`）。本页只整理 Multiphase Model 对话框内按页签/控件查“默认值、取值、出现条件”的键值；多相模型选型与多相流理论不在本页。

## 查询对象与口径

- 对话框含 Models、Phases、Phase Interaction、Forces、Heat/Mass/Reactions、Interfacial Area、Discretization、Model Transition、Population Balance 等页签（`#L134678-#L134692`）。
- 原文明确规则：**在当前页签改动后、进入下一 tab 前应先点 Apply**，否则相关模型/设置可能不生效（`#L134686-#L134692`）。

## 键值表：Models 与体积分数

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Model | Off；VOF；Mixture；Eulerian；Wet Steam；Dense Discrete Phase Model | **VOF、Mixture、Eulerian 均仅 pressure-based**；用 General Turbo Interfaces 时只剩 Wet Steam | `#L134710-#L134726` |
| Number of Eulerian Phases | 整数 | **最多 20** 个 Eulerian 相 | `#L134730-#L134732` |
| Coupled Level Set + VOF | 可选 | VOF 子选项 | `#L134734` |
| Volume Fraction Parameters | Explicit；Implicit | 仅 VOF/Eulerian 显示 | `#L134750-#L134768` |
| Volume Fraction Cutoff | 填 lower cutoff | **仅 Explicit**；lower cutoff 以下体积分数置 0，upper cutoff=1−lower cutoff | `#L134756-#L134762` |
| Courant Number（near free surface） | 数值 | 仅 Explicit 可用 | `#L134764-#L134766` |
| Slip Velocity | 开关 | 开启后才可设 Flow Regime Modeling | `#L134772-#L134778` |
| Regime Transition | AIAD；GENTOP | 仅 Eulerian 多相模型 | `#L134788-#L134788` |
| Dense Discrete Phase Model | 开关 | **启用时自动开启 DPM** | `#L134796-#L134800` |
| Implicit Body Force | 开关 | 体力形式选项 | `#L134802` |
| Open Channel Wave BC | 条件项 | **不适用于 axisymmetric** | `#L134834-#L134842` |
| Interface Modeling Type | Sharp；Dispersed；hybrid Sharp/Dispersed | 界面建模选项 | `#L134842-#L134850` |
| Interfacial Anti-Diffusion | 开关 | 仅 Sharp 界面类型可用 | `#L134846` |

## 键值表：Phases、颗粒与相间作用力

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Primary/Secondary 相角色 | 创建时指定 | **不能**把 primary 改为 secondary 或反之 | `#L134876` |
| Phase Material 下拉 | 材料列表 | 在 DDPM 模型下不可用 | `#L134898-#L134900` |
| Transition Factor | **默认 0.75** | 对应 closest-monosized sphere packing 因子 4/3；可常数或 UDF；仅 DDPM | `#L134936-#L134938` |
| Granular Viscosity | **默认 constant** | 颗粒黏度模型选项 | `#L134972-#L134974` |
| Solids Bulk Viscosity | **默认 constant** | 固相体积黏度选项 | `#L134974-#L134976` |
| Frictional Viscosity | **默认 none**（忽略摩擦黏度） | 摩擦黏度模型选项 | `#L134976-#L134978` |
| Frictional Packing Limit | **默认 0.61** | 摩擦堆积极限 | `#L134980` |
| Solids Pressure | lun-et-al；syamlal-obrien；ma-ahmadi；user-defined | 固相压力模型 | `#L134984-#L135000` |
| Packing Limit | **默认约 0.63** | 单分散球 packing limit | `#L135010-#L135012` |
| Virtual Mass Implicit Options | **默认采用完整 virtual mass force 的模型**；Option 2/3 为截断形式 | 虚质量隐式选项 | `#L135094-#L135096` |
| Surface Tension Force Model | CSF；CSS | CSF 用于 VOF/Eulerian，CSS 为替代模型 | `#L135098-#L135110` |

## 未定项与边界

- 原文对 Interfacial Area 的 kernel 下拉只列可选值（none、constant、hibiki-ishii、ishii-kim、yao-morel、UDF 等），未给出统一默认值；本页不把任何一项写成默认。
- 原文对 Heat/Mass/Reactions、Discretization、Model Transition、Population Balance 页签多为选项存在性说明；本页仅收可核对的条件与默认值，未收全部组合。

## 相关

- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Fluent湍流模型对话框-默认值与适用条件速查]]
- [[Fluent辐射模型对话框-默认值与出现条件速查]]
- [[Fluent组分模型对话框-默认值与条件速查]]
- [[Fluent离散相模型对话框-默认值与条件速查]]
- [[Fluent材料物性-默认值与本地数据库生效规则速查]]
- [[Ansys Fluent User's Guide]]
