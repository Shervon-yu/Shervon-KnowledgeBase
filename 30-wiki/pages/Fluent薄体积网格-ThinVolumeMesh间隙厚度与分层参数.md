---
type: concept
title: Fluent薄体积网格-ThinVolumeMesh间隙厚度与分层参数
question: Thin Volume Mesh 如何为薄间隙生成类扫掠网格？源/目标边界、法向、Gap Thickness、Divisions 与 Growth Rate 各有什么要求？
description: 依据 §7.8.3：Thin Volume Mesh 由源面向目标面扫掠生成薄体网格；源面法向必须指向目标，源面网格不得有自由节点或高偏斜面；Gap Thickness=0 自动算，非 0 指定源到目标最大间距；Divisions 分层、Growth Rate 层间增长。
aliases: [Thin Volume Mesh, 薄体积网格, Gap Thickness, 扫掠网格分层]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8.3
    lines: "#L25504-#L25534"
related: ["[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]", "[[FluentAutoMesh-体积填充与棱柱选项限制]]", "[[Fluent网格质量评价指标]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent薄体积网格-ThinVolumeMesh间隙厚度与分层参数

> 覆盖：《Ansys Fluent User's Guide》§7.8.3（`#L25504-#L25534`）

## 适用场景与前提

Thin Volume Mesh 为占据薄间隙的体积生成类扫掠网格（`#L25504`）。

- 源边界（Source Boundary Face Zone）法向**必须指向目标边界**（Target Boundary Face Zone），否则扫掠方向错位。
- 源面网格可为三角形或四边形，但不得有自由节点或高偏斜度面，否则缺陷会带进薄体网格（`#L25508`）。

## 操作步骤（`#L25510-#L25534`）

1. 检查源边界网格质量：无自由节点、无高偏斜面。
2. Mesh → Thin Volume Mesh，选 Source Boundary Face Zone 与 Target Boundary Face Zone。
3. 指定 **Gap Thickness**：为 0 时 mesher 自动计算间隙厚度；非 0 时此值定义扫掠区内源面到目标面之间的最大间距（`#L25518-#L25524`）。
4. 设 **Number of Divisions**：源/目标面之间的分层数（`#L25526`）。
5. 设 **Growth Rate**：相邻层之间的增长率（`#L25528`）。
6. 按需启用 **Remesh overlap zones**：替换目标面及相邻面上被重叠部分的表面网格（`#L25530`）。
7. 点击 **Create** 计算；点击 **Draw** 在图形窗口显示（`#L25532-#L25534`）。

## 完成判据与边界

- 完成：在源/目标间生成指定分层与增长率的体网格；Draw 可见层状单元。
- 该功能生成薄间隙的类扫掠体网格，不等同于对象体网格的摆列；其分层数/增长率与各体网格对话框的 Growth Rate 相互独立。
