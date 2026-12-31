---
type: concept
title: Fluent局部参考系-定义类型与用途
question: Fluent 局部参考系 User Defined 与 Track by Zone 有何本质区别，各在哪里被引用？
description: 依据用户指南 §6.4：局部参考系用 User Defined（完全指定原点/朝向/运动，可设 Motion）或 Track by Zone（附着 cell zone、随其运动且不能指定运动）定义；创建后可供 Point Surface 与 profile 选择 Reference Frame，Current State 显示相对全局状态。
aliases: [Reference Frames, User Defined reference frame, Track by Zone, 局部参考系]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.4
    lines: "#L37533-#L37600"
related: ["[[Fluent局部参考系-创建字段与运动定义速查]]", "[[Fluent曲线坐标系-方向定义方法与限制]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent局部参考系-定义类型与用途

## 单点断言

**局部参考系只有 User Defined 与 Track by Zone 两类：只有 User Defined 可独立指定运动（Motion），Track by Zone 附着于 cell zone、不能单独指定运动。**（`#L37535-#L37547`）

## 依据

| 类型 | 定义方式 | 能否指定运动 | 出处 |
|:---|:---|:---|:---|
| User Defined | 用户完全给定参考系原点、朝向与线/角速度；可挂 Parent 形成层级 | 可启 Motion 并填 Linear/Rotational Velocity（相对父参考系） | `#L37539-#L37543` |
| Track by Zone | 选一个 cell zone，参考系附着于该 zone 并随其运动；运动由 zone 的动网格/参考系设置决定 | 不能在参考系对话框另行指定运动 | `#L37545-#L37547` |

- 创建后 `Current State` 区域显示该参考系相对全局坐标系的运动状态，便于核对（`#L37587`）。
- 用途：在点表面（Point Surface）和 profile 的定义中，可用 `Reference Frame` 下拉选择局部参考系作为坐标基准（`#L37593-#L37597`）。
- 创建入口：Outline → Reference Frames → New...；或 Setup → Reference Frames → New...（`#L37561-#L37569`）。

## 边界

- 字段、取值范围与 Motion 的详细填写见 [[Fluent局部参考系-创建字段与运动定义速查]]；曲线坐标系是另一套对象，见 [[Fluent曲线坐标系-方向定义方法与限制]]。
- 原文 Figure 6.25–6.28 是对话框截图，不引用。

## 相关

- [[Fluent局部参考系-创建字段与运动定义速查]]
- [[Fluent曲线坐标系-方向定义方法与限制]]
- [[Ansys Fluent User's Guide]]
