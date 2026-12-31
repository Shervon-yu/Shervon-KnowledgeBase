---
type: concept
title: Fluent刚性化学-特征时间τ默认与密度基限温
question: Fluent Stiff Chemistry Solver 在压力基稳态与瞬态计算中如何确定化学特征时间 τ？
description: 依据 §19.1.3，压力基稳态用式 19.8 的 τ，默认取单元内最小对流或扩散时间尺度的十分之一；压力基瞬态 τ 等于流动时间步。密度基求解器不使用该 τ，另见默认稳定化参数页。
aliases: [Stiff Chemistry Solver time scale, tau default one tenth, temperature positivity rate limit]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70423-#L70441"
related: ["[[Fluent化学求解器-可用条件与选型]]", "[[Fluent压力速度耦合算法与欠松弛]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent刚性化学-特征时间τ默认与密度基限温

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

Stiff Chemistry Solver 在**压力基稳态**用式 19.8 的化学特征时间 $\tau$，默认取单元内**最小对流或扩散时间尺度的十分之一**；**压力基瞬态** $\tau$ 等于流动时间步（`#L70423-#L70429`）。

## 依据

- 压力基稳态：$\tau$ 默认是单元内 minimum convective or diffusive time scale 的 1/10（`#L70423-#L70427`）。
- 压力基瞬态：$\tau$ 取 flow time step（`#L70427-#L70429`）。
- 手册说明密度基求解器改用温度稳定化而不是压力基的 $\tau$ 公式（`#L70431`）。

## 边界

- 式 19.8 的完整形式不在本页重写；记住默认值仅是起点，收敛困难时可按手册调整。
- 密度基的温度正性限幅速率与温度时间步缩减因子默认值见 [[Fluent密度基刚性化学-默认稳定化参数速查]]。

## 相关

- [[Fluent化学求解器-可用条件与选型]]：Stiff Chemistry Solver 的 TCI 前提。
- [[Fluent密度基刚性化学-默认稳定化参数速查]]：密度基求解器的对应稳定化参数。
- [[Fluent压力速度耦合算法与欠松弛]]：瞬态时间步与稳定性背景。
- [[Ansys Fluent User's Guide]]：原书来源。
