---
type: concept
title: Fluent边界表面创建-BoundingBox与Planar流程
question: 如何为已有几何创建 Bounding Box 或矩形 Plane Surface？Absolute、Relative、Axis Direction、Planar Points 各要求什么输入？
description: 依据 §7.6.15.1–7.6.15.2：Bounding Box 可用 Absolute 极值或 Relative 相对所选 zone 的 Delta；Plane Surface 只能矩形，可按轴向或三点法绘制网格。
aliases: [Bounding Box, Plane Surface, 边界表面创建, 风洞包围盒]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.15.1–§7.6.15.2
    lines: "#L24112-#L24247"
related: ["[[Fluent边界表面创建-CylinderFrustum三定义法与操作]]", "[[Fluent边界表面创建-Swept与Revolved流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界表面创建-BoundingBox与Planar流程

> 覆盖：《Ansys Fluent User's Guide》§7.6.15.1–§7.6.15.2（`#L24112-#L24247`）

## 适用场景与前提

Boundary → Create 菜单可在已有几何内创建特定表面；Construct Geometry 工具也可为所选或显示的全部 zones 建包围盒或圆柱/圆台（`#L24112-#L24116`）。典型用途：包围几何造风洞域、空心管内建类 baffle 面（`#L24134`、`#L24200`）。

## Bounding Box 创建步骤（`#L24148-#L24162`）

1. 在 Face Zones 列表选择要包围的 zones。
2. Method 选择 Absolute 或 Relative。
   - **Absolute**：给 X Min/X Max、Y Min/Y Max、Z Min/Z Max；点 Compute 可按所选边界 zones 自动算出包围极值。
   - **Relative**：给六个 Delta（X/Y/Z 的 Min、Max）。初始全为 0 → 盒子紧贴所选 face zones 边界；正 delta 向外扩，负 delta 向内缩。
3. 确认后创建 Bounding Box。

## Plane Surface 创建要点（`#L24200-#L24226`）

- **警告**：只能创建**矩形**平面，不能建其他形状。
- **Axis Direction Method**：平面垂直于所选坐标轴；选轴并给出构成矩形表面的点坐标。
- **Planar Points Method**：在图形窗口用鼠标选空间三点；P1–P2 连成 line-1，过 P2 构造 line-2，由此形成矩形表面，再划分三角形面网格。

## 未定项与边界

- Plane Surface 生成的是三角化表面网格（需要 surface 尺寸参数）；源文此段未逐项列出对话框参数名。
- 创建的是求解/后处理用表面或边界 zone，不自动闭合成体；与 §7.6.15.3 的 Create Object 不同。
- [[Fluent边界表面创建-CylinderFrustum三定义法与操作]]
- [[Fluent边界表面创建-Swept与Revolved流程]]
