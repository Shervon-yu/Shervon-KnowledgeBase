---
type: concept
title: FluentTransition-k-kl-omega模型设置选项速查
question: Fluent 的 Transition k-kl-omega 转捩模型在 Viscous Model 对话框中有哪些设置项，壁面粗糙度是否可用？
description: 用户指南 §15.7：选择 Transition k-kl-ω 模型后可用选项为 near wall treatment（y+-insensitive）与 viscous heating（密度基求解器始终启用）；§15.17.1 明确该模型不可与壁面粗糙度组合使用。
aliases: [Transition k-kl-omega setup, k-kl-omega options, transition model options, k-kl-omega near wall treatment]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.7
    lines: "#L62285-#L62298"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent转捩模型选型-四种预测模型的适用与限制]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentTransition-k-kl-omega模型设置选项速查

> 覆盖：《Ansys Fluent User's Guide》§15.7（#L62285-#L62298）

## 定义

Transition k-kl-ω 是基于层流动能 k_l 的转捩模型；其 Viscous Model 对话框选项很少，见 §15.7（`#L62287`–`#L62291`）。

## P-04 选项速查

| 选项 / 键 | 取值 / 默认 | 说明 | 出处 |
|:---|:---|:---|:---|
| Near Wall Treatment | 使用 ω 基模型的 **y⁺-insensitive** 壁面处理 | 该模型不使用壁面函数式选项 | `#L62289` |
| Viscous Heating | 复选框；**密度基求解器始终启用** | 粘性加热效应 | `#L62291` |

## 适用范围与边界

- 后处理变量含层流动能、总脉动能等专属量，见 [[Fluent湍流后处理-模型专属变量速查]]。
- **壁面粗糙度不可用于 Transition k-kl-ω**（§15.17.1，见 [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]）。
- 四种转捩预测模型的选择判据见 [[Fluent转捩模型选型-四种预测模型的适用与限制]]；本页只是该模型的设置项速查，不替代选型依据。
- 图中对话框外观为 UI 截图，不引用。

## 相关

- [[Ansys Fluent User's Guide]]：§15.7 原文。
- [[Fluent转捩模型选型-四种预测模型的适用与限制]]：何时选 Transition k-kl-ω。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：y⁺-insensitive 的含义。
- [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]：不可与粗糙度共用。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：粘性加热等一般选项。
