---
type: concept
title: Fluent多面体网格-前置条件与单元数优势
question: 生成多面体网格前必须满足哪三条前置条件（表面三角化、材料厚度与棱柱长宽比）？
description: 依据 §7.12（P-01）：多面体网格前置条件为有效表面网格必须是质量良好的三角网格；表面三角化尺寸不应超过材料厚度；棱柱长宽比应小于 50。
aliases: [多面体网格前置条件, polyhedral mesh prerequisites, 棱柱长宽比50]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.12
    lines: "#L27671-#L27852"
related: ["[[Fluent多面体网格-四面体对偶机理与单元数优势]]", "[[Fluent多面体网格-Poly对话框默认选项与质量度量速查]]", "[[FluentAutoMesh-体积填充与棱柱选项限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多面体网格-前置条件与单元数优势

> 覆盖：《Ansys Fluent User's Guide》§7.12（`#L27671-#L27852`）

## 单点断言

生成多面体（polyhedral）网格前必须满足三条前置条件（§7.12，`#L27673-#L27683`）：

1. **有效的表面网格必须是质量良好的三角网格**；
2. **表面三角化尺寸不应超过材料厚度**；
3. **棱柱的长宽比应小于 50**。

## 依据与后果

- 多面体网格由对象法工作流从有效表面网格生成，表面质量直接决定体网格能否生成与质量（`#L27673-#L27675`）。
- 三角化尺寸超过材料厚度时，薄壁/窄通道内不足以分辨厚度方向（`#L27679-#L27683`）。
- 棱柱长宽比达到或超过 50 时，棱柱层与相邻四面体过渡区会恶化；且 Poly 只支持 scoped prisms、不支持 zone-specific prisms，棱柱层与相邻四面体过渡区会出现 stair-stepping（`#L27761-#L27765`、`#L27699`）。

## 边界

- 本页只回答“能否进入多面体生成”；生成机理与单元数收益见 [[Fluent多面体网格-四面体对偶机理与单元数优势]]，生成后默认值与质量度量见 [[Fluent多面体网格-Poly对话框默认选项与质量度量速查]]。
- 与 Poly-Hexcore 的前置不同：Poly-Hexcore 核心是 hexcore，可用 octree 尺寸场驱动，见 [[FluentPolyHexcore-串行对象法前提与多面体过渡构成]]。

## 相关
