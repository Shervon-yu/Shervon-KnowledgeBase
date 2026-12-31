---
type: concept
title: Fluent预混燃烧-模型限制与G方程非稳态要求
question: Fluent 预混燃烧模型对求解器、流态、污染物模型、离散相和 G 方程稳定性有哪些限制？
description: 预混燃烧模型仅支持压力基求解器与湍流亚声速爆燃；不能与污染物（soot/NOx）模型或反应性离散相同用；G 方程只能配非稳态求解器，稳态可用 C 方程或部分预混模型。
aliases: [预混燃烧限制, premixed combustion limitations, G方程稳态限制, 预混污染物模型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.2.1
    lines: "#L74264-#L74274"
related: ["[[Fluent预混燃烧-启用与求解流程]]", "[[Fluent非预混燃烧-化学模型选型对照]]", "[[Fluent部分预混-FGM启用与优势与进度变量定义]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent预混燃烧-模型限制与G方程非稳态要求

> 覆盖：§20.2.1 Limitations of the Premixed Combustion Model（#L74264-#L74274）

## 前提

判定一个算例能否使用 Fluent 的 Premixed Combustion 模型（Species Model → Model，非预混/部分预混之外的纯预混模型）。

## 限制清单（逐条）

| 限制维度 | 规定 | 依据 |
|:---|:---|:---|
| 求解器 | 必须使用 **pressure-based** 压力基求解器；**density-based 密度基求解器不可用**预混燃烧模型 | #L74266 |
| 流动/火焰类型 | 仅对**湍流、亚声速流动**有效；这类火焰称 deflagration（缓燃）；爆炸/爆轰（detonation，冲击波后热量点燃可燃混合物）须用 density-based 求解器的 finite-rate 有限速率模型模拟 | #L74268 |
| 污染物模型 | 预混燃烧模型**不能与污染物模型（soot 与 NOx）同时使用**；但完全预混系统可改用 partially premixed 模型（该模型可与污染物模型联用） | #L74270 |
| 离散相 | 不能用预混燃烧模型模拟**反应性**离散相颗粒（会产生部分预混系统）；仅允许**惰性颗粒** | #L74272 |
| G 方程时间项 | G-Equation 模型**只能配非稳态求解器**（因追踪火焰锋面时间演化）；RANS 稳态倾向解可通过推进到定常来实现 | #L74274 |

## 求解器选择要点（与 §20.2.3 的对应）

- G 方程 = 追踪火焰锋面位置——非稳态必选；C 方程 = 求解反应进度变量——稳态/非稳态均可（C Equation 与 G Equation 均是 Species Model 的 Premixed Model 可选项，见 §20.2.3 #L74332-#L74334）。
- 若问题本质是爆轰或密度基高速可压缩火焰，应转向有限速率化学+密度基求解器，而不是改预混模型参数 #L74268。
- 需要 soot/NOx 后处理时，改选 Partially Premixed Combustion 并选 C 方程（FGM 也只支持 c-equation 部分预混模型，§20.3.1 #L74480-#L74482）。

## 常见误用

- 在 density-based 下选 Premixed Combustion 会提示不可用 #L74266。
- 给预混算例注入燃烧颗粒（不惰性）会破坏预混前提，应改部分预混或非预混/DPM 模型 #L74272。
- 稳态算例直接勾 G-Equation 不可行；要么 C Equation，要么改用瞬态推进至定常 #L74274。

## 相关

- [[Fluent预混燃烧-启用与求解流程]]
- [[Fluent非预混燃烧-化学模型选型对照]]
- [[Fluent部分预混-FGM启用与优势与进度变量定义]]
