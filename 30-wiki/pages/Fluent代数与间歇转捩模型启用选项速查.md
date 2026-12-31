---
type: concept
title: Fluent代数与间歇转捩模型启用选项速查
question: Fluent 的代数转捩模型与间歇转捩模型可挂在哪些湍流模型下，在 Viscous Model 对话框哪里启用，两者各有什么可选子项？
description: 用户指南 §15.9：代数/间歇转捩作为 Transition Options 可挂在 BSL、SST、GEKO 及 BSL/SST 的 SAS、DES、SDES、SBES 下；在 Viscous Model 的 Transition Options 启用，默认无转捩模型；gamma-algebraic 可自定义临界雷诺数关联，gamma-transport-eqn 可选横流转捩。
aliases: [Algebraic Transition Model, Intermittency Transition Model, gamma-algebraic, gamma-transport-eqn, Transition Options, Critical Reynolds Number Correlation, Include Crossflow Transition]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.9
    lines: "#L62333-#L62372"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent转捩模型选型-四种预测模型的适用与限制]]", "[[FluentTransitionSST模型设置与转捩关联UDF钩子速查]]", "[[FluentSAS启用流程与可用底层模型]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent代数与间歇转捩模型启用选项速查

> 覆盖：《Ansys Fluent User's Guide》§15.9（#L62333-#L62372）

## 定义

代数转捩（gamma-algebraic，又称 Algebraic Transition Model）与间歇转捩（gamma-transport-eqn，又称 Intermittency Transition Model）不是独立顶层模型，而是挂在指定湍流模型下的 **Transition Options**（§15.9 `#L62335`–`#L62369`）。

## P-04 启用范围与选项速查

| 项目 | 取值 / 可选 | 说明 | 出处 |
|:---|:---|:---|:---|
| 可挂载的底层湍流模型 | **BSL k-ω、SST k-ω、GEKO、Scale-Adaptive Simulation（SAS）with BSL/SST、Detached Eddy Simulation（DES）with BSL/SST、Shielded Detached Eddy Simulation（SDES）with BSL/SST、Stress-Blended Eddy Simulation（SBES）with BSL/SST** | 列表为全集；不在此列的模型不可用该转捩选项 | `#L62335`–`#L62349` |
| 启用位置 | Viscous Model 对话框的 **Transition Options** 组 → 启用 **Transition Model** | 必须与上列某个底层模型组合；**默认没有任何转捩模型激活** | `#L62351`、`#L62359` |
| Transition Model 选项 1 | **gamma-algebraic**（Algebraic Transition Model） | 可选子项：**Critical Reynolds Number Correlation**——指定自定义临界雷诺数关联式，代替内置配方 | `#L62363`–`#L62365` |
| Transition Model 选项 2 | **gamma-transport-eqn**（Intermittency Transition Model） | 可选子项：**Include Crossflow Transition**——计入横流不稳定性效应 | `#L62367`–`#L62369` |
| 近壁处理 | 组合模型使用底层湍流模型的 **y⁺-insensitive wall treatment** | 不另行选择壁面函数 | `#L62371` |
| 默认开启 | 无（默认无转捩模型） | 未启用时按底层全湍流模型求解 | `#L62359` |

## 边界与注意

- 与 Transition SST/k-kl-ω 不同，这两种模型通过 **Transition Options** 启用，而不是从 Model 列表直接选独立模型（`#L62351`、`#L62359`）。
- 可挂载 SAS 的情形见 [[FluentSAS启用流程与可用底层模型]]；SDES/SBES 的额外限制（3D 瞬态、仅 ω 基 RANS 等）见 [[FluentSDES与SBES启用条件与Update-Interval限制]]。
- 四种转捩预测路线（Transition SST、Transition k-kl-ω、代数、间歇）的选型判据见 [[Fluent转捩模型选型-四种预测模型的适用与限制]]。
- UI 截图（图15.17）不引用。

## 相关

- [[Ansys Fluent User's Guide]]：§15.9 原文。
- [[Fluent转捩模型选型-四种预测模型的适用与限制]]：选型。
- [[FluentTransitionSST模型设置与转捩关联UDF钩子速查]]：Transition SST 选项与 UDF。
- [[FluentSAS启用流程与可用底层模型]]：SAS 组合。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：底层 y⁺ 不敏感处理。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：其他公共选项。
