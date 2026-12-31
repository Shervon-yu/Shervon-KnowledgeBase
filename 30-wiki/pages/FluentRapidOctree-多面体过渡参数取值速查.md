---
type: concept
title: FluentRapidOctree-多面体过渡参数取值速查
question: Rapid Octree 多层棱柱的层数、首层高度、长宽比、增长率、膨胀因子与边界优化各有什么取值规则？
description: Rapid Octree 棱柱层数始终遵守但层高与因子可自动调整；首层高须为正、长宽比与两因子不小于一，膨胀因子建议不超过 2.5，边界优化昂贵不推荐。
aliases: [Rapid Octree 棱柱参数表, Rapid Octree 棱柱层参数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.15 Rapid Octree Meshing
    lines: "#L28793-#L28873"
related: ["[[FluentRapidOctree-棱柱层细分与多面体过渡规则]]", "[[FluentRapidOctree-层数不同的相邻区过渡处置]]", "[[FluentRapidOctree-坏单元修复决策（500阈值）]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRapidOctree-多面体过渡参数取值速查

> 覆盖：《Ansys Fluent User's Guide》§7.15 Rapid Octree Meshing（`#L28793-#L28873`）

## 查询对象与口径

- 对象：Rapid Octree 多层棱柱（含层数不同的多面体过渡）的参数含义、取值与默认自动行为。

| 参数 | 取值/默认规则 | 说明与注意 |
|:---|:---|:---|
| Number of Layers | 用户指定的总层数 | 始终被遵守；但实际层高、比率、因子可能自动调整，优先满足 Expansion Factor |
| First Layer Height | 仅 Height 模式使用，必须 > 0 | 非正值会被修正；选 Height 时自动增长因子与自动膨胀因子不能同时为 Yes |
| Aspect Ratio（按长宽比） | ≥ 1，定义为表面网格最小单元底边 / 层高 | 底边越小首层越薄；与 Height 模式互斥 |
| Growth Factor | 手动时 ≥ 1 | 仅 Automatic Growth Factor = No 时可手填 |
| Expansion Factor | 手动时 ≥ 1 | 仅 Automatic Expansion Factor = No 时可手填；推荐 ≤ 2.5，更大使深处八叉树单元严重畸变 |
| Automatic Growth Factor / Automatic Expansion Factor | 自动开关 | Height 模式下两者不能同时选 Yes |
| Boundary Mesh Optimization | 默认关闭，仅 Boundary Projection 可用 | 细分棱柱前对贴界层单元按正交质量优化；非常昂贵，一般不推荐，仅复杂多层或确有需要时启用 |

## 未定项与边界

- 层数达到但层高或因子被调整：这是为保证膨胀因子与可用质量的自动行为，不是层数丢失。
- 参数只在合理范围保质量；复杂几何仍可能触发坏单元，见 [[FluentRapidOctree-坏单元修复决策（500阈值）]]。
- 墙-墙与墙-非墙相邻区的具体过渡规则见 [[FluentRapidOctree-层数不同的相邻区过渡处置]]。

## 相关

- [[FluentRapidOctree-棱柱层细分与多面体过渡规则]]
- [[FluentRapidOctree-层数不同的相邻区过渡处置]]
- [[FluentRapidOctree-坏单元修复决策（500阈值）]]
