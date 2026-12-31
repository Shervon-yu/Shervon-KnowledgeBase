---
type: concept
title: Fluent欧拉壁膜-DPM撞击模型与参数速查
question: Fluent 欧拉壁膜启用 DPM Coupling 后，Wall 的 DPM Interaction 标签可选哪些颗粒-壁面撞击模型，stanton-rutland、kuhnke 与 stochastic kuhnke 分别要指定哪些参数，Particle Splashing 与 Edge Separation 各有什么附加选项？
description: 用户指南 §29.5.5：DPM Interaction 撞击模型 stanton-rutland、kuhnke、stochastic kuhnke 的各参数与对应公式；UDF 覆盖；Particle Splashing 的 DPM Wall Splash 与 Number of Splashed Particles；Allow Boundary Separation。
aliases: [stanton-rutland, kuhnke, stochastic kuhnke, DPM Wall Splash, Allow Boundary Separation, 欧拉壁膜撞击模型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.5
    lines: "#L94368-#L94591"
related:
  - "[[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]"
  - "[[Fluent欧拉壁膜-膜壁边界与初始条件速查]]"
  - "[[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]"
  - "[[Fluent欧拉壁膜-相变模型与接触角参数速查]]"
  - "[[Fluent壁膜-撞击飞溅模型与膜剥离分离选项速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-DPM撞击模型与参数速查

> 覆盖：《Ansys Fluent User's Guide》§29.5（#L94368-#L94591，含 §29.5.5）

## 定义

当 EWF 对话框选中 DPM Coupling 时，可在 Wall 对话框 Wall Film 标签的 **DPM Interaction** 标签选择颗粒-壁面撞击模型并指定模型参数（《Ansys Fluent User's Guide》§29.5.5，#L94526）。可选模型为 stanton-rutland、kuhnke、stochastic kuhnke（#L94532-#L94546）。

## 撞击模型参数表

| 模型 | 需指定的参数 | 用途 / 对应公式 | 出处 |
|---|---|---|---|
| stanton-rutland | §29.5.5 仅列模型名并指向理论指南，本小节未列必填参数 | 详见 Theory Guide The Stanton-Rutland Model | §29.5.5，#L94534 |
| kuhnke | **Ra**：壁面平均粗糙度，用于计算 $K_{cold}$ | 式 12.249 | §29.5.5，#L94540 |
| kuhnke | **Rz**：壁面平均表面粗糙度，用于计算飞溅颗粒反射角分布 | 式 12.261 | §29.5.5，#L94542 |
| kuhnke | **Critical Temperature Factor**：无量纲变量，用于确定撞击区转捩温度（impingement regime transition temperature） | 式 12.239 | §29.5.5，#L94544 |
| stochastic kuhnke | **Rz**（Wall Roughness Length）：用于由 Parameter A as a Function of Wall Roughness 插值常数 | 随后用于式 12.267 计算干壁飞溅临界 Weber 数 | §29.5.5，#L94552 |
| stochastic kuhnke | **Upper Deposition Limit Offset**：$\Delta T_{DL}$ | 式 12.264 | §29.5.5，#L94554 |
| stochastic kuhnke | **Deposition Delta T**：$\Delta T_{lim}$ | 式 12.265 | §29.5.5，#L94556 |
| stochastic kuhnke | **Laplace Number Constant**：$A_w$ | 式 12.266 | §29.5.5，#L94558 |
| stochastic kuhnke | **Partial Evaporation Ratio**：液滴处于蒸发飞溅区时，撞击后立即汽化的液相质量分数 | 质量分数定义 | §29.5.5，#L94560 |

## UDF 覆盖与附加选项

- **UDF 覆盖**：可通过 `DEFINE_IMPINGEMENT`、`DEFINE_FILM_REGIME`、`DEFINE_SPLASHING_DISTRIBUTION` 添加撞击效应；此时 UDF 设置会**覆盖**为 EWF 边界条件所选撞击/飞溅模型设置的参数（#L94562-#L94564）。
- **Particle Splashing** 已在 EWF 对话框选中时：可在 DPM Interaction 标签选 **DPM Wall Splash** 并指定 **Number of Splashed Particles**（#L94566）。
- **Edge Separation** 已在 EWF 对话框启用时：可选 **Allow Boundary Separation**，允许在不连通的内部膜壁边界处发生分离（#L94568）。

## 适用范围与边界

- 本标签的模型与参数仅在 DPM Coupling 启用时可用（#L94526）；DPM Coupling 依赖 DPM 模型已启用（#L94124-#L94126）。
- §29.5.5 未列 stanton-rutland 的必填参数，也未给各参数的默认值/范围；本页不补造（#L94534）。
- 源 md 中 UDF 名写作 `DEFINE_IM-PINGEMENT`（#L94564，疑为断行 OCR），对应 Fluent 宏名按原文语义记作 `DEFINE_IMPINGEMENT`；其余两个宏照录。
- 拉格朗日壁膜有类似的撞击/飞溅模型表，但属不同模型（LWF），可作为对照见 [[Fluent壁膜-撞击飞溅模型与膜剥离分离选项速查]]。

## 相关

- [[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]：DPM Interaction 选项与 Phase Interaction。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：Wall Film 标签的 DPM Interaction 入口。
- [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]：启用 DPM 耦合的注射要求。
- [[Fluent欧拉壁膜-相变模型与接触角参数速查]]：相变与接触角参数。
- [[Fluent壁膜-撞击飞溅模型与膜剥离分离选项速查]]：拉格朗日壁膜（LWF）同类模型对照。
- [[Ansys Fluent User's Guide]]：出处原书。
