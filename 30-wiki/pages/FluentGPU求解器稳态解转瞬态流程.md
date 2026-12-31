---
type: concept
title: FluentGPU求解器稳态解转瞬态流程
question: 在 Fluent GPU 求解器中，如何从稳态解切换到瞬态计算？
description: 推荐流程：先把 case 设为 steady→计算稳态解→在 General 任务页把 case 改为 transient→计算瞬态解。原文另注明：定义热效应并求解能量方程时，用稳态解初始化瞬态算例不能正确工作，须按本流程处理。
aliases: [Transitioning from a Steady-State Solution to a Transient Calculation, GPU稳态转瞬态, Fluent稳态到瞬态]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §37.11
    lines: "#L108841-#L108854"
  - book: Ansys Fluent User's Guide
    section: §37.10
    lines: "#L108825-#L108829"
related: ["[[FluentGPU求解器基本分析流程]]", "[[FluentGPU求解器限制与口径偏差速查]]", "[[FluentGPU求解器支持的功能与设置范围速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentGPU求解器稳态解转瞬态流程

> 覆盖：《Ansys Fluent User's Guide》§37.11（#L108841-#L108854）；并引 §37.10 相关限制（#L108825-#L108829）。页型：P-02 操作流程页。

## 目标与前提

计算瞬态算例时，通常先算一个稳态解再跑瞬态计算（《Ansys Fluent User's Guide》§37.11 #L108843）。原文给出的从稳态解过渡到瞬态计算的推荐步骤见下表。§37.10 另限定：当算例定义了热效应（Modeling Thermal Energy，p.2163）并使用稳态解初始化瞬态算例时，在求解 energy equation 的情况下不能正确工作，可通过执行本流程解决（§37.10 #L108825-#L108829）。

## 有序步骤（§37.11）

| 步 | 操作 | 说明 / 出处 |
|:---:|:---|:---|
| 1 | 把 case 设置为稳态（steady） | Set up your case as steady（#L108845） |
| 2 | 计算稳态解 | Calculate the steady-state solution（#L108847） |
| 3 | 在 **General** 任务页把 case 改为瞬态 | Change the case to transient within the general task page（See General Task Page，p.4718）（#L108849） |
| 4 | 计算瞬态解 | Calculate the transient solution（#L108851） |

## 完成判据与注意

- 原文未给稳态收敛到何种残差才能切换的数值判据；流程仅规定“先稳态求解→改瞬态→瞬态求解”（#L108843-#L108851）。
- 该流程也是 §37.10 所列“热效应 + 稳态解初始化瞬态失效”的解决路径（#L108825-#L108829）。
- 把稳态求解器设置改为瞬态后，原文 §37.10 提示可能需要重新定义 report definitions（[[FluentGPU求解器限制与口径偏差速查]]）；监视器与报告定义须在初始化前或计算前定义（§37.10 #L108815）。
- 二阶瞬态重启时，重启后的第一个时间步使用一阶 Backward Euler 格式（§37.10 #L108837）。

## 相关

- [[FluentGPU求解器基本分析流程]]
- [[FluentGPU求解器限制与口径偏差速查]]
- [[FluentGPU求解器支持的功能与设置范围速查]]
- [[Ansys Fluent User's Guide]]
