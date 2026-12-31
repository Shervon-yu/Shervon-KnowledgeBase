---
type: concept
title: Fluent单位制强制口径
question: Fluent 无论选用哪种单位制，哪些输入必须始终用 SI 单位，温度相关多项式物性的温度与系数又必须按什么温标输入？
description: 依据用户指南 §4.1：边界 profiles、源项、自定义场函数、外部生成的 XY 数据文件、UDF 必须始终用 SI 单位；温度相关多项式/分段多项式中的温度始终为 Kelvin 或 Rankine，用 °C/K 时系数按 K，用 °F/°R 时系数按 Rankine。
aliases: [Fluent SI inputs, Restrictions on Units, boundary profiles SI, source terms SI, UDF SI, temperature polynomial units]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.1
    lines: "#L34249-#L34268"
related: ["[[Fluent内建单位制]]", "[[Fluent自定义单位的换算系数与偏置]]", "[[Fluent网格文件长度按米假定]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent单位制强制口径

## 单点断言

无论当前选用哪种单位制，**边界 profiles、源项、自定义场函数、外部生成的 XY 数据文件、UDF** 五类输入必须始终以 SI 单位定义（`#L34251-#L34263`）；物性若用温度相关多项式/分段多项式定义，公式中温度始终取 Kelvin 或 Rankine（`#L34267`）。

## 规则依据

| 规则 | 原文规定 | 出处 |
|:---|:---|:---|
| 强制 SI 的输入 | Boundary profiles；Source terms；Custom field functions；Data in externally-created XY plot files；User-defined functions | `#L34253-#L34263` |
| 温度多项式的单位 | 温度始终为 Kelvin 或 Rankine | `#L34267` |
| 当前温标为 °C 或 K | 多项式系数按 Kelvin 输入 | `#L34267` |
| 当前温标为 °F 或 Rankine | 多项式系数按 Rankine 输入 | `#L34267` |
| 适用范围 | 定义 material property 的温度相关 polynomial 或 piecewise-polynomial 函数 | `#L34267` |

## 边界

- 本页只覆盖 §4.1 的强制 SI 输入与温度多项式温标口径；四套内建单位制见 [[Fluent内建单位制]]，自定义单位换算见 [[Fluent自定义单位的换算系数与偏置]]，读入网格按米假定见 [[Fluent网格文件长度按米假定]]。
- 原文没有把"角速度/角度/温度可改单位"列在本节；不同输入采用不同单位制的总体说明在 §4.3–§4.4，本页不把其当作 §4.1 的例外条款。

## 相关

- [[Fluent内建单位制]]
- [[Fluent自定义单位的换算系数与偏置]]
- [[Fluent网格文件长度按米假定]]
- [[Ansys Fluent User's Guide]]
