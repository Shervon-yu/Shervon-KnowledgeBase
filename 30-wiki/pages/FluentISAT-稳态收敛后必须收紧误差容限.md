---
type: concept
title: FluentISAT-稳态收敛后必须收紧误差容限
question: 开启 ISAT 的稳态算例收敛后，为什么必须降低 ISAT Error Tolerance 并继续迭代，直到什么条件才能停止？
description: 依据 §19.3，稳态算例用默认 ISAT Error Tolerance 0.001 收敛后，必须降低误差容限并继续迭代，直到所关注的物种不再变化；次要物种或污染物往往需要比默认值更低的容限。
aliases: [ISAT steady state tighten tolerance, ISAT Error Tolerance after convergence, ISAT default 0.001]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72133-#L72536"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72203-#L72207"
related: ["[[FluentISAT-容差存储与日志速查]]", "[[Fluent残差定义与收敛判据]]", "[[Fluent化学加速方法-候选选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentISAT-稳态收敛后必须收紧误差容限

> 覆盖：《Ansys Fluent User's Guide》§19.3（#L72133-#L72536）

## 单点断言

开启 ISAT 的稳态算例**收敛后必须降低 ISAT Error Tolerance 并继续迭代**，直到所关注物种不再变化；不能把默认容差 0.001 下得到的稳态收敛直接当作最终精度（`#L72203-#L72207`）。

## 依据

- 默认 ISAT Error Tolerance 为 0.001；对温度与主要 species 可能足够（`#L72203-#L72205`）。
- 对次要 species、污染物或需要更高精度的结果，应使用更小容差（`#L72205-#L72207`）。
- 手册的稳态操作要求：收敛后减小容差并继续求解，验证所关注的物种值不再随继续迭代变化（`#L72207`）。
- 较大容差让 ISAT 表更小、计算更快，但误差更大（`#L72203`）。

## 边界

- 这条是稳态 ISAT 的精度复检要求；非稳态必须一开始就选足够小的容差（`#L72255`），不能套用“先收敛再收紧”的稳态流程。
- 降低容差与 ISAT 表清空、重建或存储上限的交互需结合具体运行；本页只规定收敛后的复检判据。

## 相关

- [[FluentISAT-容差存储与日志速查]]：ISAT/ODE 默认容差与存储。
- [[Fluent残差定义与收敛判据]]：残差收敛与物理量不再变化的区别。
- [[Fluent化学加速方法-候选选型]]：ISAT 在化学加速中的定位。
- [[Ansys Fluent User's Guide]]：原书来源。
