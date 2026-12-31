---
type: concept
title: Fluent梯度优化器-监控曲线判读与灵敏度失配
question: Fluent 梯度优化器的优化历史监控里实线与虚线分别是什么，两者不吻合说明什么，Normalize 与 Plot All Optimization IDs 有什么用？
description: 依据用户指南 §48.2.6，说明实线为流动求解得到的观测量值、虚线为当前值加当前设计迭代预期变化，二者对不上表示灵敏度不准确，需改善流动/伴随收敛或减小优化步长值。
aliases: [adjoint optimization history monitor, expected observable values, sensitivity mismatch]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.6
    lines: "#L131620-#L131652"
related: ["[[Fluent梯度优化器-停止判据与继续方式]]", "[[Fluent梯度优化器-设置与运行流程]]", "[[Fluent伴随求解-稳定化方案]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent梯度优化器-监控曲线判读与灵敏度失配

> 覆盖：《Ansys Fluent User's Guide》§48.2.6（`#L131620-#L131652`）。

## 单点断言

Adjoint Optimization History Monitor 中：**Observable Values 实线**是每次流动求解得到的观测量值；**Expected Observable Values 虚线**是当前观测量值加上当前设计迭代因变形/调参预计产生的变化（`#L131620-#L131652`）。同一优化 ID 下虚线与实线（同色）**不吻合即说明灵敏度不准确**，应先改善流动与伴随收敛，或减小 Objectives 的优化步长/目标变化值，而不能据此判定优化器失效（`#L131632-#L131652`）。

## 依据

- 监控入口：Optimizer 对话框的 Monitor...（不可与 NEWUOA 等无梯度方法同用，见 [[Fluent网格变形优化器-非梯度优化算法选型]]）。
- Normalize 按第一设计迭代的值归一化，便于多目标同图比较；Plot All Optimization IDs 绘制 Objectives 表所有行，或仅绘指定 Optimization ID（`#L131620-#L131652`）。
- 优化是否停止另看收敛判据（预期变化/初始值、实际变化/初始值）见 [[Fluent梯度优化器-停止判据与继续方式]]。

## 适用范围与边界

- 监控曲线只示意当前迭代预期与实测是否一致；灵敏度质量还受流场/伴随解的一致性制约（[[Fluent伴随求解-稳定化方案]]）。
- 湍流模型优化的观测量定义见 [[Fluent湍流模型优化-目标观测量定义流程]]。

## 相关

- [[Fluent梯度优化器-停止判据与继续方式]]：收敛判据与停止。
- [[Fluent梯度优化器-设计迭代与步长策略]]：减小步长与步长减半规则。
- [[Fluent梯度优化器-设置与运行流程]]：Monitor 设置入口。
