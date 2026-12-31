---
type: concept
title: Fluent凝固热浮力与溶质浮力-启用流程与条件
question: 在 Fluent 凝固/熔化模拟中启用热浮力与溶质浮力需要满足什么前提，按什么顺序设置，溶质膨胀系数要指定给哪些组分？
description: 用户指南 §27.3（P-02 操作流程页）：热/溶质浮力选项仅在凝固与组分输运同时启用时可用；依次勾选 Include Thermal Buoyancy/Include Solutal Buoyancy、按浮力驱动流定义操作条件与物性、为除最后一个物种外的所有物种指定 Solutal Expansion Coefficient，默认参考质量分数为共晶质量分数。
aliases: [Include Thermal Buoyancy, Include Solutal Buoyancy, Solutal Expansion Coefficient, 热浮力, 溶质浮力]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §27.3
    lines: "#L93542-#L93569"
related:
  - "[[Fluent凝固熔化模型-设置流程与关键门槛]]"
  - "[[Fluent连续铸造-拉坯速度的三种建模策略选择]]"
  - "[[Fluent凝固熔化-后处理变量与可用条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent凝固热浮力与溶质浮力-启用流程与条件

> 覆盖：《Ansys Fluent User's Guide》§27.3（#L93542-#L93569）

## 定义

当存在热浮力与溶质浮力效应时，重力作用于随温度或组分浓度变化的密度会诱导域内流动。对多组分凝固问题，密度变化来自温度变化，也来自液固界面附近的组分浓度梯度；Fluent 用 thermal and solutal buoyancy 选项在凝固/熔化中模拟这种浮力驱动流（《Ansys Fluent User's Guide》§27.3，#L93544）。

## 启用流程

在 §27.1 凝固/熔化设置流程基础上，额外执行（#L93548）：

1. 在 Solidification and Melting 对话框启用 **Include Thermal Buoyancy** 与 **Include Solutal Buoyancy**（#L93550）。
2. 按浮力驱动流与自然对流的做法定义热浮力所需的操作条件与物性（#L93562）。
3. 模拟溶质浮力时，在 Create/Edit Materials 对话框中为混合物中**除最后一个物种之外的所有物种**指定 Solutal Expansion Coefficient（#L93564）。

## 适用条件与默认口径

| 项目 | 规则 | 出处 |
|---|---|---|
| Include Thermal Buoyancy / Include Solutal Buoyancy 可用前提 | 仅在“用组分输运模拟凝固（solidification is modeled with species transport）”时可用 | §27.3，#L93554 |
| 溶质膨胀系数指定对象 | 除混合物最后一个物种外的所有物种 | §27.3，#L93564 |
| 溶质浮力体积力的参考质量分数 | 默认使用溶质的共晶质量分数（eutectic mass fraction）作为参考物种质量分数；因此无需额外输入 | §27.3，#L93568 |
| 想改用非默认参考质量分数 | 原文称可经文本用户界面输入溶质质量分数，但具体 TUI 命令在源 md 中为空，本页无法照录 | §27.3，#L93568 |

## 适用范围与边界

- 热浮力与溶质浮力的开关依赖 Species Transport；未启用组分输运时这两项不可用（#L93554）。
- 浮力驱动流的操作条件/物性设置需按 Buoyancy-Driven Flows and Natural Convection 章节；本页只记录 §27.3 的额外步骤（#L93562）。
- 默认参考质量分数=共晶质量分数的口径只适用于“未另行指定参考质量分数”的默认情形；源 md 在 #L93568 后缺少 TUI 命令正文，本页不补造命令名。
- 连续铸造场景见 [[Fluent连续铸造-拉坯速度的三种建模策略选择]]；后处理变量见 [[Fluent凝固熔化-后处理变量与可用条件速查]]。

## 相关

- [[Fluent凝固熔化模型-设置流程与关键门槛]]：主设置流程与物种输运下的材料参数。
- [[Fluent连续铸造-拉坯速度的三种建模策略选择]]：连续铸造拉坯速度的三种方法。
- [[Fluent凝固熔化-后处理变量与可用条件速查]]：凝固后处理的温度与液相分率变量。
- [[Ansys Fluent User's Guide]]：出处原书。
