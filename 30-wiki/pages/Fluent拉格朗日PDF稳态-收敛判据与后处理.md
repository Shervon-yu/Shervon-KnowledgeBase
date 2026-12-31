---
type: concept
title: Fluent拉格朗日PDF稳态-收敛判据与后处理
question: Fluent 稳态 Lagrangian PDF 输运为什么不能仅凭流场残差判定收敛，应如何检查组分与能量并滚动平均以降低统计波动？
description: 依据 §19.2.1，Fluent 常先显示流场收敛而后组分才收敛；应降低 Residual Monitors 默认判据，核对总传热率平衡并监测出口温度与组分至稳态，同时用迭代平均（默认 50 次）压低统计残差。
aliases: [Lagrangian PDF steady convergence, PDF composition convergence criteria, PDF running average]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L71789-#L72132"
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L72015-#L72029"
related: ["[[Fluent拉格朗日PDF稳态-迭代平均默认值速查]]", "[[Fluent残差定义与收敛判据]]", "[[Fluent化学求解器-可用条件与选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent拉格朗日PDF稳态-收敛判据与后处理

> 覆盖：《Ansys Fluent User's Guide》§19.2（#L71789-#L72132）

## 单点断言

稳态 Lagrangian PDF 计算中，**流场先显示收敛不等于组分已收敛**；应降低 Residual Monitors 默认收敛判据，检查总传热率平衡并监测出口温度/组分达到稳态，同时采用迭代平均抑制统计波动（`#L72015-#L72029`）。

## 依据

- 由于密度/流场统计波动，Fluent 常先报告 flow 收敛，之后 composition 才收敛（`#L72015-#L72019`）。
- 手册建议：降低 Residual Monitors 中默认的收敛标准；检查 Flux Reports 的 Total Heat Transfer Rate 平衡；监测出口温度和物种直到稳定（`#L72019-#L72023`）。
- 稳态 PDF 使用迭代平均降低统计残差：Iterations in Average 默认 **50**，建议使用到稳态；之后设 Iteration Increment 为 0–1（建议 **0.2**）逐步增加平均次数以压低统计残差（`#L72025-#L72029`）。

## 边界

- 上述平均针对 steady Lagrangian PDF；unsteady Lagrangian PDF 组分统计**不做**迭代平均。
- 降低残差判据不等同于自动满足组分稳态；需同时看能量平衡与出口监测曲线。
- 残差默认定义见旧页，本页不重复。

## 相关

- [[Fluent拉格朗日PDF稳态-迭代平均默认值速查]]：Iterations in Average 与 Iteration Increment 取值。
- [[Fluent残差定义与收敛判据]]：残差判据的一般定义。
- [[Fluent化学求解器-可用条件与选型]]：PDF 所用 Stiff Chemistry Solver 的前提。
- [[Ansys Fluent User's Guide]]：原书来源。
