---
type: concept
title: Fluent壁面粗糙度-与湍流模型组合的禁用范围
question: Fluent 中启用壁面粗糙度（roughness height/constant）时，哪些湍流模型与近壁处理组合不允许使用？
description: 用户指南 §15.17.1：带粗糙度的壁面边界不能与以下组合共用——采用 Enhanced Wall Treatment 或 Menter-Lechner 的 ε 方程模型（所有 k-ε 模型、线性压力应变 RSM、DES-Realizable k-ε）、Stress-Omega 或 Stress-BSL RSM、Transition k-kl-ω 以及 LES。
aliases: [wall roughness, roughness height, roughness constant, rough wall, 壁面粗糙度, 粗糙度高度, 粗糙度常数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.17.1
    lines: "#L63223-#L63259"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]", "[[FluentSpalartAllmaras模型设置选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent壁面粗糙度-与湍流模型组合的禁用范围

> 覆盖：《Ansys Fluent User's Guide》§15.17.1（#L63223-#L63259）

## 定义

Fluent 允许在壁面边界条件中指定**粗糙度高度（roughness height）与粗糙度常数（roughness constant）**以模拟粗糙壁面效应（§15.17.1 `#L63223`）。但湍流模型的近壁公式并非都能与壁面粗糙度兼容；指南给出了一份明确的不可组合清单（`#L63241`–`#L63259`）。

## 判据 / 禁用清单

**壁面粗糙度不能用于以下模型 / 近壁处理组合（“CANNOT be used with”）**（`#L63241`–`#L63259`）：

1. 采用 **Enhanced Wall Treatment（EWT）** 或 **Menter-Lechner** 近壁处理的 ε 方程模型，包括：
   - 所有 k-ε 模型（Standard、RNG、Realizable）；
   - 采用线性压力应变（linear pressure-strain）的雷诺应力模型（RSM）；
   - 采用 Realizable k-ε 的 DES；
2. 采用 **Stress-Omega** 或 **Stress-BSL** 的 ω 基雷诺应力模型；
3. **Transition k-kl-ω** 转捩模型；
4. **LES**（大涡模拟）。

上述组合若同时启用粗糙度，Fluent 的模型假设不再成立（近壁处理假定光滑壁面）；需改用兼容组合或不做粗糙度设置。

## 适用范围与边界

- 本清单是“不可用”边界；对可用的壁面函数类组合（如标准/可扩展壁面函数 k-ε、SA、标准/BSL/SST k-ω 等），壁面粗糙度才可按边界条件输入。粗糙度效应的具体公式在理论指南，不在本页展开。
- 近壁处理选型见 [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]；入口其它必填湍流量与 RSM 指定方式见 [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]。
- RSM 子模型分类见 [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]；DES 底层与默认常数见 [[FluentDES底层RANS模型与默认Cdes常数速查]]。
- 转捩模型整体适用限制（粗糙壁面仅推荐 Transition SST，而非 k-kl-ω 或 Transition k-kl-ω）见 [[Fluent转捩模型选型-四种预测模型的适用与限制]]；两者不矛盾：指南推荐 rough walls 用 Transition SST，而本页禁用清单针对 Transition k-kl-ω 与 LES。

## 相关

- [[Ansys Fluent User's Guide]]：§15.17.1 原文。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：EWT/壁面函数的选择。
- [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]：同节 §15.17 其余边界条件。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：各模型可用选项。
- [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]：哪些 RSM 属于 Stress-Omega/Stress-BSL。
