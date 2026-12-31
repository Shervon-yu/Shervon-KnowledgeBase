---
type: concept
title: FluentTransitionSST模型设置与转捩关联UDF钩子速查
question: Fluent 的 Transition SST（gamma-Re_theta）模型在 Viscous Model 对话框中可设置哪些选项，可挂接哪三类转捩关联 UDF？
description: §15.8：Transition SST 选项有 roughness correlation、y+-insensitive 近壁处理、viscous heating、curvature correction、production limiters 及 SAS/DES/SBES/SDES；可挂接 F_length、Re_thetac、Re_thetat 三类 UDF（DEFINE_TRANS）。
aliases: [Transition SST setup, gamma-Re-theta options, transition correlation UDF, F_length, Re_thetac, Re_thetat, DEFINE_TRANS]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.8
    lines: "#L62299-#L62332"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent转捩模型选型-四种预测模型的适用与限制]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[FluentTransition-k-kl-omega模型设置选项速查]]", "[[Fluent代数与间歇转捩模型启用选项速查]]", "[[FluentSDES与SBES启用条件与Update-Interval限制]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentTransitionSST模型设置与转捩关联UDF钩子速查

> 覆盖：《Ansys Fluent User's Guide》§15.8（#L62299-#L62332）

## 定义

Transition SST 模型（又称 γ-Re_θ 模型）在 Viscous Model 对话框中的选项与可定制 UDF 钩子见 §15.8（`#L62301`–`#L62331`）。本页为键值速查；转捩模型选型见 [[Fluent转捩模型选型-四种预测模型的适用与限制]]。

## P-04 选项与 UDF 钩子速查

| 类别 | 键 / 名称 | 取值或作用 | 出处 |
|:---|:---|:---|:---|
| 选项 | Roughness Correlation | 复选框；启用粗糙壁面转捩关联 | `#L62303` |
| 选项 | Near Wall Treatment | 使用底层 ω 基模型的 **y⁺-insensitive** 壁面处理 | `#L62305` |
| 选项 | Viscous Heating | 复选框；密度基求解器始终启用 | `#L62307` |
| 选项 | Curvature Correction | 复选框；含 fr 曲率修正 | `#L62309` |
| 选项 | Production Limiters | 复选框；控制生产项/驻点生成 | `#L62311` |
| SRS 选项 | Scale-Adaptive Simulation (SAS)、Detached Eddy Simulation (DES)、Stress-Blended Eddy Simulation (SBES)、Shielded Detached Eddy Simulation (SDES) | 任选其一作为尺度解析组合；对应设置页见相关链接 | `#L62313` |
| UDF 钩子 | `F_length` | transition length function（转捩长度函数） | `#L62323` |
| UDF 钩子 | `Re_thetac` | critical momentum thickness Reynolds number（临界动量厚度雷诺数） | `#L62327` |
| UDF 钩子 | `Re_thetat` | transition onset momentum thickness Reynolds number（转捩起始动量厚度雷诺数） | `#L62329` |
| UDF 宏族 | DEFINE_TRANS | 转捩关联 UDF 均属 DEFINE_TRANS 系列，详见 Fluent Customization Manual | `#L62331` |

## 边界与注意

- 转捩关联定制只适用于 Transition SST 模型；其他转捩模型不提供这些钩子（`#L62321`–`#L62331`）。
- 壁面粗糙度在 §15.17.1 的禁用清单中**不包含** Transition SST（豁免于不可用组合，且 §15.2 推荐粗糙壁面采用 Transition SST）；可启用 Roughness Correlation（`#L62303`、`#L63255`）。
- 与 DES/SDES/SBES 组合时的 Cdes、Update Interval 等见 [[FluentDES底层RANS模型与默认Cdes常数速查]]、[[FluentSDES与SBES启用条件与Update-Interval限制]]。
- UI 对话框图（图15.16）不引用。

## 相关

- [[Ansys Fluent User's Guide]]：§15.8 原文。
- [[Fluent转捩模型选型-四种预测模型的适用与限制]]：Transition SST 的适用场景。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：y⁺-insensitive。
- [[FluentTransition-k-kl-omega模型设置选项速查]]：另一转捩模型的设置。
- [[Fluent代数与间歇转捩模型启用选项速查]]：代数/间歇转捩组合选项。
- [[FluentSDES与SBES启用条件与Update-Interval限制]]：尺度解析组合之一。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：公共选项默认。
