---
type: concept
title: Fluent黏性加热-求解器默认与启用条件
question: Fluent 的黏性加热项在两种求解器下默认如何处理，何时应启用 Viscous Heating？
description: 依据 §16.2.1 第 2 步，压力基求解器默认忽略能量方程中的黏性加热项，密度基始终包含；剪切应力大（如润滑）和/或高速可压缩流应启用，非稳态宜在起始设定且中途不改。
aliases: [Viscous Heating, 黏性耗散, viscous dissipation, 黏性加热开启条件]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.1 Solving Heat Transfer Problems
    lines: "#L64015-#L64023"
related:
  - "[[Fluent导热与对流传热求解设置流程]]"
  - "[[Fluent能量方程欠松弛-默认值与耦合取值]]"
supersedes: []
updated: 2026-12-31
---

# Fluent黏性加热-求解器默认与启用条件

## 单点断言

**压力基求解器**默认忽略能量方程中的黏性加热项，需要时在 Viscous Model 对话框启用 `Viscous Heating`；**密度基求解器**始终包含这些项（§16.2.1，`#L64017-#L64019`）。

## 依据

- 原文：“the viscous heating terms in the energy equation are (by default) ignored by Ansys Fluent when the pressure-based solver is used. They are always included for the density-based solver.”（`#L64019`）
- 适用场合：流体中剪切应力大时（例如润滑问题）和/或高速可压缩流（`#L64019`）。

## 边界

- 入口：`Setup → Models → Viscous Edit...`（`#L64017`）。
- 非稳态算例应在计算开始时确定启用或禁用，**不建议在计算过程中更改**（`#L64021-#L64023`）。
- 密度基求解器无需也无法通过该选项改变——黏性加热总是包含；相关理论式见 Theory Guide 式 (5.10)，本页不复述。

## 相关

- [[Fluent导热与对流传热求解设置流程]]
- [[Fluent能量方程欠松弛-默认值与耦合取值]]
