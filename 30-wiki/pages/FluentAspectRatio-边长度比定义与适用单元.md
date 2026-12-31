---
type: concept
title: FluentAspectRatio-边长度比定义与适用单元
question: Fluent 的 Aspect Ratio 质量度量怎样定义、适用于哪些面或单元，何时等于 1，对三角形/四面体/pyramid 与 prisms 的检查建议是什么？
description: 依据 §6.3.3.4：Aspect Ratio 为面或单元最长边与最短边长度之比，适用于 triangular/tetrahedral/quadrilateral/hexahedral；等边/正方形为 1，越不规则越大；prisms 还应查 aspect ratio 和/或 size change。
aliases: [Aspect Ratio, 边长度比, 面长宽比]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Aspect Ratio）
    lines: "#L20004-#L20016"
related: ["[[FluentEdgeRatio-定义与适用单元]]", "[[FluentAspectRatio-质心距离法与单位立方体1732]]", "[[Fluent网格尺寸变化-SizeChange定义]]", "[[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent网格长宽比-EdgeRatio-AspectRatio与FluentAspectRatio"]
updated: 2026-12-31
---

# FluentAspectRatio-边长度比定义与适用单元

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Aspect Ratio（#L20004-#L20016）

## 单点断言

**Aspect Ratio** 是面或单元的**最长边长度 / 最短边长度**，适用于 **triangular、tetrahedral、quadrilateral、hexahedral** 单元（原文称不同单元类型定义不同）；等边面/单元（如等边三角形、正方形）为 **1**，形状越不规则、边长差越大，值越大于 1（§6.3.3.4 #L20004-#L20016）。

## 依据

- 定义：face 或 cell 的最长边与最短边长度之比；对 rules：适用于三角、四面体、四边形、六面体（#L20006）。
- 对等边三角形或正方形等边面/单元比值为 1；越不规则值越大（#L20006）。
- 对三角形面、四面体与 pyramids，通常重点改善 skewness，smoothness 与 aspect ratio 会随之改善（#L20014）。
- 对 **prisms**，除 skewness 外应检查 aspect ratio 和/或 change in size：两个低偏斜度单元间可能有大尺寸跳变，或出现高长宽比但低偏斜度的单元（#L20016）。

## 适用范围与边界

- 不要将 Aspect Ratio 直接外推到所有多面体：原文只列上述四类单元并称不同单元定义不同（#L20006）。
- 与 Edge Ratio 的区别：Edge Ratio 以 element 边长度定义（总是 ≥1），Aspect Ratio 明确适用于面或单元并同样比较最长/最短边，但适用范围更宽；不要把两者视为完全同指标（#L20000、#L20006）。
- 与 Fluent Aspect Ratio（质心到面质心法向距离及到节点距离的最大/最小比）不同，后者可推广到任意网格含 polyhedral（#L20138-#L20140）。
- 原文此处没有给 Aspect Ratio 的数值合格阈值；pyramid 底面 AR<8 是 Face Limits 的专门判据，见 [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]（#L19796）。

## 相关

- [[FluentEdgeRatio-定义与适用单元]]：单元最大边/最小边。
- [[FluentAspectRatio-质心距离法与单位立方体1732]]：Fluent Aspect Ratio 的质心距离定义与 1.732。
- [[Fluent网格尺寸变化-SizeChange定义]]：prisms 同时应检查的 size change。
- [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]：pyramid 底面 AR<8 判据。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
