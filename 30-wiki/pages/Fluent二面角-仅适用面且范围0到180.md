---
type: concept
title: Fluent二面角-仅适用面且范围0到180
question: Fluent 的 Dihedral Angle 质量度量适用于面还是单元，如何定义，取值在什么范围，主要用于定位什么问题？
description: 依据 §6.3.3.4：Dihedral Angle 仅适用于面而不适用于单元，定义为相邻面法向之间的夹角，取值范围 0–180，用于在复杂几何中定位尖角。
aliases: [Dihedral Angle, 二面角质量度量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Dihedral Angle）
    lines: "#L20048-#L20050"
related: ["[[Fluent四面体Sliver手动改善-默认阈值]]", "[[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent二面角-仅适用面且范围0到180

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Dihedral Angle（#L20048-#L20050）

## 单点断言

Dihedral Angle 是**仅适用于面（faces）、不适用于单元（cells）**的质量度量，定义为**相邻面法向之间的夹角**，取值范围 **0–180**，用于在复杂几何中定位尖角（§6.3.3.4 #L20050）。

## 依据

- 适用对象：仅 faces（#L20050）。
- 定义：angle between the normals of adjacent faces（#L20050）。
- 范围：0–180；用途：locating sharp corners in complex geometries（#L20050）。

## 适用范围与边界

- 该量是面质量，不适用于体单元；不能把它当作单元 skewness（#L20050）。
- 原文只给定义与 0–180 范围，本页不擅自分级或换算（#L20050）。
- Tet Improve 的 `minimum dihedral angle` 是 sliver 平滑/交换操作阈值（默认 10°），与 Dihedral Angle 质量度量的取值范围不是同一概念，见 [[Fluent四面体Sliver手动改善-默认阈值]]。

## 相关

- [[Fluent四面体Sliver手动改善-默认阈值]]：边界 sliver 平滑与交换中的二面角阈值。
- [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]：表面网格偏斜度与 pyramid 底面长宽比判据。
- [[Fluent网格质量评价指标]]：求解器侧质量指标与阈值。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 Dihedral Angle 原文。
