---
type: concept
title: Fluent反应流密度-欠松弛因子默认与降低范围
question: Fluent 反应流计算中密度的欠松弛因子默认是多少，收敛困难或使用真实气体模型时可降到多大范围？
description: 依据 §19.1.3，反应流密度欠松弛因子默认为 1；若收敛困难可降到 0.5–1，使用真实气体模型时可低至 0.1。
aliases: [density under-relaxation reacting flow, Fluent density URF default 1, real gas density URF 0.1]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70407-#L70411"
related: ["[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent稳态反应流-冷流到点火两步求解]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent反应流密度-欠松弛因子默认与降低范围

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

反应流计算中密度欠松弛因子**默认为 1**；若收敛困难，建议降至 **0.5–1**；若使用真实气体模型，可低至 **0.1**（`#L70407-#L70411`）。

## 依据

- 手册针对反应流 Stability 给出：density under-relaxation factor 默认 1（`#L70409`）。
- 收敛困难时降低到 0.5–1；真实气体（real-gas）模型下可低到 0.1（`#L70409-#L70411`）。

## 边界

- 这些是手册对反应流稳定性的建议范围，不是自动收敛保证；其他方程的 URF 不在此结论内。
- 降低密度欠松弛并不替代场初始化或点火源。

## 相关

- [[Fluent压力速度耦合算法与欠松弛]]：欠松弛的通用机制。
- [[Fluent稳态反应流-冷流到点火两步求解]]：反应流稳定启动流程。
- [[Ansys Fluent User's Guide]]：原书来源。
