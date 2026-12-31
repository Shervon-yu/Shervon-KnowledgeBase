---
type: concept
title: Fluent容忍网格工作流-局部增长率扩展至全域
question: Fluent 容忍网格工作流中，局部设置的增长率（growth rate）会只作用于局部吗？
description: 用户指南 §4.1 列出的限制：在域内局部施加的 growth rate 会扩展到整个域，尤其当局部增长率小于全局增长率时；不能靠局部小增长率把加密效果限制在局部。
aliases: [局部增长率, localized growth rate, growth rate 全域扩展, 容忍网格工作流限制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.1
    lines: "#L14856-#L14923"
related: ["[[Fluent引导工作流-局部加密面区的保留与删除条件]]", "[[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent容忍网格工作流-局部增长率扩展至全域

> 覆盖：《Ansys Fluent User's Guide》§4.1 Fault-tolerant Meshing Workflow Limitations（#L14856-#L14923）

## 定义

在 Fluent 的 Fault-tolerant Meshing（容忍网格）工作流中，**局部施加的 growth rate（增长率）不会只停留在局部，而会扩展到整个计算域**；原文特别指出，当局部 growth rate 的取值小于全局 growth rate 时更会如此（《Ansys Fluent User's Guide》§4.1，`#L14868`）。

原文给出的理由是要“确保域内处处网格平滑”（To ensure a smooth mesh everywhere in the domain）（`#L14868`）。

## 判据：局部增长率的实际作用范围

| 条件 | 手册表述的实际效果 | 出处 |
|:--|:--|:--|
| 在域内局部区域施加 growth rate | 该增长率会扩展到全域（extend to the full domain） | `#L14868` |
| 局部 growth rate 值 **小于** 全局 growth rate 值 | 上述全域扩展尤其会如此（especially when…） | `#L14868` |

关键在于：手册把“局部增长率扩展到全域”作为一个既定限制描述，而不是需要用户选择的开关；其目的是保持全域网格尺寸的平滑过渡（`#L14868`）。因此，**不能把“局部设置小 growth rate”当作把细化限制在局部的手段**。

## 适用范围与边界

- 本页只收录 §4.1 限制清单中关于 **growth rate 作用范围** 这一条；该节同时列出的构造面过薄、CAD 导入、边界层、Write into memory 等其它限制不在本页展开（`#L14858`、`#L14860`、`#L14894`、`#L14918`）。
- 手册只作定性表述，未给出增长率随距离扩散的函数、阈值或近似公式；本页不补写定量关系。
- “局部 growth rate 小于全局 growth rate 时尤其如此”是手册强调的加重情形，并不表示局部值大于全局值时就一定不会扩展（`#L14868`）。
- 局部尺寸场中的 Wrap 与 Target 尺寸设置见 [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]；局部加密区的自动生成设置见 [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]。

## 相关

- [[Fluent引导工作流-局部加密面区的保留与删除条件]]：Add local refinement 对局部加密面区的保留/删除规则。
- [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]：Offset Surface 加密区自动生成的 soft/BOI 尺寸控制示例。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：局部加密所依赖的尺寸场体系。
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]：尺寸控制中硬尺寸与软尺寸的关系。
- [[Fluent网格质量评价指标]]：网格质量度量与平滑过渡的评价背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
