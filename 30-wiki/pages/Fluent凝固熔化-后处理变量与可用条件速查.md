---
type: concept
title: Fluent凝固熔化-后处理变量与可用条件速查
question: Fluent 凝固/熔化模拟可绘制或报告哪些 Solidification/Melting 变量，各变量在什么模型或选项启用时才可用？
description: 用户指南 §27.5（P-04 查表页）：Solidification/Melting 类别提供 Liquid Fraction、Contact Resistivity（全部凝固/熔化模拟可用）、Pull Velocity 各分量（启用/包含拉坯速度时可用）及 Liquidus/Solidus Temperature（多组分凝固/熔化时可用）；图 27.4 给出连续晶体生长的液相分率等值线示例。
aliases: [Solidification/Melting postprocessing, Liquid Fraction, Contact Resistivity, Pull Velocity, Liquidus Temperature, Solidus Temperature]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §27.5
    lines: "#L93588-#L93613"
related:
  - "[[Fluent凝固熔化模型-设置流程与关键门槛]]"
  - "[[Fluent连续铸造-拉坯速度的三种建模策略选择]]"
  - "[[Fluent凝固热浮力与溶质浮力-启用流程与条件]]"
  - "[[Fluent液相分率欠松弛-更新公式与降低时机]]"
  - "[[Fluent瞬态统计与通量报告口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent凝固熔化-后处理变量与可用条件速查

> 覆盖：《Ansys Fluent User's Guide》§27.5（#L93588-#L93613）

## 定义

对凝固/熔化计算，可在后处理对话框变量下拉列表的 **Solidification/Melting...** 类别中，根据同时启用的其他模型，对所列物理量绘制图形或生成数值报告（《Ansys Fluent User's Guide》§27.5，#L93590）。

## 变量与可用条件表

| 变量（原文名） | 含义 | 可用条件 | 出处 |
|---|---|---|---|
| Liquid Fraction | 液相分率 | 所有 Solidification/Melting 模拟 | §27.5，#L93592、#L93602 |
| Contact Resistivity | 接触热阻（接触电阻率） | 所有 Solidification/Melting 模拟 | §27.5，#L93594、#L93602 |
| Pull Velocity (X, Y, Z, Axial, Radial, and Swirl components) | 拉坯速度各分量 | 仅当模拟包含拉坯速度（由 Fluent 计算或用户指定） | §27.5，#L93596、#L93602 |
| Liquidus Temperature | 液相线温度 | 仅当 Species 模型设置为进行多组分凝固/熔化模拟 | §27.5，#L93598、#L93602 |
| Solidus Temperature | 固相线温度 | 仅当 Species 模型设置为进行多组分凝固/熔化模拟 | §27.5，#L93600、#L93602 |

字段函数完整列表与定义见原书 Field Function Definitions；图形显示与数值报告分别见 Displaying Graphics、Reporting Alphanumeric Data（#L93602）。

![Liquid Fraction Contours for Continuous Crystal Growth](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图27.4%20Liquid%20Fraction%20Contours%20for%20Continuous%20Crystal%20Growth.jpg)

图 27.4 给出连续晶体生长模拟的液相分率（Liquid Fraction）等值线填色图，是 Solidification/Melting 类别后处理变量的直接可视化示例（§27.5，#L93604、#L93608-#L93610）。

## 适用范围与边界

- Liquid Fraction 与 Contact Resistivity 对所有凝固/熔化模拟可用；Pull Velocity 分量要求包含拉坯速度；Liquidus/Solidus Temperature 要求已设置多组分 Species 模型（#L93602）。
- 变量位于 Solidification/Melting... 类别下，需与其他已启用模型对应的可用变量区分；原文未列出每个变量的单位和更多自定义字段（#L93590、#L93602）。
- 拉坯速度的三种来源与策略见 [[Fluent连续铸造-拉坯速度的三种建模策略选择]]；多组分材料物性见 [[Fluent凝固熔化模型-设置流程与关键门槛]]。

## 相关

- [[Fluent凝固熔化模型-设置流程与关键门槛]]：变量背后的模型与材料设置。
- [[Fluent连续铸造-拉坯速度的三种建模策略选择]]：Pull Velocity 的启用方式。
- [[Fluent凝固热浮力与溶质浮力-启用流程与条件]]：多组分凝固与浮力设置。
- [[Fluent液相分率欠松弛-更新公式与降低时机]]：液相分率更新式。
- [[Fluent瞬态统计与通量报告口径]]：通用后处理与通量报告口径。
- [[Ansys Fluent User's Guide]]：出处原书。
