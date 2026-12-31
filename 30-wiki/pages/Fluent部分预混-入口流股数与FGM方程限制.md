---
type: concept
title: Fluent部分预混-入口流股数与FGM方程限制
question: Fluent 部分预混燃烧模型对入口流股数、单双混合物分数与 FGM 配合的预混方程有什么限制？
description: 部分预混继承非预混与预混模型的全部假设与限制：单混合物分数方法限于两股入口流（纯燃料、纯氧化剂或混合气），双混合物分数可扩到三股但计算开销大；FGM 仅限 c-Equation 部分预混模型。
aliases: [partial premixed limitations, 单混合分数两入口, two-mixture-fraction three streams, FGM c-equation限制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.1
    lines: "#L74478-#L74482"
related: ["[[Fluent部分预混-状态关系模型选型对照]]", "[[Fluent部分预混-启用与求解流程]]", "[[Fluent非预混-次要流启用条件与开销]]", "[[Fluent预混燃烧-模型限制与G方程非稳态要求]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-入口流股数与FGM方程限制

> 覆盖：§20.3.1 Limitations（#L74478-#L74482）

## 结论（单点断言）

部分预混模型直接继承非预混与预混两套模型的理论、假设和限制；其中最固定的两条是：**单混合物分数方法最多两股入口流**（可各自是纯燃料、纯氧化剂或燃料+氧化剂混合气），**双混合物分数模型可扩到三股入口流但带来很大的计算开销**；**FGM（Flamelet Generated Manifold）只能用于 c-Equation 部分预混模型**（#L74480-#L74482）。

## 流股限制表

| 混合物分数方法 | 允许入口流股数 | 各流股允许组成 | 计算代价 |
|:---|:---|:---|:---|
| 单混合物分数 | **2 股** | 每股可为纯燃料、纯氧化剂或燃料+氧化剂混合物（因此可直接把预混入口定义为 fuel stream，或用当量比设置） | 基准 |
| 双混合物分数（含次要流 secondary） | **3 股** | 燃料流、氧化剂流、次要流（次要流可为燃料/氧化剂/惰性等，见 §20.1.2.3） | **major computational overhead**（显著更大），手册提醒运行时多维 PDF 积分代价高 #L74480 |

## FGM 与方程的绑定

| 部分预混预混方程 | 可用的 FGM？ | 依据 |
|:---|:---|:---|
| **C Equation** | 可用 Flamelet Generated Manifold（State Relation 之一） | #L74482、#L74526 |
| **G Equation** | 不可用 FGM（只能 Chemical Equilibrium 或 Steady Diffusion Flamelet） | #L74482、#L74528 |

## 继承自两套母模型的限制（摘要）

- 继承非预混模型的限制：单/双混合分数、绝热/非绝热、PDF 表建表与边界约定等（见 §20.1 相关页）。
- 继承预混模型的限制：压力基求解器、仅湍流亚声速爆燃、不能与污染物（soot/NOx）模型同用（部分预混本身可以配污染物模型，但燃烧子模型仍需满足压力基等条件）、仅惰性离散相，以及 G 方程仅非稳态（§20.2.1 #L74264-#L74274，§20.3.1 明确要求参照预混限制 #L74480）。
- 多股进气的 3 股情形用两混合物分数（双混合物分数）扩展即可；若想避免 3 股以上带来的高代价，可尝试合并入口流股或把次要流用当量比方式并入。

## 相关

- [[Fluent部分预混-状态关系模型选型对照]]
- [[Fluent部分预混-启用与求解流程]]
- [[Fluent非预混-次要流启用条件与开销]]
- [[Fluent预混燃烧-模型限制与G方程非稳态要求]]
