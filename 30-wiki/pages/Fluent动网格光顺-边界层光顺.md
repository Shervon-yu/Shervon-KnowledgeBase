---
type: concept
title: Fluent动网格光顺-边界层光顺
question: Fluent 动网格的边界层光顺（Boundary Layer Smoothing）如何更新边界层节点，与哪种光顺方法兼容，主要用于什么运动？
description: 依据 Fluent 2024 R2 §13.6.2.1.7，边界层光顺把底层边界面 zone 上节点的位移复制到相邻边界层节点，从而在边界运动时保持棱柱层；它只与弹簧光顺兼容，主要用于平移运动。
aliases: [Boundary Layer Smoothing, 边界层光顺, BL光顺, Deform Adjacent Boundary Layer with Zone]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.2.1.7
    lines: "#L55683-#L55714"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]", "[[Fluent动态网格重网格-统一重网格与方法型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动网格光顺-边界层光顺

## 单点断言

边界层光顺（Boundary Layer Smoothing）把**底层边界面 zone 上节点的位移复制到边界层（棱柱层）节点上**，使边界运动时边界层网格随体平动而非被光顺算法压扁；它**只与弹簧光顺（Spring-Based Smoothing）兼容**，主要用于平移运动（§13.6.2.1.7，`#L55683-#L55714`）。

## 启用与兼容性

- 在 Dynamic Mesh Zones 中为相应动网格 zone 勾选 **Deform Adjacent Boundary Layer with Zone**（相邻边界层随 zone 变形）时使用（见 [[Fluent动态区运动-类型与设置口径]] 的 Deforming/User-Defined 选项说明）。
- 仅当全局网格方法含 Spring-Based Smoothing 时可用；与扩散光顺、RBF 光顺等不兼容。
- 变形对象应是结构化的棱柱/四边形边界层；对需要大幅旋转或滑移的边界层，应改用可重网格/2.5D 等方式并按各方法自身限制评估（见 [[Fluent动网格光顺-弹簧与线弹性及RBF选型]]）。

相关：[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]、[[Fluent动态网格重网格-统一重网格与方法型]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
