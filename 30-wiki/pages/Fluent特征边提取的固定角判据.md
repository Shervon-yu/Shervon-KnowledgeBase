---
type: concept
title: Fluent特征边提取的固定角判据
question: 固定角模式下，Fluent 什么时候为相邻面公共边创建 edge thread？特征角恰好等于设定角时建不建？
description: 依据 §7.6.6.1：固定角模式下只有相邻面的特征角大于指定 Angle 才在公共边创建 edge thread；60° 两面在 Fixed 65° 不建、Fixed 55° 才建。
aliases: [Feature Angle 固定角, 固定角特征边, 特征角大于才建边]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.6.1
    lines: "#L23556-#L23630"
related: ["[[Fluent特征边创建-FaceZone与FaceSeed选型]]", "[[Fluent边Zone-方向合并与分离限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent特征边提取的固定角判据

> 覆盖：《Ansys Fluent User's Guide》§7.6.6.1（`#L23556-#L23630`）

## 单点断言

**固定角**：仅当相邻两面的特征角（夹角变化）**大于**指定 Angle 时，才在该公共边创建 edge thread（`#L23566-#L23568`、`#L23592-#L23608`）。

## 依据

- 例：同一 zone 内夹角 60° 的相邻两面。Fixed Angle=65° 时不建边；Fixed Angle=55° 时建边（`#L23592-#L23608`）。
- 临界口径：判据是“大于”而非“大于等于”，恰好相等不建。
- 对比：**自适应角（Adaptive）**把面与相邻边的角比较，无需指定角度值（`#L23570-#L23572`）。
- 选择两种方法（Face Zone / Face Seed）与各自可用对话框见 [[Fluent特征边创建-FaceZone与FaceSeed选型]]；右键对象菜单或屏幕工具只走 Fixed angle（`#L23556`、`#L23682`）。

## 边界

- 本判据描述的是特征边提取角度；网格质量检查中另有 60°/70° 等度量阈值，不可套用。
- 属性逐面判据为“相邻面的特征角”，不是单元面的总体倾角。
