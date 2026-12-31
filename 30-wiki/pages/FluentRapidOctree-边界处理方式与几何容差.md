---
type: concept
title: FluentRapidOctree-边界处理方式与几何容差
question: Rapid Octree 的 Boundary Projection 与 Cartesian Snapping 怎么选，各自对几何有什么要求？
description: Rapid Octree 边界处理在 Boundary Projection 与 Cartesian Snapping 间选：前者可局部细化、容忍小缺陷，后者快但仅限常尺寸与闭合三角表面。
aliases: [Rapid Octree 边界处理选型, Boundary Projection 与 Cartesian Snapping]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.15 Rapid Octree Meshing
    lines: "#L28429-#L28934"
related: ["[[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]]", "[[FluentRapidOctree-VolumeSpecification五个选项速查]]", "[[FluentRapidOctree-ImproveGeometryResolution机理与代价]]", "[[FluentRapidOctree-坏单元修复决策（500阈值）]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRapidOctree-边界处理方式与几何容差

> 覆盖：《Ansys Fluent User's Guide》§7.15 Rapid Octree Meshing（`#L28429-#L28934`）

## 选择任务与约束

- 任务：为 Rapid Octree 选择体网格边界处理方法。
- 约束：几何能否局部细化、是否只有常尺寸边界网格、是否有薄结构、表面是否水密且一致、是否用 All Volumetric Regions、是否要多层棱柱或 IGR。

| 准则 | Boundary Projection（边界投影） | Cartesian Snapping（笛卡尔吸附） |
|:---|:---|:---|
| 原理 | 在边界表面先生成一层棱柱单元 | 把最近节点吸附到边界，生成等尺寸表面网格 |
| 局部细化 | 支持：特征角细化、Custom Boundary Sizes 等 | 不支持，只能处理常尺寸边界网格 |
| 几何缺陷 | 可容忍小缺陷（间隙、重叠、自相交等） | 要求一致、封闭、水密三角表面 |
| 薄结构 | 适合薄结构 | 薄结构处理较差 |
| 速度 | 常规 | 比投影法略快，代价是适应性与薄结构表现差 |
| 多层棱柱 | 可配多层棱柱 | 不可 |
| IGR / Boundary Mesh Optimization | 可用 | 不可用 |
| All Volumetric Regions | 可用 | 不可用于该体积指定方式 |

## 推荐分支

- 需要局部加密、边界层多层棱柱、IGR、曲面尺寸控制，或几何有薄结构、小缺陷：选 **Boundary Projection**。
- 只有常尺寸边界网格需求、表面是水密一致三角面、且不用 All Volumetric Regions：才考虑 **Cartesian Snapping**（略快）。
- 无论哪种方法都不捕捉几何特征线；几何简化（defeaturing）发生在边界网格尺寸尺度上。减小该尺度的后果与进出口面积检查见 [[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]]。

## 检查

- Snapping 前核对：整张表面无间隙、无重叠、无自相交、无两侧都包住网格体的内部边界 zones、法向一致。
- 投影法为质量可能移节点偏离原几何，粗网格/尖角/尺寸突变处更明显；用体积过渡指数与加密缓解。

## 相关

- [[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]]
- [[FluentRapidOctree-VolumeSpecification五个选项速查]]
- [[FluentRapidOctree-ImproveGeometryResolution机理与代价]]
- [[FluentRapidOctree-坏单元修复决策（500阈值）]]
