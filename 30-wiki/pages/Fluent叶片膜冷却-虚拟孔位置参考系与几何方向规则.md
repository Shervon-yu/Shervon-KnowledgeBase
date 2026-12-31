---
type: concept
title: Fluent叶片膜冷却-虚拟孔位置参考系与几何方向规则
question: Fluent 叶片膜冷却的虚拟孔位置从什么文件导入，稳态/瞬态下参考系如何选，孔的朝向为什么会使圆柱孔显示为椭圆或在边界上变形？
description: §14.7.1：孔中心由 .csv profile 每行一个 (x,y,z) 导入，Interpolation Method 保持 constant。稳态用 global；瞬态随动叶片需选跟踪转子 cell zone 的参考系。孔形由孔方向投影到局部边界决定，非垂直入射的圆柱可呈椭圆。
aliases: [Blade Film Cooling, BFC, 叶片膜冷却, virtual hole, Boundary Geometry, 虚拟孔]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.7（整节）
    lines: "#L59988-#L60319"
  - book: Ansys Fluent User's Guide
    section: §14.7.1 Specifying the Virtual Hole Geometry（位置与几何部分）
    lines: "#L60014-#L60132"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent膜冷却孔-流量温度与总压边界选项]]", "[[Fluent膜冷却BoundaryInterface-创建与运行限制]]", "[[Fluent涡轮机械专用数值TSN-启用条件与内置设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent叶片膜冷却-虚拟孔位置参考系与几何方向规则

## 定义

叶片膜冷却（Blade Film Cooling，BFC）在 Fluent 中用 **Boundary Interface** 实现：在已有边界网格上创建虚拟孔（virtual holes），把孔当作入口或出口并设对应边界条件，不必为每个孔重新建模剖分网格；孔可移动及改变尺寸/形状而无需昂贵重划分（§14.7 #L60000）。启用对象：先 `Domain → Turbomachinery → Turbo Models` 勾选 **Turbo Models**，Outline View 会出现 Boundary Interfaces（#L60018-#L60044）。

## 孔位置 Profile 的规则（§14.7.1 #L60046-#L60066）

- 从 `.csv` profile 导入孔中心位置；每数据行代表一个孔，给 `(x, y, z)`，额外列可给每孔的流动数据。
- `Interpolation Method` 应保持默认的 **constant**。
- `Reference Frame` 决定孔位置随模拟如何运动：

| 场景 | 参考系选择 |
|---|---|
| 稳态 | global |
| 瞬态，孔连到静止 cell zone（如 stator row） | global |
| 瞬态，孔连到运动 cell zone（如 rotor），希望孔随转子经过仍保持静止（例如 shroud cooling） | global |
| 瞬态，孔用于冷却运动的转子叶片 | 选一个跟踪转子 cell zone 的参考系（孔在旋转系中静止、随转子移动） |

- 孔坐标不必精确落在网格表面上，Fluent 用容差（tolerance）把孔定位到边界；孔离表面太远则定位不到并被忽略。
- 一个 `.csv` 文件可包含多个孔定义 profile（#L60064-#L60066）。

## 几何定义中的朝向与形状（#L60068-#L60132）

进入 `Setup → Boundary Interfaces Create/Edit Geometry`，定义名称、Coordinate Profile（`.csv`）及 Geometry BC-type；BC 类型可为 `massflow-inlet`、`mass-flow-outlet`、`pressure-inlet`、`wall`。膜冷却孔多为 mass flow inlet，抽气（bleed）用 outlet（#L60074-#L60080）。

- **Hole Direction Specification**（孔轴方向）：`normal-to-boundary`；`cartesian`（X/Y/Z Direction Component，可 constant、按 profile 逐孔，或用 profile Parameter 对全部孔取常数）；`cylindrical`（Radial/Tangential/Axial，轴向由 parent cell zone 的 Reference Frame 决定，同样支持 constant/profile/parameter）（#L60082-#L60094）。
- **Flow Direction Specification** 可独立于孔方向：`hole-direction`（沿孔方向）、`from-boundary-panel`（取 overlap 边界设置）、`normal-to-boundary`（垂直表面，忽略孔方向）、`cartesian` X/Y/Z Component of Flow、`cylindrical` Radial/Tangential/Axial Component of Flow（轴向由 parent cell zone 参考系决定）；支持逐孔 profile 或全局 parameter（#L60096-#L60118）。
- **Hole Shape**：圆柱孔填一个 Diameter；矩形孔填 Length 和 Width；尺寸可 constant、按 profile 逐孔或用 profile Parameter 全局常数（#L60120-#L60124）。
- **形状投影判据**：孔的形状由指定孔方向投影到局部底层边界表面决定。若孔方向不垂直于边界，Fluent 会按沿该方向“钻入”边界的方式修正孔形；因此圆柱孔在边界上可出现椭圆，等长等宽矩形也可变为非正方形（#L60126-#L60132，Figure 14.20）。
- 可定义多个 Boundary Geometry，常按位置分组（如 pressure side、suction side、hub、shroud）（#L60206）。

## 适用范围与边界

- 本页只涵盖孔位置、参考系与几何方向/形状；流动/温度/压力等变量设置见 [[Fluent膜冷却孔-流量温度与总压边界选项]]，界面创建与模型限制见 [[Fluent膜冷却BoundaryInterface-创建与运行限制]]。
- 孔位置/边界条件在运动叶片上的限制（如旋转角超过一个节距可能不稳定）归入 Boundary Interface 限制页，不在此处推断。
- `.csv` 中额外列可提供逐孔流动数据；具体可用字段需与后续 Flow Variables 的 profile 选项配合。

## 相关

- [[Fluent膜冷却孔-流量温度与总压边界选项]]
- [[Fluent膜冷却BoundaryInterface-创建与运行限制]]
- [[Fluent涡轮机械专用数值TSN-启用条件与内置设置]]
- [[Ansys Fluent User's Guide]]
