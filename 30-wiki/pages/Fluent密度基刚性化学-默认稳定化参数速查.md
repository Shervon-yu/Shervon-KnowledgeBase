---
type: concept
title: Fluent密度基刚性化学-默认稳定化参数速查
question: Fluent 密度基求解器配合刚性化学时，温度正性限幅速率与温度时间步缩减因子的默认值是多少？
description: 依据 §19.1.3，密度基求解器采用温度稳定化：Temperature Positivity Rate Limit 默认 0.2，Temperature Time Step Reduction Factor 默认 0.25；它不使用压力基的 τ 公式。
aliases: [temperature positivity rate limit, temperature time step reduction factor, density-based stiff chemistry defaults]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70431-#L70441"
related: ["[[Fluent刚性化学-特征时间τ默认与密度基限温]]", "[[Fluent化学求解器-可用条件与选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent密度基刚性化学-默认稳定化参数速查

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 查询对象与口径

密度基求解器与刚性化学联用时的温度稳定化参数；与压力基 Stiff Chemistry Solver 的 $\tau$ 方法不同（`#L70431-#L70441`）。

## 键值表

| 参数 | 默认值 | 含义/行为 |
|:--|--:|:--|
| **Temperature Positivity Rate Limit** | **0.2** | 限制温度正性（temperature positivity）的速率（`#L70433-#L70437`） |
| **Temperature Time Step Reduction Factor** | **0.25** | 必要时缩减温度时间步所用的因子（`#L70439-#L70441`） |

## 例外与未定项

- 本页仅列密度基温度稳定化默认值；不要把它们套到压力基的化学特征时间 $\tau$ 上。
- 其它稳定化选项的界面名称以 Fluent 2024 R2 为准。

## 相关

- [[Fluent刚性化学-特征时间τ默认与密度基限温]]：压力基 $\tau$ 的默认口径与两类求解器差异。
- [[Fluent化学求解器-可用条件与选型]]：Stiff Chemistry Solver 可用前提。
- [[Ansys Fluent User's Guide]]：原书来源。
