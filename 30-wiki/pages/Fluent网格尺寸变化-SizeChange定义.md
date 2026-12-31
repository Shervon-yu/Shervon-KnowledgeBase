---
type: concept
title: Fluent网格尺寸变化-SizeChange定义
question: Fluent 的 Size Change 质量度量是什么的面积或体积之比，对哪些对象计算，最终报告哪些值？
description: 依据 §6.3.3.4：Size Change 是几何中一个面（或单元）的面积（或体积）与其每个相邻面（或单元）的面积（或体积）之比；对域内每个面或单元计算，报告所选 zones 的最小值和最大值。
aliases: [Size Change, change in size, 尺寸变化]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Size Change）
    lines: "#L19994-#L19996"
related: ["[[FluentAspectRatio-边长度比定义与适用单元]]", "[[FluentAspectRatio-质心距离法与单位立方体1732]]", "[[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格尺寸变化-SizeChange定义

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Size Change（#L19994-#L19996）

## 单点断言

Size Change 是几何中一个**面（或单元）的面积（或体积）**与它的**每个相邻面（或单元）**的面积（或体积）之比；对域内每个面/单元计算，并报告所选 zones 的最小值与最大值（§6.3.3.4 #L19996）。

## 依据

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\mathrm{SizeChange}=\dfrac{A_{\text{cell/face}}}{A_{\text{neighbor}}}$ | （6.3-1） |
| **文字式** | $\text{尺寸变化}=\dfrac{\text{面或单元的面积或体积}}{\text{相邻面或单元的面积或体积}}$ |  |

- 分子：一个面（2D 用面积）或单元（3D 用体积）的对应量；分母：其每个相邻面/单元的对应量（#L19996）。
- 计算对象：域中每一个面或每一个单元；报告值：所选 zones 的 minimum and maximum values（#L19996）。
- 该度量可在 `Quality Measure` 对话框指定；§6.3.3.4 开头说明默认质量度量为 skewness（#L19884）。

## 适用范围与边界

- 这是面积/体积的相邻比，不是边长度比；不要与 [[FluentAspectRatio-边长度比定义与适用单元]] 或 [[FluentAspectRatio-质心距离法与单位立方体1732]] 混同（#L19996、#L20000、#L20006）。
- 域内每个面/单元都计算，但只报告所选 zones 的 min/max（#L19996）。
- 原文未给 Size Change 的通用合格阈值；相邻尺寸应尽量小变化，prisms 同时检查 aspect ratio 和/或 size change，因两个低 skew 单元间可有大尺寸跳变（#L19778、#L20016）。

## 相关

- [[FluentAspectRatio-边长度比定义与适用单元]]：边长比类度量。
- [[FluentAspectRatio-质心距离法与单位立方体1732]]：Aspect Ratio 质心距离法与单位立方体值。
- [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]：Face Limits 也报告 size change 范围。
- [[Fluent网格质量评价指标]]：求解器侧质量指标与阈值。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 Size Change 原文。
