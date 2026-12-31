---
type: concept
title: Fluent湍流模型启用流程-模型选择-边界条件与初始化
question: 在 Fluent 中启用一个湍流模型并从选型走到可计算状态，需要按什么顺序完成哪些设置？
description: 用户指南 §15.3：Fluent 默认 SST 模型；流程为打开 Viscous Model 选模型与子模型及近壁处理、启用公共湍流选项，再在 Boundary Conditions 指定湍流边界条件，最后在 Solution→Initialization 给初始猜测；验收看模型/近壁选项已选、边界值已填、初始化已完成。
aliases: [turbulence model setup, Viscous Model dialog, 湍流模型设置步骤, 近壁处理选择, 边界条件, 初始化]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.3
    lines: "#L61871-#L61944"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流建模-RANS与SRS的定义对比]]", "[[Fluent转捩模型选型-四种预测模型的适用与限制]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]", "[[Fluent湍流初始化-k与epsilon或omega的估算公式]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流模型启用流程-模型选择-边界条件与初始化

> 覆盖：《Ansys Fluent User's Guide》§15.3（#L61871-#L61944）

## 目标与完成判据

Fluent 模型**默认已启用 SST k-ω 湍流模型**（`#L61873`）。一个湍流模型从选型到可计算，应完成：

1. Viscous Model 对话框中模型、子模型及近壁选项已选定；
2. 相应边界上的湍流边界条件已填写；
3. 求解初始化中已给出湍流变量的初始猜测（`#L61877`–`#L61943`）。

本流程只包含湍流模型自身所需步骤，其他物理模型与边界条件仍按常规设置（`#L61875`）。

## 操作流程

| 步骤 | 操作 | 关键判据 / 分支 | 出处 |
|:---|:---|:---|:---|
| 1a | 打开 Viscous Model 对话框：`Setup → Models → Viscous`，右击 `Viscous` 选 `Edit...` | 对话框正常打开并显示当前模型（默认 SST） | `#L61873`、`#L61879`–`#L61881` |
| 1b | 在 Model 列表选择：Spalart-Allmaras、k-epsilon、k-omega、Transition k-kl-omega、Transition SST、Reynolds Stress、SAS、DES 或 LES | 选 k-epsilon 时再选 Standard/RNG/Realizable；选 k-omega 时再选 Standard/GEKO/BSL/SST；**LES 仅 3D 可用** | `#L61889`–`#L61897` |
| 1c | 若为壁面流动且使用 ε 基模型或 ε 基 RSM，在 Near-Wall Treatment 选择：Standard、Scalable、Non-Equilibrium Wall Functions、Enhanced Wall Treatment、Menter-Lechner（仅 ε 基模型）或 User-Defined Wall Functions | 默认是 Standard Wall Function；SA 与 ω 基模型由 Fluent 自动采用各自的近壁处理；LES 另有 Kader（当前默认）、Harmonic based on r+（推荐）、Werner-Wengle | `#L61899`–`#L61927` |
| 1d | 在 Viscous Model 中按需启用其他湍流建模选项（如 viscous heating、buoyancy、生产限制器等） | 选项应与物理问题及所选模型兼容，见公共选项页 | `#L61929` |
| 2 | 指定湍流变量的边界条件：`Setup → Boundary Conditions`，在相应边界对话框填写 | 所用模型要求的入口/壁面湍流变量必须已填且合理 | `#L61931`–`#L61937` |
| 3 | 指定初始猜测：`Solution → Initialization` | 湍流变量的初值已给；RSM 的雷诺应力由 Fluent 自动初始化，无需手工逐项指定 | `#L61939`–`#L61943` |

## 适用范围与边界

- 默认值只说明“当前模型为 SST、ε 基近壁默认标准壁面函数”，不代表所有模型都适用；选型依据见 [[Fluent转捩模型选型-四种预测模型的适用与限制]]、[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]、[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]。
- 第 1d 步涉及的公共选项可用性与默认值见 [[Fluent湍流公共选项-默认值与可用模型速查]]；RSM 子模型见 [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]；SDES/SBES 见 [[FluentSDES与SBES启用条件与Update-Interval限制]]；ELES 见 [[FluentELES启用流程-从底层模型到RANS-LES接口]]。
- 第 2 步各模型入口必填变量与 RSM 两种指定方式见 [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]。
- 第 3 步估算公式见 [[Fluent湍流初始化-k与epsilon或omega的估算公式]]；LES 的初始化与统计采样见 [[FluentLES统计稳态模拟流程-初始化到统计采样]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.3 原文。
- [[Fluent湍流建模-RANS与SRS的定义对比]]：先判断 RANS/SRS 路线。
- [[Fluent转捩模型选型-四种预测模型的适用与限制]]：转捩模型分支。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：第 1d 步选项。
- [[Fluent湍流入口边界条件-必填变量与RSM指定方法速查]]：第 2 步输入。
- [[Fluent湍流初始化-k与epsilon或omega的估算公式]]：第 3 步初值估算。
