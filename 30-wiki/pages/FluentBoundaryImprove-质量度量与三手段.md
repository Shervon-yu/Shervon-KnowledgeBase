---
type: concept
title: FluentBoundaryImprove-质量度量与三手段
question: Boundary Improve 可基于哪些质量度量？Skewness、Size Change、Aspect Ratio、Area 与 Smoothing、Swapping 各自需要什么参数？
description: 依据 §7.6.4：Boundary Improve 可选 skewness、size change、aspect ratio、area 四种度量；前三者需 quality limit、angle 与迭代次数；Smoothing 只移节点，Swapping 换边。
aliases: [Boundary Improve质量度量, 边界改善参数, 边界平滑与交换]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.4
    lines: "#L23424-#L23458"
related: ["[[Fluent边界网格改进-质量度量与边长交换判据]]", "[[Fluent四面体-网格生成失败排查树]]"]
supersedes: []
updated: 2026-12-31
---

# FluentBoundaryImprove-质量度量与三手段

> 覆盖：《Ansys Fluent User's Guide》§7.6.4（`#L23424-#L23458`）

## 查询对象与口径

网格模式边界改善的目标函数与三种手段（`#L23424-#L23458`）。

| 质量度量（Quality Method） | 需要的控制 | 作用 |
|:--|:--|:--|
| Skewness | Quality Limit、Angle、Improvement Iterations | 降低偏斜 |
| Size Change | Quality Limit、Angle、Improvement Iterations | 抑制相邻面尺寸突变 |
| Aspect Ratio | Quality Limit、Angle、Improvement Iterations | 控制长宽比 |
| Area | Minimum Relative Size、Minimum Absolute Size | 先折叠面积小于指定最小绝对尺寸的面，再 swap/smooth；后者为相对尺寸 |

| 手段 | 做什么 | 不做什么/注意 |
|:--|:--|:--|
| Improve（按度量） | 按所选 Quality Method 迭代改善 | 前三度量必须给 Quality Limit 和 Angle |
| Smoothing | 仅重新定位节点 | 不改变网格拓扑（`#L23450`） |
| Swapping | 选更合适的对角线替换两三角的共享边，使面符合 Delaunay | 判据与棱柱传播见互链页（`#L23454-#L23458`） |

## 边界

- 源文未给出四度量的数值质量上限，它们由用户按算例给定；本页不编造默认阈值。
- 若边界三角 zone 为棱柱层 cap face zone，Swapping 自动向棱柱层传播。
- [[Fluent边界网格修复-ModifyBoundary操作清单]]
