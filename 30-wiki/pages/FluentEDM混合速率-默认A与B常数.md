---
type: concept
title: FluentEDM混合速率-默认A与B常数
question: Fluent 的 Eddy-Dissipation 模型中反应物和产物的混合速率常数 A、B 默认是多少，手册建议何时修改？
description: 依据 §19.1.2，Eddy-Dissipation 模型默认混合速率常数 A=4.0（反应物侧）、B=0.5（产物侧）；手册不建议在没有可靠实验数据时修改这两个常数。
aliases: [eddy-dissipation A B constants, Fluent EDM mixing rate default]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70133-#L70137"
related: ["[[Fluent湍流-化学相互作用模型选型]]", "[[Fluent反应速率指数-正反应产物指数为零]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEDM混合速率-默认A与B常数

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

Eddy-Dissipation 模型的混合速率常数默认取 **A = 4.0（反应物侧）**、**B = 0.5（产物侧）**；手册**不建议在没有可靠实验数据时修改**（`#L70133-#L70137`）。

## 依据

- 手册在反应速率参数说明中给出 EDM 的 A、B 默认值：4.0 与 0.5（`#L70133-#L70135`）。
- 手册建议仅在有可靠实验/数据支撑时更改，否则维持默认（`#L70135-#L70137`）。

## 边界

- 数值属于 Eddy-Dissipation（混合受限）速率模型；不是 Arrhenius 指前因子 $A_r$（后者单位与输入规则另建页）。
- 本页不把该默认直接套到 Finite-Rate/Eddy-Dissipation 的 Arrhenius 参数上。

## 相关

- [[Fluent湍流-化学相互作用模型选型]]：EDM 与 Finite-Rate/EDM 的区别。
- [[Fluent反应速率指数-正反应产物指数为零]]：Arrhenius 侧速率指数。
- [[Ansys Fluent User's Guide]]：原书来源。
