---
type: concept
title: Fluent雷诺应力模型子模型选型-epsilon基与omega基
question: Fluent 的雷诺应力模型（RSM）中，线性/二次压力应变 ε 基子模型与 Stress-Omega、Stress-BSL 两类 ω 基子模型在近壁处理、壁面反射项和可用选项上有何区别？
description: 用户指南 §15.10：ε 基 RSM 分线性与二次压力应变，线性支持壁面反射项与 EWT、二次不支持 EWT；ω 基 Stress-Omega/Stress-BSL 使用 y+ 不敏感处理并推荐低 Re 网格，可选低 Re/剪切流修正（Stress-Omega）或 GEKO（Stress-BSL），两者支持 SAS；ε 基 RSM 不与欧拉多相流兼容。
aliases: [Reynolds Stress Model, RSM, linear pressure-strain, quadratic pressure-strain, Stress-Omega, Stress-BSL, 雷诺应力模型, 压力应变]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.10
    lines: "#L62373-#L62450"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentGEKO模型-系数调优顺序与分工]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[FluentDES底层RANS模型与默认Cdes常数速查]]", "[[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]", "[[Fluent转捩模型选型-四种预测模型的适用与限制]]", "[[Fluent模型常量-压力应变常数符号对照]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent雷诺应力模型子模型选型-epsilon基与omega基

> 覆盖：《Ansys Fluent User's Guide》§15.10（#L62373-#L62450）

## 定义

Fluent 的雷诺应力模型（RSM）直接求解雷诺应力输运方程，按底层耗散方程分为两大类、共四个子模型（§15.10 `#L62373`–`#L62450`）：

- **ε 基 RSM**：线性压力应变（linear pressure-strain）或二次压力应变（quadratic pressure-strain）模型；
- **ω 基 RSM**：Stress-Omega 或 Stress-BSL 模型（`#L62375`–`#L62380`）。

## 判据 / 候选取舍

| 候选子模型 | 近壁处理 | 壁面反射项 | 可选修正 / 组合 | 关键限制 |
|:---|:---|:---|:---|:---|
| **线性压力应变 RSM（ε 基）** | ε 基支持 Standard/Scalable/Non-Equilibrium 壁面函数及 **Enhanced Wall Treatment** | 支持并可默认包含 | EWT 下可选压力梯度效应、热效应；壁面反射项可关闭 | 详见公共选项页；ε 基 RSM 与壁面函数/EWT 的默认行为见 §15.16 |
| **二次压力应变 RSM（ε 基）** | 与线性同为 ε 基近壁体系，但启用二次压力应变后 **不可用 EWT**（且不可用 Wall Reflection Effects） | 不包含、不可用 | 二次项用于改善压力应变张量表达能力 | 不能同时选 EWT 与壁面反射项（§15.16.18） |
| **Stress-Omega（ω 基）** | 使用 **y+ 不敏感壁面处理**；推荐低 Re 网格 | 不包含、不可用 | 可选 Low-Re Corrections、Shear Flow Corrections；支持 SAS | 不提供壁面函数与 EWT（§15.16.19） |
| **Stress-BSL（ω 基）** | 使用 **y+ 不敏感壁面处理**；推荐低 Re 网格 | 不包含、不可用 | 可与 **GEKO** 结合；支持 SAS；提供 Stress-BSL 相关选项 | 不提供 Low-Re Corrections/Shear Flow Corrections（仅 Stress-Omega 有），也不提供壁面函数/EWT |

上表的近壁/壁面反射/Wall Reflection 可用性见 `#L62387`–`#L62445` 及 §15.16.16–§15.16.19；ω 基推荐低 Re 网格见 `#L62407`–`#L62413`。具体选项行号见 [[Fluent湍流公共选项-默认值与可用模型速查]]。

## 推荐与禁止

- **需要 EWT 或壁面函数**：只能选 ε 基 RSM，且若启用二次压力应变则失去 EWT 与壁面反射项；此时优先线性压力应变以保留完整近壁能力（`#L62387`–`#L62401`、`#L62429`）。
- **希望统一使用 y+ 不敏感壁面处理且愿用低 Re 网格**：选 Stress-Omega 或 Stress-BSL（`#L62407`–`#L62413`）。需要低 Re 修正/剪切流修正选 Stress-Omega；需要与 GEKO 结合选 Stress-BSL（`#L62415`–`#L62445`）。
- **需要与 SAS 组合**：Stress-Omega 与 Stress-BSL 均可（`#L62443`–`#L62445`）。
- **欧拉多相流**：ε 基 RSM **不兼容**欧拉多相流模型（`#L62449`）。

## 适用范围与边界

- 所有 RSM 子模型共享的选项：粘性加热、可压缩效应、浮力对 k 的影响（`#L62441` 前后）；可压缩/浮力开关可用性见 [[Fluent湍流公共选项-默认值与可用模型速查]]。
- 线性压力应变 RSM 的壁面反射项是默认包含的，二次压力应变、Stress-Omega、Stress-BSL 不包含；多壁面/强曲率流动壁面反射项未必提高精度，可关闭（§15.16.16）。
- RSM 的入口湍流边界条件默认与 k-ε 相同的 K/Turbulent Intensity 各向同性假设，也可直接输入雷诺应力分量，见 [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]。
- RSM 收敛策略（先用标准 k-ε 再切换 RSM、默认欠松弛 0.5 等）属于 §15.19 内容，本页不展开。

## 相关

- [[Ansys Fluent User's Guide]]：§15.10 原文。
- [[FluentGEKO模型-系数调优顺序与分工]]：Stress-BSL 可与 GEKO 结合。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：各子模型专属选项与默认值。
- [[FluentDES底层RANS模型与默认Cdes常数速查]]：RSM 作为 DES 底层模型可用性（DES 底层用 SST/BSL 而非 RSM）。
- [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]：整体设置步骤。
- [[Fluent转捩模型选型-四种预测模型的适用与限制]]：转捩模型不直接用于 RSM。
