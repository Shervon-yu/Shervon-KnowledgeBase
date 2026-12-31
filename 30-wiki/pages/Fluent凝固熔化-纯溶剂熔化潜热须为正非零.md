---
type: concept
title: Fluent凝固熔化-纯溶剂熔化潜热须为正非零
question: 在 Fluent 凝固/熔化模型中，为什么 Pure Solvent Melting Heat 必须设为正的非零值？
description: 用户指南 §27.1（P-01 单点断言，L93488）：要发生凝固，材料的 Pure Solvent Melting Heat 必须设为正的非零值；该物性在 Create/Edit Materials 对话框中与固相线、液相线温度一同定义，是启用凝固/熔化模型时的材料门槛。
aliases: [Pure Solvent Melting Heat, 纯溶剂熔化潜热, 凝固材料门槛, solidification prerequisite]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §27.1
    lines: "#L93438-#L93515"
related:
  - "[[Fluent凝固熔化模型-设置流程与关键门槛]]"
  - "[[Fluent糊状区参数-阻尼曲线与振荡风险]]"
  - "[[Fluent连续铸造-拉坯速度的三种建模策略选择]]"
  - "[[Fluent液相分率欠松弛-更新公式与降低时机]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent凝固熔化-纯溶剂熔化潜热须为正非零

> 覆盖：《Ansys Fluent User's Guide》§27.1（#L93438-#L93515）

## 定义

在 Fluent 凝固/熔化模型中，材料的 Pure Solvent Melting Heat（纯溶剂熔化潜热）是 Create/Edit Materials 对话框里与 Solidus Temperature、Liquidus Temperature 一同指定的材料物性（《Ansys Fluent User's Guide》§27.1，#L93476-#L93480）。**发生凝固要求 Pure Solvent Melting Heat 被设为正的非零值**（Important，#L93488）。

## 判据与依据

| 条件 | 结果 / 要求 | 出处 |
|---|---|---|
| Pure Solvent Melting Heat > 0 | 满足凝固发生的材料前提 | §27.1，#L93488 |
| Pure Solvent Melting Heat = 0 或负值 | 原文明确“For solidification to occur, Pure Solvent Melting Heat must be set to a positive non-zero value”，即不满足发生凝固的要求 | §27.1，#L93488 |

该物性也出现在多组分凝固材料设置中：定义混合物时需指定 Pure Solvent Melting Heat 与 Pure Solvent Melting Temperature（$T_{melt}$）（#L93498）。

## 适用范围与边界

- 本断言针对 Solidification/Melting 模型；材料对话框中的 Solidus Temperature、Liquidus Temperature 与 Pure Solvent Melting Heat 需一起正确给出（#L93476-#L93480）。
- 若启用组分输运，固/液相线温度可由 mixing-law 默认方法或 `DEFINE_PROPERTY` UDF 指定，但强烈建议两者使用同一方法（#L93490-#L93494）。
- 原文没有给出 Pure Solvent Melting Heat 的数值上下限或单位，本页不补造；只引用“正的非零值”这一门槛。
- 完整启用步骤见 [[Fluent凝固熔化模型-设置流程与关键门槛]]。

## 相关

- [[Fluent凝固熔化模型-设置流程与关键门槛]]：模型启用、材料物性与边界条件的完整步骤。
- [[Fluent糊状区参数-阻尼曲线与振荡风险]]：糊状区动量阻尼参数的影响。
- [[Fluent连续铸造-拉坯速度的三种建模策略选择]]：连续铸造场景下的速度处理。
- [[Fluent液相分率欠松弛-更新公式与降低时机]]：液相分率方程的收敛调节。
- [[Ansys Fluent User's Guide]]：出处原书。
