---
type: concept
title: Fluent拉格朗日PDF非稳态-不做迭代平均
question: Fluent 非稳态 Lagrangian PDF 输运的组分统计是否采用迭代平均，若统计散差大应如何改善？
description: 依据 §19.2.1，非稳态 Lagrangian PDF 采用 fractional-step：先推进 PDF 颗粒时间步再求解流场；组分统计不做迭代平均，统计误差应通过增加每单元颗粒数（或在低速密度耦合问题中降低密度欠松弛）来减小。
aliases: [unsteady Lagrangian PDF no iterative averaging, particles per cell PDF scattering, fractional step PDF]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L71789-#L72132"
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L72041-#L72047"
related: ["[[Fluent拉格朗日PDF稳态-迭代平均默认值速查]]", "[[Fluent组分PDF输运-Lagrangian与Eulerian选型]]", "[[Fluent压力速度耦合算法与欠松弛]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent拉格朗日PDF非稳态-不做迭代平均

> 覆盖：《Ansys Fluent User's Guide》§19.2（#L71789-#L72132）

## 单点断言

非稳态 Lagrangian PDF 输运采用 fractional-step 推进，**其组分统计不做迭代平均**；散差主要靠增加每单元 PDF 颗粒数来降低，低速密度耦合问题还可降低密度欠松弛（`#L72041-#L72047`）。

## 依据

- 非稳态 Lagrangian PDF：先在一个时间步内推进 PDF particles，然后求解相应时间步的流动（`#L72041-#L72043`）。
- 手册明确组分统计**不**进行迭代平均（`#L72043-#L72045`）。
- 低速下通过 density 与流场耦合；统计误差可通过增加每单元 `particles per cell` 或减小 density under-relaxation 改善（`#L72045-#L72047`）。
- 可压缩 ideal-gas density method 下，颗粒内能每时间步增加 $p\Delta V$（`#L72047`）。

## 边界

- “不做迭代平均”针对 **unsteady** Lagrangian PDF；稳态 Lagrangian PDF 有 Iterations in Average 与 Iteration Increment。
- fractional-step 的时间步推进顺序不等于一般稳态的压力-速度迭代顺序。

## 相关

- [[Fluent拉格朗日PDF稳态-迭代平均默认值速查]]：稳态下的迭代平均默认值。
- [[Fluent组分PDF输运-Lagrangian与Eulerian选型]]：Lagrangian/Eulerian 选择。
- [[Fluent压力速度耦合算法与欠松弛]]：密度欠松弛的一般作用。
- [[Ansys Fluent User's Guide]]：原书来源。
