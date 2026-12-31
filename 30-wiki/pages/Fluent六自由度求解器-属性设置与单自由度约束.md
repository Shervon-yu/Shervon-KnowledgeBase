---
type: concept
title: Fluent六自由度求解器-属性设置与单自由度约束
question: Fluent 六自由度（Six DOF）求解器如何设置物体的质量、转动惯量与初始姿态，One DOF 与弹簧/约束选项各限制什么？
description: 依据 Fluent 2024 R2 §13.6.5，Six DOF 求解器由绕物体重心 COG 的流体动力与力矩积分推进刚体运动；每个动态 zone 对象须给 Mass 与 Inertia Tensor（相对 COG 与 Rigid Body Orientation）；可用 One DOF 约束为仅平动或仅绕指定轴的转动，并用 Hooke 弹簧/约束限制位置与角度范围。
aliases: [Six DOF, 六自由度, 6DOF, One DOF, Six DOF Properties, 刚体运动求解器]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.5
    lines: "#L56703-#L56778"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动态区运动-类型与设置口径]]", "[[Fluent动网格隐式更新-收敛判据与限制]]", "[[Fluent动网格接触检测-邻近阈值与阻断方式]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent六自由度求解器-属性设置与单自由度约束

## 单点断言

Six DOF 求解器让一个或多个刚体的网格运动由流场计算出的力与力矩决定：Fluent 在每个时间步对物面压力与剪切应力做数值积分得流体动力与力矩（作用在重心 COG），再加上喷射力、推力、弹簧回复力矩等；**每个六自由度对象必须提供 Mass 与 Inertia Tensor，惯性张量相对 Dynamic Mesh Zones 中指定的 COG 与 Rigid Body Orientation**（§13.6.5，`#L56703-#L56778`）。

## 设置要点

- 在 Dynamic Mesh Zones 的 Six DOF 选项卡把 Six DOF 设为 On 并选 Six DOF UDF/Properties；对象可由多个 cell zone 组成，但每个对象只能关联一套六自由度属性（或一个 UDF）；Passive 表示该 zone 只运动、不计受力（见 [[Fluent动态区运动-类型与设置口径]]）。
- Six DOF Properties 设置（`#L56703` 起）：Mass；Inertia Tensor（绕 COG 的惯性张量分量）；也可通过 User-Defined 由 DEFINE_SDOF_PROPERTIES 定义质量、惯性、外力与外力矩。
- **One DOF Translation**：物体只沿一个方向平动；**One DOF Rotation**：只绕指定轴转动，转动惯量相对 Center of Rotation（默认 COG）；转轴用原点和方向定义，2D 中轴向限 ±z。
- **Hooke 弹簧**：平动弹簧（拉压）或转动扭簧；回复力矩/力 = Constant × 距初始位置的位移/角位移；Preload 为恒加预载（可正可负）；初始位置为创建动态 zone 时的位置。
- **约束**：可限制平动位置范围或转动角度范围（Reference Point / Reference Angle），越界夹在限制处。
- Strong Fluid-Structure Interaction 组：建议启用 Implicit Update（见 [[Fluent动网格隐式更新-收敛判据与限制]]），必要时启用 Solution Stabilization。
- Six DOF 选项卡（Dynamic Mesh 任务页）：重力加速度、Write Motion History（每物体写运动历史，文件名自动附加属性集或 UDF 名并以 .6dof 结尾）。

相关：[[Fluent动态区运动-类型与设置口径]]、[[Fluent动网格隐式更新-收敛判据与限制]]、[[Fluent动网格接触检测-邻近阈值与阻断方式]]。
