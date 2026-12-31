---
type: concept
title: Fluent反应速率指数-正反应产物指数为零
question: Fluent 定义 global forward reaction 时产物的速率指数应设为多少，反应物速率指数又如何确定？
description: 依据 §19.1.2，global forward reaction 的产物速率指数必须为 0，反应物速率指数由实验确定；可逆基元反应则两侧速率指数等于各自化学计量系数。
aliases: [global forward reaction rate exponent, product rate exponent zero, reversible elementary rate exponent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69965-#L70101"
related: ["[[FluentArrhenius参数-英国单位制仍须SI输入]]", "[[Fluent可逆反应-反向速率与禁用模型]]", "[[Ansys Fluent User's Guide]]", "[[FluentEDM混合速率-默认A与B常数]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent反应速率指数-正反应产物指数为零

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

定义 **global forward reaction** 时，**产物的速率指数（rate exponent）应为 0**；反应物速率指数按实验观测设定，不机械等于化学计量系数。可逆基元反应（reversible elementary reaction）则两侧速率指数分别等于各自化学计量系数（`#L69965-#L70101`）。

## 依据

- 手册分别解释 finite-rate、global forward、reversible elementary 三类反应速率指数与化学计量系数的关系（`#L69965-#L70021`）。
- 对 global forward reaction，只有反应物速率指数由实验确定，产物速率指数取 0（`#L70003-#L70021`）。
- 例：$\mathrm{CH_4+2O_2\rightarrow CO_2+2H_2O}$ 中手册区分了 stoichiometric coefficients 与 global forward 的 rate exponents（`#L69990-#L70021`）。

## 边界

- “产物指数为 0”只针对 global forward reaction；可逆基元或含逆反应的可逆设置不套用该规则。
- 自定义 reverse 速率常数时，产物速率指数可改，见 [[Fluent可逆反应-反向速率与禁用模型]]。

## 相关

- [[FluentArrhenius参数-英国单位制仍须SI输入]]：速率参数的输入单位。
- [[Fluent可逆反应-反向速率与禁用模型]]：反向速率指数与适用 TCI。
- [[Ansys Fluent User's Guide]]：原书来源。
