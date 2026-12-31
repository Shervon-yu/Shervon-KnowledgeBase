---
type: concept
title: Fluent欧拉PDF输运-模型参数默认值速查
question: Fluent Eulerian Composition PDF Transport 中 Stiff Chemistry Solver、温度脉动、气体 Mixing Constant 与 Aggressiveness Factor 的默认值是什么？
description: 依据 §19.2.2，Eulerian PDF 的 Stiff Chemistry Solver 默认关闭；Include Temperature Fluctuations 默认关闭对应单模式；仅 IEM 可用，气体 Mixing Constant 默认 2；Aggressiveness Factor 范围 0–1、默认 0.5。
aliases: [Eulerian PDF defaults, IEM mixing constant default 2, PDF temperature fluctuations default]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L71789-#L72132"
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L71951-#L71973"
related: ["[[Fluent组分PDF输运-Lagrangian与Eulerian选型]]", "[[Fluent化学更新参数-默认值速查]]", "[[Ansys Fluent User's Guide]]", "[[Fluent欧拉PDF-初始化变量与派生场]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉PDF输运-模型参数默认值速查

> 覆盖：《Ansys Fluent User's Guide》§19.2（#L71789-#L72132）

## 查询对象与口径

Eulerian Composition PDF Transport 的 Turbulence/Chemistry 与能量相关参数默认值（`#L71951-#L71973`）。

## 键值表

| 参数/控件 | 默认值或行为 |
|:--|:--|
| **Stiff Chemistry Solver** | 默认 **disabled**；可对 stiff chemical mechanisms 启用（`#L71951`） |
| **Include Temperature Fluctuations** | 默认未启用的单模式（Laminar (one mode)）能量方程忽略温度脉动；勾选后求解 multi-mode（`#L71961-#L71963`） |
| **Mixer / 可用混合模型** | 仅 **IEM** 可用（`#L71963-#L71965`） |
| **Gas Species Mixing Constant** | 默认 **2**（`#L71965`） |
| **Liquid Micro-Mixing** | 启用时不可设置 Mixing Constant（`#L71967-#L71969`） |
| **Aggressiveness Factor** | 取值 **0–1**，默认 **0.5**（`#L71971-#L71973`） |

## 例外与未定项

- Flow Iterations per Chemistry Update 的默认次数手册本段未给出，不填入数值；需要时在 Turbulence/Chemistry 面板按原文核对。
- ODE/ISAT 容差和 PDF 边界条件不在本表范围，另见 §19.3 查表页与 §19.2.2 边界说明。

## 相关

- [[Fluent组分PDF输运-Lagrangian与Eulerian选型]]：Lagrangian/Eulerian 的选择。
- [[Fluent化学更新参数-默认值速查]]：Species Transport 侧类似参数默认值。
- [[Ansys Fluent User's Guide]]：原书来源。
