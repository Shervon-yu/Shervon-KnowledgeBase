---
type: concept
title: FluentRapidOctree-ImproveGeometryResolution机理与代价
question: Improve Geometry Resolution 做了什么、代价多大、开了以后为什么还要检查边界条件？
description: Improve Geometry Resolution 在 Boundary Projection 下迭代把边界面投影到几何并交替平滑以提高质量，代价高（生成时间可增至约四倍），且仍可能残留简化。
aliases: [Rapid Octree IGR, Improve Geometry Resolution]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.15 Rapid Octree Meshing
    lines: "#L28649-#L28677"
related: ["[[FluentRapidOctree-坏单元修复决策（500阈值）]]", "[[FluentRapidOctree-边界处理方式与几何容差]]", "[[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRapidOctree-ImproveGeometryResolution机理与代价

> 覆盖：《Ansys Fluent User's Guide》§7.15 Rapid Octree Meshing（`#L28649-#L28677`）

## 结论

Improve Geometry Resolution（IGR）只在 Boundary Projection 下可用：它对边界面反复投影到几何以缩小面质心到几何的距离，并与网格平滑交替提高质量；代价是生成显著变慢，且仍可能残留简化。

## 机理与代价

- 投影对象：边界面；目标：最小化面质心到几何表面的距离。
- 与网格平滑交替迭代，使边界既贴近几何又不过分扭曲单元。
- 计算昂贵，原书举例生成时间约增至 4 倍（视模型而定）。
- 复杂几何上可能明显降低质量；因此生成末尾带自动修复步，其触发与 500 阈值见 [[FluentRapidOctree-坏单元修复决策（500阈值）]]。

## 为什么开了还要检查

- 即使启用 IGR，仍可能出现残留的几何简化（defeaturing），特别是相邻单元尺寸不均匀处的 face zone 边界。
- 这些位置网格表面可能与原几何有偏差，直接赋边界条件会不准；生成后应检查关键边界的实际位置/面积或形状。
- IGR 不能替代几何修复：输入表面的质量与边界处理方式仍是根本，见 [[FluentRapidOctree-边界处理方式与几何容差]]。

## 相关

- [[FluentRapidOctree-坏单元修复决策（500阈值）]]
- [[FluentRapidOctree-边界处理方式与几何容差]]
- [[FluentRapidOctree-局限清单（缺陷简化、边界与多区限制）]]
