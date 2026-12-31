---
type: concept
title: Fluent可逆反应-反向速率与禁用模型
question: Fluent 中启用 Include Backward Reaction 后反向速率常数如何计算，哪些 TCI 模型不支持该选项？
description: 依据 §19.1.2，启用 Include Backward Reaction 后产物速率指数锁定为化学计量系数，反向速率常数由式 7.24 依标准态焓与熵计算，也可自定义反向 Arrhenius；EDM 与 Finite-Rate/EDM 不可用。
aliases: [Include Backward Reaction, reverse rate constant, reversible reaction Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70103-#L70131"
related: ["[[Fluent湍流-化学相互作用模型选型]]", "[[FluentArrhenius参数-英国单位制仍须SI输入]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent可逆反应-反向速率与禁用模型

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

启用 **Include Backward Reaction** 后，产物速率指数被锁定为产物化学计量系数，反向速率常数由式 7.24 按标准态焓与熵计算；该选项不适用于 **Eddy-Dissipation** 与 **Finite-Rate/Eddy-Dissipation** 模型（`#L70103-#L70131`）。

## 依据

- 勾选后产物的 rate exponent 设为等于 stoichiometric coefficient 且不能编辑；反向速率常数由 §7 式 7.24 得到（`#L70103-#L70117`）。
- 使用默认反向速率计算时，需要物种的标准态焓与熵（standard-state enthalpy and entropy）（`#L70119-#L70123`）。
- 若已知逆向反应速率参数，可不用默认计算而自行指定 backward Arrhenius parameters（`#L70123-#L70127`）。
- 手册明确：该选项不适用于 eddy-dissipation 或 finite-rate/eddy-dissipation 模型（`#L70129-#L70131`）。

## 边界

- 反向速率也可由自定义 Arrhenius 给出；此时不套用默认式 7.24 计算，且速率指数可编辑（`#L70123-#L70127`）。
- 本页不重写式 7.24 的具体表达式。

## 相关

- [[Fluent湍流-化学相互作用模型选型]]：EDM 与 Finite-Rate/EDM 的适用范围。
- [[FluentArrhenius参数-英国单位制仍须SI输入]]：速率常数单位口径。
- [[Ansys Fluent User's Guide]]：原书来源。
