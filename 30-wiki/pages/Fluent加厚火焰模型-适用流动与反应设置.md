---
type: concept
title: Fluent加厚火焰模型-适用流动与反应设置
question: Fluent 的 Thickened Flame Model 可用于哪些流动状态，必须开启哪些反应设置？
description: 依据 §19.1.1.2，Thickened Flame Model 仅用于非稳态层流或 LES/DES/SAS/SBES/SDES 等湍流火焰，且必须同时启用 Species Transport 与 Volumetric Reactions。
aliases: [Thickened Flame Model, TFM applicability, 加厚火焰模型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69622-#L69656"
related: ["[[Fluent湍流模型选择要点]]", "[[Fluent湍流-化学相互作用模型选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent加厚火焰模型-适用流动与反应设置

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

Thickened Flame Model 仅可用于**非稳态层流**或**湍流（LES/DES/SAS/SBES/SDES）**火焰，并且必须在 Species Model 中同时启用 **Species Transport + Volumetric Reactions**（`#L69622-#L69656`，尤其 `#L69654`）。

## 依据

- 手册说明该模型用于非稳态层流火焰或 LES 湍流的预混/部分预混火焰（`#L69622`）。
- Important 段列明不可替代前提：仅 unsteady laminar 或 turbulent (LES/DES/SAS/SBES/SDES) flows；Species Transport + Volumetric Reactions 必开（`#L69654`）。
- 模型还需配合机制与分子输运得到正确层流火焰速度，并可 UDF hook `DEFINE_THICKENED_FLAME_MODEL`（`#L69640-#L69650`）。

## 边界

- RANS 类稳态湍流不在允许列表内；即使稳态计算，也不能按本模型使用。
- 本页只收适用条件，不把 Efficiency Function、网格点数等默认值混入断言。
- 应用前需用一维预混火焰等简单算例校验层流火焰速度/厚度（`#L69646-#L69650`）。

## 相关

- [[Fluent湍流模型选择要点]]：LES/DES 等湍流方法背景。
- [[Fluent湍流-化学相互作用模型选型]]：其他 TCI 模型路线。
- [[Ansys Fluent User's Guide]]：原书来源。
