---
type: concept
title: Fluent边界单元质量-四面体最大偏斜度下界
question: Fluent 为何说四面体网格的最大偏斜度不会低于最大面偏斜度，边界单元质量问题可用什么报告与工具处理？
description: 依据 §6.3.3.3：四面体网格的最大偏斜度不会低于最大面偏斜度，因为边界单元偏斜度受边界三角面偏斜度限制；报告入口为 Report Boundary Cell Limits，高偏斜边界单元可用 Tet Improve 移除。
aliases: [Boundary Cell Quality, Report Boundary Cell Limits, boundary face skewness, Tet Improve]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.3
    lines: "#L19870-#L19878"
related: ["[[Fluent四面体Sliver手动改善-默认阈值]]", "[[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]", "[[Fluent网格偏斜度-等体积公式与适用单元]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界单元质量-四面体最大偏斜度下界

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.3（#L19870-#L19878）

## 单点断言

**四面体网格的最大偏斜度不会低于最大面偏斜度**（will not be lower than the maximum face skewness），因为边界单元的偏斜度受其边界三角面的偏斜度限制（§6.3.3.3 #L19874）。

## 依据

- 原文结论明确限定于 tetrahedral meshes：最大（体单元）偏斜度 ≥ 最大面偏斜度（#L19874）。
- 同段给出的检查/处理入口（仅作定位）：
  - `Report Boundary Cell Limits` 按包含指定数量 boundary faces 或 boundary nodes 的单元报告质量（#L19872）。
  - 含两个边界面的高偏斜单元可用 `Mesh → Tools → Tet Improve...` 移除（#L19876-#L19878）。

## 适用范围与边界

- 结论只适用于四面体网格；不要外推到六面体或多面体（#L19874）。
- 数学含意：只优化体单元无法绕过边界三角面偏斜度给四面体偏斜度造成的下界（#L19872-#L19874）。
- `Tet Improve` 其他 Slivers 标签默认阈值见 [[Fluent四面体Sliver手动改善-默认阈值]]（#L19876-#L19878）；偏斜度本身定义见 [[Fluent网格偏斜度-等体积公式与适用单元]]。

## 相关

- [[Fluent四面体Sliver手动改善-默认阈值]]：Tet Improve 的 Slivers 标签各项默认阈值。
- [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]：体网格生成前的面质量判据。
- [[Fluent网格偏斜度-等体积公式与适用单元]]：偏斜度定义。
- [[Fluent网格质量评价指标]]：求解器侧质量指标与阈值。
- [[Ansys Fluent User's Guide]]：§6.3.3.3 原文。
