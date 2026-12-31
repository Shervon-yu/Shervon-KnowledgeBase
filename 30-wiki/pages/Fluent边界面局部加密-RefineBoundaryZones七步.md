---
type: concept
title: Fluent边界面局部加密-RefineBoundaryZones七步
question: 局部细化区边界大面不随体细化时，如何用 Refine Boundary Zones 把面积超过 Max Face Area 的标记面一分为三？
description: 依据 §7.6.5.1：Refine Boundary Zones 中先 Mark 定义局部区域并 Applied 标记面积大于 Max Face Area 的面，再选 Refine 与 Mark 应用，被标记三角面一分为三。
aliases: [Refine Boundary Zones, 边界面局部加密, Max Face Area, 三角面一分为三]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.5
    lines: "#L23460-#L23478"
related: ["[[Fluent边界面重划的边界条件与限制]]", "[[Fluent边界网格修复-ModifyBoundary操作清单]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界面局部加密-RefineBoundaryZones七步

> 覆盖：《Ansys Fluent User's Guide》§7.6.5（`#L23460-#L23478`）

## 适用场景与前提

用 refinement region 做局部细化（如汽车尾迹高分辨）时，区域边界上的 boundary faces 不会自动细化，可能出现小单元紧贴大边界面；须单独细化对应的边界 zones（`#L23460-#L23468`）。

## 操作步骤（`#L23470-#L23478`）

1. Boundary → Mesh → Refine... 打开 **Refine Boundary Zones** 对话框。
2. Options 选 **Mark**，点击 Local Regions... 打开 Boundary Refinement Region 定义细化区域。
3. 在 Tri Boundary Zones 列表选择待细化的边界 zones。
4. 在 Regions 列表选择刚定义的区域；**Max Face Area** 随 Boundary Refinement Region 中的设置更新。
5. 点击 **Apply** 标记面：所选 zones 中面积大于 Max Face Area 的面被标记。
6. Options 改选 **Refine**，Refinement 组选 **Mark**。
7. 点击 **Apply**：被标记的三角面被一分为三（图 7.41）。

## 完成判据与注意

- 完成：原选中大三角面被细分为三个面，面尺寸与附近细化区更匹配。
- 仅面积**大于** Max Face Area 的面会被标记；阈值来自局部加密区域设置。
- 本页只覆盖边界加密；体网格细化区见 §7.7 Wrapping 尺寸设置相关页。
- [[Fluent特征边创建-FaceZone与FaceSeed选型]]
- [[Fluent边界面重划的边界条件与限制]]
