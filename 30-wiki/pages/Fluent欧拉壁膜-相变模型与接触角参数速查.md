---
type: concept
title: Fluent欧拉壁膜-相变模型与接触角参数速查
question: Fluent 欧拉壁膜 Wall Film 标签的 Phase Change 与 Surface Contact 中，三种相变模型分别要输入什么，Film Contact Angle 部分润湿模型的平均接触角、相对标准差、接触角力系数各允许多大范围，UDF 返回值单位是什么？
description: 用户指南 §29.5：Phase Change 三模型 diffusion-balance、wall-boundary-layer、user-defined 的输入与速率单位；部分润湿 Mean Contact Angle（0–180°）、Relative Standard Deviation（0–50%）、Contact Angle Force Beta（0–10）。
aliases: [diffusion-balance, wall-boundary-layer, Film Contact Angle, Mean Contact Angle, Contact Angle Force Beta, EWF phase change]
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
  - "[[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]]"
  - "[[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]"
  - "[[Fluent欧拉壁膜-DPM撞击模型与参数速查]]"
  - "[[Fluent壁膜凝结-启用步骤与限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-相变模型与接触角参数速查

> 覆盖：《Ansys Fluent User's Guide》§29.5（#L94368-#L94591）

## 定义

在 EWF 对话框中启用 Phase Coupling 后，可在 Wall 对话框 Wall Film 标签的 **Phase Change** 与 **Surface Contact** 子标签指定膜相变模型和部分润湿接触角参数（《Ansys Fluent User's Guide》§29.5，#L94470-#L94520）。

## Phase Change 子标签

前提：先在 EWF 对话框选中 Phase Change 选项（该选项仅在 species 模型启用时可用，#L94262），再在所选膜壁勾选 **Film Phase Change**，选择 Phase Change Model 并给参数（#L94472）。

| 相变模型 | 需指定的参数 | 输入规则 | 出处 |
|---|---|---|---|
| diffusion-balance | Condensation Constant、Vaporization Constant | — | §29.5.3，#L94482-#L94484 |
| wall-boundary-layer | **无需用户输入**（No user input required） | — | §29.5.3，#L94486-#L94488 |
| user-defined | Condensation Rate、Vaporization Rate | 可用常数、参数或 profile UDF；凝结与蒸发速率都必须指定为正值，单位 kg/s | §29.5.3，#L94490-#L94492 |

## Surface Contact 子标签（Film Contact Angle 部分润湿）

前提：仅对带 Initial Condition 的算例；且需在 EWF 对话框选中 Surface Tension 选项（#L94500）。随后在 Surface Contact 标签选 Film Contact Angle 启用部分润湿模型，并在 Contact Angle Parameters 组指定（#L94498-#L94518）：

| 参数 | 允许范围 / 规则 | 出处 |
|---|---|---|
| Mean Contact Angle（$\theta_m$） | 输入范围 **0 到 180 度**；也可用 profile UDF，UDF 必须返回处于上述范围内、单位为**弧度**的接触角 | §29.5.4，#L94508-#L94510 |
| Relative Standard Deviation | 输入范围 **0 到 50%** | §29.5.4，#L94512-#L94514 |
| Contact Angle Force Beta | 输入范围 **0 到 10** | §29.5.4，#L94516-#L94518 |

## 适用范围与边界

- Phase Change 仅在 species 模型启用后可用；Film Phase Change 还需在 EWF 对话框开启 Phase Change 并在所选膜壁勾选（#L94262、#L94472）。
- Surface Contact 的 Film Contact Angle 需要同时满足：算例有 Initial Condition，且在 EWF 对话框选中了 Surface Tension（#L94500）。
- 单位口径：Mean Contact Angle UI 输入为角度（0–180°），而 profile UDF 返回弧度；速率用 kg/s 且为正（#L94492、#L94510）。
- 原文未给出各常数的默认值或更多模型方程；本页不补造。

## 相关

- [[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]：Phase Change 总开关与 Film Vapor Material。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：Wall Film 标签总览与 Initial Condition。
- [[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]]：膜壁边缘边界。
- [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]：DPM 注射与材料要求。
- [[Fluent欧拉壁膜-DPM撞击模型与参数速查]]：DPM Interaction 参数。
- [[Fluent壁膜凝结-启用步骤与限制]]：拉格朗日壁膜凝结模型对照。
- [[Ansys Fluent User's Guide]]：出处原书。
