---
type: concept
title: Fluent对象体网格-表面备份与Restore Faces
question: Fluent 对象体网格开始前会不会备份表面网格，Restore Faces 会删掉什么、怎样关闭备份？
description: 依据 Fluent 2024 R2 用户指南 §7.5.3，说明默认在体网格开始前备份表面网格、Restore Faces 会删除当前对象面与单元区、用 /mesh/auto-mesh-controls/backup-object no 关闭、恢复后重生成的网格可能不同。
aliases: [Restore Faces, backup-object, surface mesh backup, 恢复表面网格]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.5
    lines: "#L22448-#L22837"
related: ["[[Fluent对象体网格-不支持的操作与限制]]", "[[Fluent体网格-体积区域的计算验证与更新]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent对象体网格-表面备份与Restore Faces

> 覆盖：《Ansys Fluent User's Guide》§7.5（#L22448-#L22837）

## 单点断言

对象体网格流程**默认在体网格开始前创建表面网格备份**，可随时用 mesh object 右键菜单的 **Restore Faces** 恢复；执行 Restore Faces 会**删除当前对象的面 zones 与单元区（cell zones）**（§7.5.3，`#L22664`）。

## 依据与开关

- **关闭备份**：设置 `/mesh/auto-mesh-controls/backup-object` 为 `no` 后不再备份，此时也无法用 Restore Faces 恢复（`#L22668`）。
- **重生成差异**：对同一对象，初次生成的体网格与恢复表面网格后再生成的体网格可能不同，原因是体网格生成过程中处理 zones/实体的顺序不同（`#L22670`）。
- 恢复点位于体网格生成之前；表面网格本身须已协调连通（由 wrapping 或 join/intersect 得到）（`#L22450`）。

## 适用范围与边界

- 该备份只覆盖 object-based volume meshing；域基工作流不使用 `backup-object` 机制。
- 备份与恢复不改变体积区域的计算/验证要求，见 [[Fluent体网格-体积区域的计算验证与更新]]。

## 相关

- [[Fluent对象体网格-不支持的操作与限制]]：同一节中的其他对象体网格限制。
- [[Fluent体网格-体积区域的计算验证与更新]]：区域与填充步骤。
- [[Fluent网格质量评价指标]]：体网格质量检验。
- [[Fluent对象体网格-单元区合并的前提]]
