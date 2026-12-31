---
type: concept
title: Fluent转捩模型选型-四种预测模型的适用与限制
question: Fluent 的四种层流-湍流转捩预测模型各自多解几个方程、能和哪些 SRS 组合，何时应优先选哪一种？
description: 用户指南 §15.2.1.6：Transition SST、Intermittency、Alg 三种模型在多数算例结果相近且推荐优先于 Transition k-kl-ω；Transition SST 不满足伽利略不变性、不适合充分发展管流，仅 Intermittency 能考虑横流不稳定性，前三者可组合 SAS/DES/SBES/SDES。
aliases: [Transition SST, gamma-Re-theta, Intermittency Transition, Algebraic Intermittency, Transition k-kl-omega, 转捩模型, 层流湍流转捩]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.2.1.6
    lines: "#L61609-#L61665"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]", "[[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]", "[[Fluent湍流建模-RANS与SRS的定义对比]]", "[[Fluent湍流模型选择要点]]", "[[FluentTransition-k-kl-omega模型设置选项速查]]", "[[FluentTransitionSST模型设置与转捩关联UDF钩子速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent转捩模型选型-四种预测模型的适用与限制

> 覆盖：《Ansys Fluent User's Guide》§15.2.1.6（#L61609-#L61665）

## 定义与推荐

Fluent 提供四种层流—湍流转捩预测模型：Transition SST（γ–Re_θ）、Intermittency Transition、Algebraic Intermittency Transition（Alg-γ）与 Transition k-kl-ω（`#L61611`、`#L61613`、`#L61617`、`#L61621`、`#L61625`）。前三种属于基于局部关联式的转捩模型（LCTM），通过转捩关联式模化转捩过程；多数校核算例中四者结果相近，但由于前三种与 SST 组合，指南明确**推荐前三者优先于 Transition k-kl-ω**（`#L61627`、`#L61631`）。

## 判据 / 候选取舍

| 候选模型 | 额外输运方程 | 可用底层模型 / SRS 组合 | 关键限制与适用 |
|:---|:---|:---|:---|
| Transition SST（γ–Re_θ） | 2 个（底层湍流模型之外） | 可组合 SAS、DES、SBES、SDES | 航空航天最常用、近十年标准 RANS 转捩模型；**不满足伽利略不变性**，不适用于相对计算坐标系运动的表面，也不适合无自由流的充分发展管/槽道流；若需考虑粗糙壁面推荐用它 |
| Intermittency Transition | 1 个 | BSL、SST、GEKO，以及与之组合的 SAS、DES、SBES、SDES | 伽利略不变、公式更简单；**四种中唯一能考虑横流不稳定性**；用于管/槽道流时可能需调整底层关联式 |
| Algebraic Intermittency（Alg-γ） | 0 个（代数式，无量纲输运方程） | 与 Intermittency 相同的 BSL/SST/GEKO 及其 SAS、DES、SBES、SDES 组合 | 最新、相对不成熟；对由几何特征或层流分离泡主导的工业转捩有优势，伽利略不变、可用于任意坐标系 |
| Transition k-kl-ω | 未在本段给出 | 该段可用组合表述受 PDF 符号抽取影响，仅能确认其名称为 k-kl-ω | 未被积极开发；指南称其只与 standard k-model 组合（原文符号缺失），因此**不作默认推荐** |

方程数与组合、伽利略不变性见 `#L61615`、`#L61619`、`#L61623`、`#L61627`、`#L61631`、`#L61633`、`#L61635`、`#L61637`。

## 适用范围与边界

- **仅适用于壁面约束流动**：不能用于自由剪切流中的转捩，所有这类工程转捩模型都会把自由剪切流预测为完全湍流（`#L61641`）。
- 未与浮力、多相湍流等其他影响源项效应的物理模型联合标定（`#L61643`–`#L61647`）；前三种模型与 SRS 组合也无专门标定（`#L61649`）。
- 混合 RANS–LES 中自由流里 LES 项的激活会影响来流湍流衰减，进而影响转捩位置（`#L61651`）。
- 粗糙壁面推荐 Transition SST（`#L61653`）；网格细化与入口湍流水平对转捩预测至关重要（`#L61655`）；**不推荐使用四面体/棱柱网格**（`#L61657`）。
- 需要低 Re 网格与足够的流向分辨率；壁面法向膨胀比应小于 1.15，层流分离区还需额外加密（`#L61659`–`#L61663`）；转捩位置对自由流湍流强度非常敏感（`#L61665`）。
- 不同模型对复杂算例可能给出不同结果，指南建议对三个主流模型都试算并比较“成本—精度”（`#L61635`）。

## 相关

- [[Ansys Fluent User's Guide]]：§15.2.1.6 原文。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：转捩模型与底层近壁处理的关系。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：可组合的 SAS/DES/SBES/SDES。
- [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]：RSM 底层模型对照。
- [[Fluent湍流建模-RANS与SRS的定义对比]]：RANS/SRS 方法论。
- [[Fluent湍流模型选择要点]]：常规 RANS 模型速览。
