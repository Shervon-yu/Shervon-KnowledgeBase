---
type: concept
title: Fluent网格策略-黏性混合与区带混合网格
question: 黏性混合网格中棱柱、四面体与过渡金字塔如何组合？何时可以全四面体？区带混合网格用金字塔做什么？
description: 依据 §7.8.1.1–7.8.1.2：纯三角边界需边界层时用棱柱层+四面体；棱柱区不在外边界须加金字塔过渡；在六面体区与待划四面体区的四边形边界加一层金字塔形成区带混合网格。
aliases: [黏性混合网格, zonal hybrid, 棱柱加四面体, 过渡金字塔]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8
    lines: "#L25136-#L26064"
related: ["[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]", "[[Fluent金字塔过渡层-pyramid-side不得纳入四面体域]]", "[[FluentAutoMesh-体积填充与棱柱选项限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格策略-黏性混合与区带混合网格

> 覆盖：《Ansys Fluent User's Guide》§7.8.1.1–§7.8.1.2（`#L25192-#L25230`）

## 单点断言

黏性混合网格=棱柱（楔形）边界层+四面体填充；当棱柱区的四边形面不在外边界上（棱柱区在域内部开始和/或结束）时，必须在生棱柱与建四面体域之间加**一层金字塔**把四边形过渡为三角形（`#L25192-#L25210`）。

## 依据与做法

- **纯三角边界**：需要边界层高分辨率 → 从适当边界生长一层或多层棱柱；建包围待划四面体区域的 domain；在 domain 内自动/手动/混合生成四面体（`#L25194-#L25200`）。
- 无特殊边界层要求 → 可直接生成全四面体（`#L25212-#L25216`）。
- **混合三角/四边形边界**：若四边形边界区域已有六面体单元，在六面体区与相邻待划四面体区之间的四边形边界 zone 上加一层金字塔得到三角面，形成**区带混合（zonal hybrid）网格**（`#L25224-#L25230`）。
- 已完成的体网格可从外部四/三角形边界再向外生长一层或多层棱柱以延伸域（`#L25300-#L25306`）。

## 边界

- 混合 tri/quad 边界除非确需在 quad 区用六面体，优先先用 Triangulate Zones 或 `/boundary/remesh/triangulate` 转成全三角边界，再用 Boundary Improve 改善偏斜（`#L25308-#L25312`）。
- 金字塔的禁区与长宽比门槛见互链页。
- [[Fluent薄体积网格-ThinVolumeMesh间隙厚度与分层参数]]
- [[FluentAutoMesh-体积填充与棱柱选项限制]]
