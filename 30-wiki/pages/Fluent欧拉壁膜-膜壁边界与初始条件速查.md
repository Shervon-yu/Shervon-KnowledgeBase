---
type: concept
title: Fluent欧拉壁膜-膜壁边界与初始条件速查
question: Fluent 欧拉壁膜在 Wall 对话框 Wall Film 标签的 Boundary Type 中，Boundary Condition 与 Initial Condition 各要输入哪些量，移动壁面相对量、Flow Momentum Coupling 与 Source Terms 的条件和含义是什么？
description: 用户指南 §29.5：Wall Film 标签的 Boundary Condition、Initial Condition 输入量；移动壁相对通量与相对初始速度；Flow Momentum Coupling 的双向/单向含义；Source Terms 仅在 Initial Condition 下可用的各通量项。
aliases: [Wall Film tab, Film Mass Flux, Flow Momentum Coupling, Relative Film Momentum Flux, Initial Condition wall film, User Source Terms EWF]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.5
    lines: "#L94368-#L94591"
related:
  - "[[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]"
  - "[[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]]"
  - "[[Fluent欧拉壁膜-相变模型与接触角参数速查]]"
  - "[[Fluent欧拉壁膜-DPM撞击模型与参数速查]]"
  - "[[Fluent欧拉壁膜-与VOF耦合的启用流程]]"
  - "[[Fluent欧拉壁膜-后处理变量与启用条件速查]]"
  - "[[Fluent壁膜凝结-启用步骤与限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-膜壁边界与初始条件速查

> 覆盖：《Ansys Fluent User's Guide》§29.5（#L94368-#L94591）

## 定义

在 Wall 对话框 **Wall Film** 标签中，可为指定壁面上的液膜设置边界、初始与源项条件；勾选 **Eulerian Film Wall** 选项后 Fluent 求解器把该壁面指定为膜壁（film wall），壁膜方程只在这些指定膜壁上求解（《Ansys Fluent User's Guide》§29.5，#L94370）。输入分组为 Boundary Type、Source Terms、Phase Change、Surface Contact、DPM Interaction、VOF Interaction 六个标签（#L94374-#L94386）。

## Boundary Type 标签

| 膜条件类型 | 输入量 | 移动壁面相对量 | 出处 |
|---|---|---|---|
| Boundary Condition | 向壁膜求解域引入膜质量、动量、能量与标量：Film Mass Flux；X/Y/Z-Momentum Flux；Incoming Film Temperature；Film Passive Scalar Flux | 可选 **Relative Film Momentum Flux**，相对液膜所在壁面指定膜动量通量；仅当 Wall 对话框选 Moving Wall 和/或 Fluid 对话框选 Frame Motion 时可用 | §29.5.1，#L94414-#L94430 |
| Initial Condition | 壁膜初始状态：Film Height；X-Velocity、Y-Velocity、Z-Velocity；Film Temperature；Film Passive Scalar | 可选 **Relative Initial Film Velocity**，相对液膜所在壁面指定初始速度；仅当 Moving Wall 和/或 Frame Motion 时可用 | §29.5.1，#L94434-#L94446 |

**Flow Momentum Coupling**（对 Boundary Condition 与 Initial Condition 均适用）：选中 → 液膜与气相在气液界面共享同一速度，采用双向耦合；清除 → 气膜与气相仅单向耦合，即气相冲击液膜，而液膜不影响气相主流（#L94448）。

## Source Terms 标签

- **Sources Terms 标签只在 Initial Condition 下可用**（#L94452）。
- 选中 **User Source Terms** 后，可为液膜 continuity、momentum、energy、passive scalar 方程添加额外源项：Mass Flux；X-Momentum Flux、Y-Momentum Flux、Z-Momentum Flux；Heat Flux；Scalar Flux（#L94460-#L94468）。

## 适用范围与边界

- 壁膜方程仅在指定为 film wall 的壁面求解；未勾选 Eulerian Film Wall 的壁面不求解液膜，其与膜壁边缘相接时的边界处理见 [[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]]（#L94370、#L94372）。
- 移动壁相对通量/相对初始速度只在 Moving Wall 与/或 Frame Motion 条件下出现；其参考对象是液膜所在壁面（#L94426-#L94432、#L94446）。
- 原文未给出上述输入量的默认值或范围；本页只记录输入项与耦合含义（#L94414-#L94468）。
- 相变、接触角、DPM 撞击、VOF 耦合属于同一 Wall Film 标签下的其他子标签，分别在关联页展开（#L94376-#L94386）。

## 相关

- [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]：边界条件在总流程中的第 4 步。
- [[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]]：膜壁边缘的对称/周期/出口处理。
- [[Fluent欧拉壁膜-相变模型与接触角参数速查]]：Phase Change 与 Surface Contact 标签。
- [[Fluent欧拉壁膜-DPM撞击模型与参数速查]]：DPM Interaction 标签模型参数。
- [[Fluent欧拉壁膜-与VOF耦合的启用流程]]：VOF Interaction 标签入口步骤。
- [[Fluent欧拉壁膜-后处理变量与启用条件速查]]：这些输入/开关对应的后处理变量。
- [[Fluent壁膜凝结-启用步骤与限制]]：拉格朗日壁膜凝结边界对照。
- [[Ansys Fluent User's Guide]]：出处原书。
