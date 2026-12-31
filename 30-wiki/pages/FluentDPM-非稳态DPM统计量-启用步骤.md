---
type: concept
title: FluentDPM-非稳态DPM统计量-启用步骤
question: Fluent 中要在瞬态模拟获得 DPM 时间统计均值/RMS，应在 Run Calculation 与 Sampling Options 中分别启用什么，计算后到哪个类别查看？
description: 依据 Fluent 2024 R2 用户指南 §24.9.9，按顺序说明在 Run Calculation 页启用 Data Sampling for Time Statistics、在 Sampling Options 对话框启用 DPM Variables；计算后从后处理/报告对话框的 Unsteady DPM Statistics... 类别查看，可用性取决于物理模型。
aliases: [Data Sampling for Time Statistics, DPM Variables, Unsteady DPM Statistics, enable unsteady DPM statistics]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.9
    lines: "#L83696-#L83696"
  - book: Ansys Fluent User's Guide
    section: §24.9.9
    lines: "#L83718-#L83718"
related: ["[[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]", "[[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]", "[[FluentDPM-非稳态DPM统计量-可输出变量清单]]", "[[FluentDPM-离散相后处理功能总览]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-非稳态DPM统计量-启用步骤

> 覆盖：《Ansys Fluent User's Guide》§24.9.9（`#L83696`、`#L83718`）

## 目标与完成判据

目标是在**瞬态模拟**中获得离散相的时间统计量（均值与 RMS）。**完成判据**：① Run Calculation 页已启用 Data Sampling for Time Statistics；② Sampling Options 对话框已启用 DPM Variables；③ 瞬态计算完成后，可在后处理或报告对话框选择 `Unsteady DPM Statistics...` 类别读取变量（`#L83694`、`#L83696`、`#L83718`）。

## 操作步骤

1. **确认计算为瞬态**：非稳态 DPM 时间统计只针对瞬态流动的离散相（`#L83694`）。
2. **Run Calculation 任务页**：启用 **Data Sampling for Time Statistics**（为时间统计做数据采样）（`#L83696`）。
3. **打开 Sampling Options 对话框**：启用 **DPM Variables**（DPM 变量采样）（`#L83696`）。
4. **运行瞬态计算**，让颗粒包裹经过目标单元并累积时间统计样本（`#L83694`、`#L83718`）。
5. **查看结果**：在后处理或报告对话框选择 **Unsteady DPM Statistics...** 类别；可输出变量见 [[FluentDPM-非稳态DPM统计量-可输出变量清单]]（`#L83718`）。

## 注意

- 某些时间统计量是否可用取决于所使用的物理模型（`#L83718`）。
- 这里启用的 DPM Variables 是时间统计采样选项；计算出的均值/RMS 定义见 [[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]（`#L83696`、`#L83702-#L83714`）。

## 相关

- [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]：采样事件与驻留时间加权。
- [[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]：式 24.25–24.27。
- [[FluentDPM-非稳态DPM统计量-可输出变量清单]]：均值、累积与 RMS 变量。
- [[FluentDPM-离散相后处理功能总览]]：§24.9 后处理总入口。
