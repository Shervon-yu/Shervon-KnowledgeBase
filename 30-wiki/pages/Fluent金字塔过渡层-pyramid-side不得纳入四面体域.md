---
type: concept
title: Fluent金字塔过渡层-pyramid-side不得纳入四面体域
question: 为什么把 pyramid-side 边界 zones 纳入待划四面体的域会失败？金字塔生成在错误一侧或出现相交面时如何修复？
description: 依据 §7.8.4.2：pyramid-side 边界 face zones 不得纳入待划四面体的域，否则四面体划分失败；长错侧时删新建金字塔 zones、对四边形面 Flip Normals 后重建。
aliases: [pyramid-side, 金字塔禁区, 金字塔长错侧, 金字塔相交]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8.4.2
    lines: "#L25576-#L25672"
related: ["[[Fluent金字塔过渡层-高长宽比四边形须先重建]]", "[[Fluent金字塔过渡层-生成选项与新Zone命名]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent金字塔过渡层-pyramid-side不得纳入四面体域

> 覆盖：《Ansys Fluent User's Guide》§7.8.4.2（`#L25576-#L25672`）

## 单点断言

金字塔侧面边界（`pyramid-side`）纳入待划四面体的域会使四面体网格划分失败（`#L25628-#L25630`）。

## 依据与修复

| 症状 | 原因 | 处置 |
|:--|:--|:--|
| 四面体划分失败 | 把 pyramid-side boundary zones 纳入待划四面体域 | 建四面体域时排除这些侧面 zones（`#L25628-#L25630`） |
| 金字塔长在几何错误一侧 | 四边形面法向反向 | 删除新建 pyramid 相关 zones → 对四边形边界 Flip Normals → 重建（`#L25602-#L25610`） |
| 金字塔相互刺穿或刺穿邻边界面 | 四边形表面强凹角 | 提高分辨率、改策略，或把凹角四边形分到另一 zone 后用 `/boundary/remesh/triangulate` 生成三角面再建；基于偏斜度的方法会利用已有三角面避免相交（`#L25650-#L25658`） |
| 单元体积骤变 | 四边形面尺寸骤变，或与相邻三角面尺寸悬殊 | 使四边形与相邻三角网格尺寸平滑变化（`#L25638-#L25646`） |

## 边界

- 金字塔建完后，四边形底面 zone 的原边界类型已不适用，须改为合适类型（`#L25592-#L25598`）。
- 所需四边形 zone 不在 Boundary Zones 列表时，用 `/boundary/resetelement-type` 更新类型（混合 tri/quad 分离后两侧都可能标 mixed，需重置 quad）（`#L25580-#L25582`）。
- [[Fluent金字塔过渡层-生成选项与新Zone命名]]
- [[Fluent金字塔过渡层-高长宽比四边形须先重建]]
