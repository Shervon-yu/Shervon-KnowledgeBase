---
type: concept
title: Fluent表面位点-初始覆盖度归一规则
question: Fluent 表面位点模型中，初始位点覆盖度之和在稳态与瞬态计算下是否都必须等于 1？
description: 依据 §19.1.2，瞬态表面反应要求初始位点覆盖度之和等于 1（必须归一）；稳态计算仅推荐等于 1，并非强制要求。位点密度典型范围 10^-8–10^-6 kmol/m²。
aliases: [initial site coverage sum 1, site density Fluent, surface site species]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70180-#L70225"
related: ["[[Fluent壁面反应-表面反应热默认忽略]]", "[[Fluent组分输运-物种数上限与超限禁用模型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表面位点-初始覆盖度归一规则

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

**瞬态**表面反应要求初始位点覆盖度之和 **等于 1**（must sum to 1）；**稳态**表面反应中等于 1 只是**推荐**（recommended），不是硬性要求（`#L70217-#L70221`）。

## 依据

- 位点密度 Site Density 的典型量级为 $10^{-8}$–$10^{-6}\ \mathrm{kmol/m^2}$（`#L70180-#L70203`）。
- 对稳态计算，手册推荐初始 site coverage 之和为 1，但用“recommended”而非“required”（`#L70217-#L70219`）。
- 对非稳态计算，手册用“requires”明确要求覆盖度之和为 1（`#L70221`）。

## 边界

- “和为 1”针对初始位点覆盖度；反应过程中覆盖度由表面化学与输运演化，本页不把它表述为瞬态全程约束。
- 位点物种/表面物种在物种数超过 50 时不可用，见超限禁用页。

## 相关

- [[Fluent壁面反应-表面反应热默认忽略]]：壁面反应另一默认口径。
- [[Fluent组分输运-物种数上限与超限禁用模型]]：表面/位点物种的物种数限制。
- [[Ansys Fluent User's Guide]]：原书来源。
