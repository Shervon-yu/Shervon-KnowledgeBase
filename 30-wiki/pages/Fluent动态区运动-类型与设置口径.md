---
type: concept
title: Fluent动态区运动-类型与设置口径
question: Fluent 动态网格有哪些运动类型（Stationary、Rigid Body、Deforming、User-Defined、System Coupling、Intrinsic FSI），Cell Height、Relative Motion、Feature Detection 与 Solution Stabilization 各在何时用？
description: 依据 Fluent 2024 R2 §13.6.9，Dynamic Mesh Zones 可赋六类运动：Stationary、Rigid Body、Deforming、User-Defined、System Coupling Motion、Intrinsic FSI；可设 Cell Height 与 Feature Detection；Solution Stabilization 只改收敛速率。
aliases: [Dynamic Mesh Zones, 动态区运动, Stationary, Rigid Body, Deforming, User-Defined, Solution Stabilization, Cell Height, Solid-Body Kinematics]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.9
    lines: "#L57151-#L57602"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent六自由度求解器-属性设置与单自由度约束]]", "[[Fluent动网格-特征检测与特征角口径]]", "[[Fluent动态分层-分裂坍塌判据与适用条件]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动态区运动-类型与设置口径

## 单点断言

在 Dynamic Mesh → Create/Edit...（即 Dynamic Mesh Zones 对话框）中为每个参与更新的 cell zone / face zone 指定运动属性，运动类型共六类：**Stationary、Rigid Body、Deforming、User-Defined、System Coupling Motion、Intrinsic FSI**；未赋运动属性的 zone 默认静止、不参与网格更新（§13.6.9，`#L57151-#L57602`）。

## 各类型要点

- **Stationary**：可显式声明以排除其节点（如 cell zone 整体作刚体运动而其中部分边界不运动）；face zone 可给相邻 zone 的 Cell Height（仅用于分层，对重网格无效，常数或 DEFINE_DYNAMIC_ZONE_PROPERTY UDF）；强 FSI 可开 Solution Stabilization。
- **Rigid Body**：Motion UDF/Profile 下拉可选 motion definition（带 motion:: 前缀）、profile 或 UDF；In-Cylinder 下内置 piston-full/piston-limit；Six DOF 组设 On 并选 Six DOF UDF/Properties（Passive 不计受力）；须给初始 COG 与 Rigid Body Orientation；Relative Motion + Relative Zone 可相对另一刚体运动。
- **Deforming**：给几何（平面、圆柱等）与光顺/重网格参数（Dynamic Mesh Zones 的 Meshing 与 Geometry Definition 页）。
- **User-Defined**：用 DEFINE_GRID_MOTION；可设 Relative Motion 相对刚体 cell zone，此时 UDF 须用 NODE_COORD_NEST，GUI 上须先建相对运动的刚体 zone 再建 user-defined zone；可给 Cell Height（分层）、Deform Adjacent Boundary Layer with Zone（边界层光顺）、3D 局部面重网格（Local）与局部 Maximum Skewness、Feature Detection、强 FSI 的 Solution Stabilization；界面仅一侧给 UDF 时默认运动传递到另一侧。
- **System Coupling Motion**：类型选 System Coupling；可给 Cell Height 与 stabilization；未参与耦合时等同 Stationary。
- **Intrinsic FSI**：仅启用结构模型时可用；选紧邻流体侧的 wall/wall-shadow；可用 BL 光顺与 stabilization。

## Solution Stabilization

- 在连续方程引入边界源系数以增大矩阵对角优势：体积型 $a_{ij,s}=a_{ij}+K\,V$（式 13.32），系数型（默认）$a_{ij,s}=a_{ij}+K\,a_{ij}$（式 13.33）。
- 仅当 Scale Factor $K$ 非零才生效；只影响收敛速率、不影响收敛后的解；更常用于六自由度与 System Coupling，不建议用于 interior zone。

## 固体运动运动学（Solid-Body Kinematics）

- 按 COG 位置与姿态给定运动（cell/face zone 皆可）；profile 字段含 time（秒）或 crank angle（度，仅缸内）、position (x,y,z)、linear velocity、angular velocity、orientation。
- 2D 与非六自由度 3D 每步按 $x_{c.g.}^{n+1}=x_{c.g.}^{n}+v\,\Delta t$、$\theta^{n+1}=\theta^{n}+\Omega\,\Delta t$ 更新（式 13.34）；欧拉角须用 DEFINE_CG_MOTION UDF；旋转更新见式 13.35–13.39。
- 运动定义（motion definition）见第 11 章 Measuring Motion Definitions。

相关：[[Fluent六自由度求解器-属性设置与单自由度约束]]、[[Fluent动网格-特征检测与特征角口径]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
