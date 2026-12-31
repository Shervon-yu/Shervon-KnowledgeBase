---
type: concept
title: Fluent湍流模型对话框-默认值与适用条件速查
question: Fluent 2024 R2 的 Viscous Model 对话框可选择哪些模型，RNG、RSM、LES 等选项有哪些默认值和启用条件？
description: 依据 §51.4.3，速查 Viscous 模型列表、LES 仅 3D、RNG Differential Viscosity 默认关闭、RSM Wall BC from k Equation 默认开启、CCORNER 默认 1 等。
aliases: [Viscous Model Dialog Box, Fluent湍流模型, RNG Differential Viscosity Model, Wall BC from k Equation, CCORNER]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.4 Models Task Page
    lines: "#L134468-#L141595"
  - book: Ansys Fluent User's Guide
    section: §51.4.3 Viscous Model Dialog Box
    lines: "#L135280-#L136137"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent辐射模型对话框-默认值与出现条件速查]]"
  - "[[Fluent组分模型对话框-默认值与条件速查]]"
  - "[[Fluent离散相模型对话框-默认值与条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent求解方法任务页-格式默认值与出现条件速查]]"
supersedes: []
updated: 2026-12-31
---

# Fluent湍流模型对话框-默认值与适用条件速查

> 覆盖《Ansys Fluent User's Guide》§51.4.3（`#L135280-#L136137`）。本页按 Viscous Model 对话框中的模型、子选项和选项名查键值；各湍流模型理论推导与选型建议不在本页。

## 查询对象与口径

- 模型列表、各模型组选项与通用 Options 都在 Viscous Model 对话框中；不同模型组条件出现不同子项（`#L135300-#L135654`）。
- 表中“默认”只取原文明确给出的默认状态；其他只列可选值与条件。

## 键值表：模型与子选项

| 键（模型/选项） | 取值或默认 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Models | Inviscid；Laminar；Spalart-Allmaras；k-epsilon（Standard/RNG/Realizable）；k-omega（Standard/GEKO/BSL/SST）；Transition k-kl-omega；Transition SST；Reynolds Stress（Linear Pressure-Strain/Quadratic Pressure-Strain/Stress-Omega/Stress-BSL）；SAS；DES；LES | **LES 仅 3D** 可用 | `#L135300-#L135344` |
| Spalart-Allmaras → Production | Vorticity-Based；Strain-Vorticity-Based | SA 模型选项 | `#L135346-#L135356` |
| RNG → Differential Viscosity Model | **默认关闭** | RNG k-ε 选项，默认不启用 | `#L135382` |
| Swirl Dominated Flow | 开关 | 仅 3D 或 2D axisymmetric swirl 可用；RNG 选项 | `#L135386` |
| Low-Re Corrections | 开关 | 仅部分 k-ω 与 stress-omega RSM 模型可用 | `#L135414-#L135418` |
| Shear Flow Corrections | 开关 | 仅 standard k-ω 与 stress-omega RSM 可用 | `#L135420` |
| Transition SST → Roughness Correlation | 开关，含 Geometric Roughness Height | 仅 Transition SST 可用 | `#L135422-#L135428` |
| RSM → Wall BC from k Equation | **默认开启** | RSM 壁面边界条件来自 k 方程 | `#L135458` |
| RSM → Wall Reflection Effects | 开关 | 与 Quadratic Pressure-Strain 不并存 | `#L135462` |
| Near-Wall Treatment → Menter-Lechner | 可选 | 仅 k-epsilon 模型可用 | `#L135558` |
| Viscous Heating | 开关 | 仅 energy 方程启用时出现 | `#L135574` |
| Low-Pressure Boundary Slip | 开关 | 仅 laminar 模型可用 | `#L135588` |
| Buoyancy Effects | 开关 | 仅非等温且 Operating Conditions 设非零重力时可用 | `#L135592` |
| Curvature Correction → CCORNER | **默认 1** | Curvature Correction 的常数系数 | `#L135616` |
| Mixture Drift Force | 开关 | 仅 Mixture 多相+Slip Velocity 可用 | `#L135626` |
| Turbulence Multiphase Model | **Mixture 默认**；Dispersed；Per Phase | 仅 Eulerian 多相模型出现 | `#L135654` |

## 未定项与边界

- LES 子格子模型、DES 的 RANS 模型、GEKO 系数、Transition 选项与壁面函数列表在原文中为逐项选项说明；本表只收有明确条件/默认值的行，未把无默认值的下拉项伪造为默认。
- `Wall BC from k Equation` 的“默认开启”与 `Wall Reflection Effects` 的条件见 RSM 选项段（`#L135458-#L135462`）；模型理论不在本页范围。

## 相关

- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent辐射模型对话框-默认值与出现条件速查]]
- [[Fluent组分模型对话框-默认值与条件速查]]
- [[Fluent离散相模型对话框-默认值与条件速查]]
- [[Fluent求解方法任务页-格式默认值与出现条件速查]]
- [[Ansys Fluent User's Guide]]
