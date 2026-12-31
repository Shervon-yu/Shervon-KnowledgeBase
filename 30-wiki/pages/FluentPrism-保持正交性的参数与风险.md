---
type: concept
title: FluentPrism-保持正交性的参数与风险
question: 如何让棱柱层在边界附近保持正交？Max Angle Change 与 Orthogonal Layers 如何配合？默认角度文本为何存在冲突，有何失败风险？
description: 依据 §7.9.3.1.6：调小 Max Angle Change 可限制每层法向变化；设 Orthogonal Layers 时建议把 Max Angle Change 降到约10°，第6层起才完全平滑；默认角度在§7.9.3.1.6写60°而§7.9.5写70°，存在文本冲突。
aliases: [Orthogonal Layers, Max Angle Change, 正交棱柱风险, 默认70还是60]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.3.1.6
    lines: "#L26497-#L26513"
related: ["[[FluentPrism-碰撞收缩与GapFactor规则]]", "[[FluentPrism-ScopedPrisms与阶梯化规则]]", "[[FluentPrism网格生成问题排查树]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPrism-保持正交性的参数与风险

> 覆盖：《Ansys Fluent User's Guide》§7.9.3.1.6（`#L26497-#L26513`）

## 单点断言

保持正交的两条途径：把 Direction 页的 **Max Angle Change 调小**以平缓每层法向变化；或显式给 **Orthogonal Layers** 层数，并同时把 Max Angle Change 降到约 **10°**，否则第一层非正交层处法向会突变（`#L26497-#L26507`）。

## 依据

- **Max Angle Change**：一个节点的法向在法向、边、节点平滑中允许变化的最大角度；取小（如 10°）使方向变化平缓、近壁近乎正交（`#L26497-#L26499`）。
- **Orthogonal Layers**：指定层数内不做平滑，方向向量保持垂直原表面网格面；**第 6 层及以后才做完全平滑**（例：指定 5 个正交层）（`#L26507`）。
- 设 Orthogonal Layers 应把 Max Angle Change 降约 10°（`#L26503`）。

## 风险与边界

- **方向向量相交**：层高相对原边界面尺寸须小，增长太快时近正交方向向量在尖凹角易相交，棱柱生成在该处停止（`#L26509-#L26511`）。
- **质量副作用**：保持正交可能使偏斜度变差，产生左手面/负体积（`#L26513`）；出现负体积、左手面或超 Max Allowable Skewness 的高偏斜时，棱柱层创建自动停止（`#L26861-#L26863`）。
- **默认值冲突（openq）**：§7.9.3.1.6 写 Max Angle Change 默认 60°（`#L26499`），§7.9.5 却称默认 70°（`#L26875`）。本页不裁定，以所用版本对话框实际显示为准。
- 若因正交设置导致生成失败，排障时把 Orthogonal Layers 改回 0 并把 Max Angle Change 重置为默认（§7.9.5 写 70°，见冲突）。
- [[FluentPrism-碰撞收缩与GapFactor规则]]
