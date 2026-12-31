---
type: concept
title: FluentSkewness-Based节点平滑-适用网格与停止判据
question: Fluent Skewness-Based 节点平滑适用于哪些网格与节点，各阈值/停止项怎样控制，能否保证所有单元偏斜度都不上升？
description: 依据 §6.1.2：仅四面体内部节点、只处理超 Minimum Skewness 的单元；达到最大迭代次数或最大偏斜度变化不超过 Minimum Improvement 即停；最大偏斜度受控但个别单元或平均偏斜度仍可能上升。
aliases: [Skewness-Based Smoothing, Minimum Skewness, Minimum Improvement, maximum skewness]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.1.2
    lines: "#L18219-#L18229"
related: ["[[FluentLaplace节点平滑-松弛因子与缠线风险]]", "[[Fluent网格偏斜度-取值分级速查]]", "[[Fluent网格偏斜度-等角偏差公式与适用单元]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSkewness-Based节点平滑-适用网格与停止判据

> 覆盖：《Ansys Fluent User's Guide》§6.1.2（#L18219-#L18229）

## 查询对象与口径

查询 Meshing Mode 的 `Mesh → Smooth → Skewness-Based...`。它通过移动节点降低网格**最大偏斜度**（maximum skewness）；各项取值与适用条件如下（#L18219-#L18229）。

## 键值表

| 键 | 规则 / 取值 | 出处 |
|---|---|---|
| 适用网格 | **仅四面体网格**（tetrahedral meshes only） | #L18223 |
| 可移动节点 | 仅**内部节点**（interior nodes） | #L18223 |
| 处理的单元 | 仅偏斜度大于 `Minimum Skewness` 阈值的单元 | #L18225 |
| 停止条件 1 | 达到指定的最大迭代次数 | #L18227 |
| 停止条件 2 | cell skewness 的最大变化量不超过 `Minimum Improvement` 时停止，即使未到最大迭代次数 | #L18227 |
| 质量守卫 | 内部检查防止节点移动使网格最大偏斜度上升 | #L18229 |
| 不能保证 | 个别单元偏斜度仍可能上升；平均偏斜度可能上升，即使最大偏斜度下降 | #L18229 |

- 原文建议只对偏斜度较高（如 0.8 或 0.9）的单元使用，而非全网格低阈值反复平滑（#L18229）。

## 未定项

- Minimum Skewness、Minimum Improvement 与最大迭代次数由用户按网格设定；本节未给统一默认值（#L18225-#L18227）。
- 不适用于六面体/多面体或边界节点；不要用“最大偏斜度不升”推断每个单元或平均值都改善（#L18223、#L18229）。

## 相关

- [[FluentLaplace节点平滑-松弛因子与缠线风险]]：按节点平均位置平滑及松弛因子。
- [[Fluent网格偏斜度-取值分级速查]]：Skewness 分级表。
- [[Fluent网格偏斜度-等角偏差公式与适用单元]]：归一化等角偏斜度定义。
- [[Fluent网格质量评价指标]]：求解器侧质量要求。
- [[Ansys Fluent User's Guide]]：§6.1.2 原文。
