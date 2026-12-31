---
type: concept
title: Fluent梯度优化器-停止判据与继续方式
question: Fluent 梯度优化器在什么条件下停止，停止或中断后 Initialize 与 Reset 如何影响迭代计数、监控历史与最优解文件？
description: 依据用户指南 §48.2.6，列出五类停止条件（观测量收敛、达到最大设计迭代数、网格质量无法满足、被中断、出错），并说明继续时 Initialize 会重置 Current Design Iteration 并丢失监控历史，Reset 不重置也不丢失。
aliases: [optimizer stopping criteria, initialize vs reset, 梯度优化器停止]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.6
    lines: "#L131686-#L131781"
related: ["[[Fluent梯度优化器-设计迭代与步长策略]]", "[[Fluent梯度优化器-设置与运行流程]]", "[[Fluent梯度优化器-监控曲线判读与灵敏度失配]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent梯度优化器-停止判据与继续方式

> 覆盖：《Ansys Fluent User's Guide》§48.2.6（`#L131686-#L131781`）。

## 单点断言

梯度优化器在以下情形停止：① 所有观测量在所有工况的收敛判据均满足（预期变化/初始值与实际变化/初始值都低于给定 Convergence Criteria，`#L131534-#L131546`）；② 达到 No. of Design Iterations；③ 形优化中网格质量要求无法满足；④ 被用户中断；⑤ 出错（`#L131686-#L131710`）。停止/中断后继续时，**Initialize 会把 Curr. Design Iteration 重置为 0 并丢失监控历史，Reset 则不重置迭代计数、不丢失监控历史**（`#L131712-#L131748`）。

## 依据

- 继续继续计算时，当前设计解文件先保存为最优解；随后若 Initialize，则可修改设置重新开始，当前解视为最优（`#L131712-#L131748`）。
- 优化中改了会影响观测量的设置时，应 Initialize 或 Reset 让优化器把当前解当作最优，否则自适应步长可能恢复旧最优并撤销改动（`#L131764-#L131770`）。
- Summarize 打印每个设计迭代的报告（观测量、预期/实际变化、流动与伴随是否收敛、网格质量）（`#L131686-#L131710`）。

## 适用范围与边界

- 收敛判据的两个比值口径见 [[Fluent梯度优化器-监控曲线判读与灵敏度失配]]；网格质量触发回退见 [[Fluent梯度优化器-网格质量闸门]]。
- 最优解文件依赖与占盘要求见 [[Fluent梯度优化器-自动保存与Execute Commands关键字速查]]。

## 相关

- [[Fluent梯度优化器-设置与运行流程]]：Optimize 对话框与停止按钮。
- [[Fluent梯度优化器-设计迭代与步长策略]]：停止后继续适用的步长规则。
- [[Fluent梯度优化器-监控曲线判读与灵敏度失配]]：收敛判据字段。
