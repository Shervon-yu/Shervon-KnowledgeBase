---
type: concept
title: Fluent欧拉壁膜-单组分薄膜与材料类型限制
question: Fluent 欧拉壁膜（EWF）的薄膜材料只能是单组分还是可多组分，允许选择哪些材料类型，膜材料与膜蒸气的密度、粘度、比热等物性可用哪些定义方法？
description: 用户指南 §29.3 与 §29.1：EWF 液膜只能为单组分；壁膜材料类型仅允许 Fluid、Droplet Particle 或 Inert Particle (fluid)；给出膜材料与膜蒸气物性的允许定义方法及各自限制。
aliases: [Film Material EWF, single-component wall film, Droplet Particle, Inert Particle fluid, 欧拉壁膜材料]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.3
    lines: "#L94082-#L94281"
related:
  - "[[Fluent欧拉壁膜-限制与不兼容功能速查]]"
  - "[[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]"
  - "[[Fluent欧拉壁膜-膜壁边界与初始条件速查]]"
  - "[[Fluent欧拉壁膜-相变模型与接触角参数速查]]"
  - "[[Fluent拉格朗日壁膜-不兼容模型与网格限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-单组分薄膜与材料类型限制

> 覆盖：《Ansys Fluent User's Guide》§29.3（#L94082-#L94281）、§29.1（#L94012-#L94043）

## 定义

欧拉壁膜模型在 Material Options 中选择 Film Material；在 Solve Momentum 启用时还可指定 Wall film Surface Tension，Solve Scalar 启用时可指定 Scalar Diffusivity（《Ansys Fluent User's Guide》§29.3，#L94168-#L94174）。**液膜只能是单组分流体，不能为多组分**（#L94178；§29.1 同述 #L94022）。

## 材料类型与物性定义（判据）

| 项目 | 允许 / 规则 | 出处 |
|---|---|---|
| 组分 | 液膜只能 single-component（单组分），不可多组分；原文强调 single-component fluid | §29.3，#L94178；§29.1，#L94022 |
| Wall film material 类型 | 必须为 **Fluid、Droplet Particle 或 Inert Particle (fluid)** 之一 | §29.3，#L94180 |
| 可定义的膜材料/膜蒸气物性 | density、viscosity、specific heat、thermal conductivity、vaporization temperature、vapor saturation pressure | §29.3，#L94182 |
| 物性定义方法 | constant；polynomial（含 piecewise linear 与 piecewise polynomial）；compressible liquid（仅对 fluid density）；user-defined（**对 fluid specific heat 不可用**）；default-method（**仅对 film vapor saturation pressure**） | §29.3，#L94186-#L94194 |

## 做法与边界

- 选择 Film Material 及定义物性位于 EWF 对话框 Model Options and Setup 标签的 Material Options 组；Scalar Diffusivity 只在 Solve Scalar 启用时出现，Wall film Surface Tension 只在 Solve Momentum 启用时出现（#L94170-#L94174）。
- “单组分”是 EWF 的模型限制；材料类型限定为 Fluid/Droplet Particle/Inert Particle (fluid)，不要把多组分混合物指定为膜材料（#L94178-#L94180）。
- UDF 不能用于 fluid specific heat；default-method 只适用于 film vapor saturation pressure（#L94192-#L94194）。
- §29.1 同时规定 EWF 仅 3D 且不兼容模型清单，见 [[Fluent欧拉壁膜-限制与不兼容功能速查]]。

## 相关

- [[Fluent欧拉壁膜-限制与不兼容功能速查]]：EWF 仅 3D、仅单组分等总限制。
- [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]：Solve Momentum/Scalar 与 Material Options 入口。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：Phase Change 的 Film Vapor Material 相关边界入口。
- [[Fluent欧拉壁膜-相变模型与接触角参数速查]]：膜蒸气与相变模型参数。
- [[Fluent拉格朗日壁膜-不兼容模型与网格限制]]：拉格朗日壁膜的对照材料/模型约束。
- [[Ansys Fluent User's Guide]]：出处原书。
