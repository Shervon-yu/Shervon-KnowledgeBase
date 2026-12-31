---
type: concept
title: Fluent组分模型对话框-默认值与条件速查
question: Fluent 2024 R2 的 Species Model 对话框有哪些燃烧模型选项，默认值及使用条件分别是什么？
description: 依据 §51.4.18，速查 Non-Premixed/Premixed/Partially Premixed/PDF 的湍流+压力基条件，Aggressiveness 0.5、Cell Temperature Threshold 200 K、Colin、Peters 等默认值。
aliases: [Species Model Dialog Box, Fluent组分模型, Aggressiveness Factor, Stiff Chemistry Solver, Flame Speed Model]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.4 Models Task Page
    lines: "#L134468-#L141595"
  - book: Ansys Fluent User's Guide
    section: §51.4.18 Species Model Dialog Box
    lines: "#L137288-#L138263"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent湍流模型对话框-默认值与适用条件速查]]"
  - "[[Fluent辐射模型对话框-默认值与出现条件速查]]"
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent离散相模型对话框-默认值与条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent组分模型对话框-默认值与条件速查

> 覆盖《Ansys Fluent User's Guide》§51.4.18（`#L137288-#L138263`）。本页按 Species Model 对话框的模型、反应选项与燃烧子模型控件查条件/默认值；PDF 建表、火焰面参数与 NOx/Soot 子对话框不在本页。

## 查询对象与口径

- Species Model 对话框由 Model 单选、Reactions、Options、EDC/Flame Speed/Non-Premixed/Premixed/PDF Transport 等条件区组成；各区的出现依赖所选 Model 与上游选项（`#L137288-#L137530`）。
- 本页所列默认值均来自原文显式 default 表述；仅列选项而无默认值者注明“选项”。

## 键值表：模型、反应与条件出现

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Non-Premixed Combustion | 可选模型 | **仅 turbulent flows + pressure-based solver** | `#L137328` |
| Premixed Combustion | 可选模型 | **仅 turbulent flows + pressure-based solver** | `#L137334` |
| Partially Premixed Combustion | 可选模型 | **仅 turbulent flows + pressure-based solver** | `#L137338` |
| Composition PDF Transport | 可选模型 | **仅 turbulent flows + pressure-based solver** | `#L137342` |
| Reactions 区 | Volumetric；Wall Surface；Particle；Electrochemical | 整个区仅选 Species Transport 或 Composition PDF Transport 时出现；Volumetric 开启后其余项才可出现 | `#L137346-#L137362` |
| Aggressiveness Factor | **默认 0.5** | 控制稳健性与收敛速度，范围 0–1：0 最稳健但收敛最慢 | `#L137384` |
| Stiff Chemistry Solver | 开关 | 仅选 Finite-Rate/No TCI 或 Eddy-Dissipation Concept 时出现 | `#L137392` |
| CHEMKIN-CFD Solver | 开关 | 仅选 Finite-Rate/No TCI 或 Eddy-Dissipation Concept 时出现 | `#L137396` |
| Cell Temperature Threshold | **默认 200 K** | 仅 Stiff Chemistry Solver 启用时可用；低于该温度的单元化学反应速率置 0 | `#L137524` |
| EDC → Constant Coefficients | **默认**（Standard EDC 模型） | EDC 选项组 | `#L137510` |
| EDC → Cmix | **Dynamic Cmix 默认** | Constant 时用指定 C_xi、C_tau；动态时按 TG 式计算 Cmix | `#L137542-#L137550` |
| Thickened Flame → Efficiency Function | none；**Colin 默认**；Charlette | 仅 Thickened Flame Model 启用时该组出现 | `#L137546-#L137550` |
| Flame Speed Model | **Peters model 默认启用** | 仅 Premixed/Partially Premixed 且 C Equation/G Equation 时出现 | `#L138052-#L138090` |
| Strained Laminar Flame Speed → heat loss points | **默认 1** | 仅 Strained Laminar Flame Speed 启用；1 对应 adiabatic strained flame speed | `#L138132-#L138136` |
| Mixture Fraction/PDF 表 | 条件参数 | 仅 Composition PDF Transport 或 Non-Premixed/Partially Premixed 的相应选项组出现 | `#L137562-#L138263` |

## 未定项与边界

- 大量 Non-Premixed/PDF 表、Flamelet 数、Progress Variable 等参数随具体子模型出现，原文中未给统一默认值；本表不逐项伪造默认。
- 原文中的化学动力学方程编号（如 Eq.7.44/7.45）是 Theory Guide 引用，不在本页复制公式。

## 相关

- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent湍流模型对话框-默认值与适用条件速查]]
- [[Fluent辐射模型对话框-默认值与出现条件速查]]
- [[Fluent离散相模型对话框-默认值与条件速查]]
- [[Ansys Fluent User's Guide]]
