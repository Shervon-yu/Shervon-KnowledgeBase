---
type: concept
title: Fluent四面体-NonFluidType与多单元区激活规则
question: Tet 对话框的 Non-Fluid Type 默认值是什么，它如何决定初始化后哪些 cell zone 被激活并参与细化？
description: 依据 §7.10.1.3（P-01），Non-Fluid Type 默认 dead，此时网格视为单一流体区加若干 dead 区，初始化后仅 fluid zone 活动并参与自动细化；改为 solid 等非 dead 类型则所有 zones 都被激活。
aliases: [Non-Fluid Type, Tet dead zone, 四面体活动单元区]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.10.1.3
    lines: "#L27031-#L27037"
related: ["[[Fluent四面体-多单元区激活三法与DeadZone边界]]", "[[Fluent四面体-细化层数与目标偏斜度]]", "[[Fluent对象体网格-单元区合并的前提]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent四面体-NonFluidType与多单元区激活规则

> 覆盖：《Ansys Fluent User's Guide》§7.10.1.3（`#L27031-#L27037`）

## 单点断言

Tet 对话框 Zones 组的 **Non-Fluid Type 默认是 dead**。此时网格被视作**单一流体区加一个或多个 dead 区**；初始化后**只有 fluid zone 是活动区并参与自动细化**。把 Non-Fluid Type 改为 dead 以外的类型（如 **solid**）后，初始化完成时**所有 zones 都被激活**并一起参与细化（§7.10.1.3，`#L27031-#L27037`；§7.10.3.1，`#L27191-#L27199`）。

## 依据

- 初始化生成的初始网格把连续单元分为 zones；边界内紧邻外层的一带被设为活动并标为 fluid，其余非流体 zones 不激活，仅活动区参与细化（`#L27193`）。
- 选择非 dead 类型后，无须手动逐区激活，所有 zones 以相同条件参与；必要时仍可用 Manage Cell Zones 改 zone 类型（`#L27029-#L27037`、`#L27199`）。

## 边界与注意

- 分别激活各区、按不同参数细化、或保留已有体网格的做法，见 [[Fluent四面体-多单元区激活三法与DeadZone边界]]。
- 若启用 Delete Dead Zones 后又把 dead 区改为 fluid/solid，该区用 Auto Mesh 时不填充且与正在划网格的区域断开（`#L27201-#L27203`）；边界见互链页。

## 相关
