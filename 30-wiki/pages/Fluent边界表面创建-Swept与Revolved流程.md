---
type: concept
title: Fluent边界表面创建-Swept与Revolved流程
question: Swept Surface 与 Revolved Surface 各以什么为母线、如何生成？创建前必须准备什么？
description: 依据 §7.6.15.4–7.6.15.5：Swept Surface 将 edge zone 沿指定方向投影线性距离扫掠成面；Revolved Surface 将 edge zones 绕 pivot 与轴旋转给定角度；两者都须先准备 edge zones。
aliases: [Swept Surface, Revolved Surface, 扫掠面, 旋转面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.15.4–§7.6.15.5
    lines: "#L24352-#L24435"
related: ["[[Fluent边界表面创建-CylinderFrustum三定义法与操作]]", "[[Fluent边Zone-方向合并与分离限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界表面创建-Swept与Revolved流程

> 覆盖：《Ansys Fluent User's Guide》§7.6.15.4–§7.6.15.5（`#L24352-#L24435`）

## 适用场景与前提

两者都是 **Boundary → Create** 下的表面生成工具，输入为已有/新建的 **edge zones**（`#L24352`、`#L24392`）。

## Swept Surface 步骤（`#L24356-#L24368`）

1. 创建用作母线的 edge zone：
   - 用交互式 edge zone 创建工具从已有 face zones 或 surfaces 抽取边（Extract Edge Zones）；
   - 或用 Loop Selection 工具从所选节点/点生成 edge zone。
2. 用 Manage Objects、Feature Modify 或 Surface Retriangulation 对话框的 edge zone 创建/修改选项整理边。
3. Boundary → Create → Swept Surface... 打开对话框，指定扫掠方向与线性距离，生成扫掠面（`#L24352`、`#L24356`）。

## Revolved Surface 步骤（`#L24396-#L24435`）

1. 按同样方法（交互抽取、Loop Selection 或已有对话框）创建并整理 edge zones。
2. Boundary → Create → Revolved Surface... 打开对话框。
3. 指定旋转 pivot、旋转轴与旋转角度；所选 edge zones 绕轴旋转给定角度生成旋转面（`#L24392`）。

## 未定项与边界

- 两对话框的完整输入字段与默认值（如 Sweep 的步数、Revolve 的角度正方向约定）源文此段未列出，本页不补写。
- 生成面属于几何/表面层，不会自动替换原边界；若用于闭合间隙或周期面，应再检查面与邻面的连接关系。
- [[Fluent边界表面创建-BoundingBox与Planar流程]]
- [[Fluent边界表面创建-CylinderFrustum三定义法与操作]]
