---
type: concept
title: Fluent湍流建模-RANS与SRS的定义对比
question: Fluent 中湍流建模的两大分支 RANS 与 SRS 分别如何处理湍流结构，计算代价差多少？
description: 用户指南 §15.1：RANS 对湍流做时间平均并用模型封闭雷诺应力，是工业 CFD 最常用方法；SRS 解析一部分湍流结构、其余仍模化，计算量比 RANS 至少高一个数量级，只在 RANS 不足或需解析非定常结构时使用。
aliases: [RANS, SRS, Reynolds-Averaged Navier-Stokes, Scale-Resolving Simulation, 雷诺平均, 尺度解析模拟, 湍流建模]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.1
    lines: "#L61383-#L61492"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent转捩模型选型-四种预测模型的适用与限制]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]", "[[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[Fluent湍流模型选择要点]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流建模-RANS与SRS的定义对比

> 覆盖：《Ansys Fluent User's Guide》§15.1（#L61383-#L61492）

## 定义

湍流之所以必须建模，是因为直接数值模拟（DNS）要解析全部时空尺度，绝大多数工程问题算不起；Fluent 因此提供 RANS 与 SRS 两大类方法（《Ansys Fluent User's Guide》§15.1 `#L61397`）。

- **RANS（Reynolds-Averaged Navier–Stokes）**：对湍流做时间平均，所有湍流结构被平均掉，未封闭的雷诺应力由湍流模型给出。它在合理计算量下能给出许多工程问题的足够精度，是目前工业 CFD 最广泛使用的方法（`#L61397`）。
- **SRS（Scale-Resolving Simulation，尺度解析模拟）**：只解析一部分湍流结构（通常是大尺度、非定常结构），其余小尺度仍由模型模化；代价是计算量比 RANS 大得多，至少高一个数量级（`#L61397`）。

## 判据 / 计算

| 维度 | RANS | SRS |
|:---|:---|:---|
| 湍流结构处理 | 全部时间平均，雷诺应力由模型封闭 | 解析一部分结构，其余仍模化 |
| 相对计算代价 | 基准（低） | 至少比 RANS 高一个数量级 |
| 适用定位 | 工业 CFD 主流，稳态/时均工程量 | RANS 精度不足、或需要非定常/大尺度结构时 |

表中“全部时间平均/解析一部分结构/至少高一个数量级”均出自 §15.1（`#L61397`）。

## 适用范围与边界

- 本页只界定 RANS 与 SRS 的方法论差异；具体选哪一种 RANS 模型见 [[Fluent湍流模型选择要点]]，转捩选型见 [[Fluent转捩模型选型-四种预测模型的适用与限制]]，大涡/混合类模型选型见 [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]。
- SRS 并非“更准的默认项”：用户指南明确其计算代价显著高于 RANS（`#L61397`）。
- 具体启用路径见 [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]；近壁处理选择见 [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.1 原文出处。
- [[Fluent转捩模型选型-四种预测模型的适用与限制]]：层流—湍流转捩模型的选择。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：SRS 分支的具体模型比较。
- [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]：从选型到设置的顺序。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：RANS 近壁策略。
- [[Fluent湍流模型选择要点]]：RANS 基础模型速览（既有页）。
