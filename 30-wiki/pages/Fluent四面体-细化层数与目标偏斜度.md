---
type: concept
title: Fluent四面体-细化层数与目标偏斜度
question: 基于偏斜度的四面体细化中，Number of Levels 每升一级对偏斜度阈值、分辨率和单元数有什么影响，每级的两趟分别做什么？
description: 依据 §7.10.1.1（P-01），Number of Levels 每升一级降低偏斜度阈值，分辨率与单元数增加、平均偏斜度下降；每级含两趟：按该级阈值一趟，再用高阈值并放松 Min Boundary Closeness 一趟。
aliases: [Number of Levels, 偏斜度细化两趟, skewness based refinement]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.10.1.1
    lines: "#L26975-#L26983"
related: ["[[Fluent四面体-自动初始化流程与失败判据]]", "[[Fluent四面体-目标偏斜度可达值与改进算法速查]]", "[[Fluent网格质量评价指标]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent四面体-细化层数与目标偏斜度

> 覆盖：《Ansys Fluent User's Guide》§7.10.1.1（`#L26975-#L26983`）

## 单点断言

基于偏斜度的细化用 **Number of Levels** 控制重复次数：**每升一级，单元偏斜度阈值降低**，网格分辨率与单元数增加、平均偏斜度下降（§7.10.1.1，`#L26975-#L26983`）。

## 依据：每级两趟

- 每一级并非只按一个阈值细化一次，而是包含**两趟**：第一趟使用该级阈值；第二趟使用较高阈值，并**放松 Min Boundary Closeness**，以处理受限区域中的高偏斜单元（`#L26979-#L26983`；§7.10.4，`#L27233`）。
- 首级第一趟可能永不结束：细化不断产生更偏斜的单元，多因表面网格有问题（如小间隙内尺寸剧变）。对策是用增量改进选项或增大 Min Node Closeness（`#L26987`）。
- 快过渡（fast transition）选项以更大的尺寸变化率减少单元数；也可选更大 growth rate 的 sizing 选项（`#L26989-#L26993`）。
- Remove Slivers 在细化完成后执行（`#L26985`）。

## 边界

- 细化只作用于活动单元区（§7.10.4，`#L27233`）；哪些区被激活见 [[Fluent四面体-NonFluidType与多单元区激活规则]]。
- 目标偏斜度的可达值、停止线及算法弃用状态属查询信息，见 [[Fluent四面体-目标偏斜度可达值与改进算法速查]]。

## 相关
