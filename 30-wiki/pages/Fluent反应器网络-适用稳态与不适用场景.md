---
type: concept
title: Fluent反应器网络-适用稳态与不适用场景
question: Fluent 的 Reactor Network Model 适用于哪类燃烧问题，哪些固有不稳定燃烧现象不适用？
description: 依据 §19.1.3，反应器网络把详细化学动力学与 CFD 流场解耦，适用于动力学不显著改变流场的稳态问题（如污染物生成）；固有不稳定的点火或全局熄火不适用，统计稳态的非稳态流可用时间平均场。
aliases: [Reactor Network Model applicability, reactor network ignition extinction, statistically steady reactor network]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L71687-#L71691"
related: ["[[Fluent反应器网络-默认参数速查]]", "[[Fluent非预混燃烧设置步骤]]", "[[Fluent湍流-化学相互作用模型选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent反应器网络-适用稳态与不适用场景

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

Reactor Network Model 将详细化学动力学与 CFD 流场解耦，适用于**动力学不显著改变流场的稳态问题**（如污染物生成）；**固有不稳定的点火或全局熄火**不适用，统计稳态的非稳态流（如 LES）可采用时间平均场（`#L71687-#L71691`）。

## 依据

- 手册定位：先以快速化学 CFD（非预混、部分预混或 Eddy-Dissipation）得到流场，再在少量 reactors 中求解详细机理；化学动力学与流场解耦（`#L71687-#L71689`）。
- 适用于 kinetics 不显著影响 flow 的稳态问题，污染物 formation 是典型例子（`#L71689`）。
- 固有的非稳态 ignition/global extinction 不能用反应器网络；对统计稳态的非稳态流动可用 time-averaged fields（`#L71689-#L71691`）。

## 边界

- 模型不求解化学反应对湍流/流场的反馈，不能用于火焰稳定由详细动力学强耦合控制的情形。
- 它不是 LES/DES 的替代，只在统计稳态前提下用时间平均场提取流场数据。

## 相关

- [[Fluent反应器网络-默认参数速查]]：反应器数、ODE 与收敛容差默认值。
- [[Fluent非预混燃烧设置步骤]]：先做流场 CFD 的非预混路线。
- [[Fluent湍流-化学相互作用模型选型]]：Fast chemistry CFD 的 TCI 选择。
- [[Ansys Fluent User's Guide]]：原书来源。
