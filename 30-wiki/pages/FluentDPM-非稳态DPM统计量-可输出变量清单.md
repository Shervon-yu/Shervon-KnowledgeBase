---
type: concept
title: FluentDPM-非稳态DPM统计量-可输出变量清单
question: 在 Sampling Options 启用 DPM Variables 后，Unsteady DPM Statistics... 类别中可输出哪些均值类、累积类与 RMS 类变量，可用性受什么限制？
description: 依据 Fluent 2024 R2 用户指南 §24.9.9，查表列出 Unsteady DPM Statistics... 类别下均值类（体积分数、XYZ 速度、直径、密度、温度、颗粒温度、数密度、D20/D30/D32/D43）、2 个累积量及 RMS 类变量，部分取决于物理模型。
aliases: [Unsteady DPM Statistics, Mean DPM Volume Fraction, Accum DPM Particles in Cell, RMS DPM Diameter, unsteady DPM output list]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.9
    lines: "#L83718-#L83766"
related: ["[[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]", "[[FluentDPM-非稳态DPM统计量-启用步骤]]", "[[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]", "[[FluentDPM-颗粒平均直径定义与常用Djk查表]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-非稳态DPM统计量-可输出变量清单

> 覆盖：《Ansys Fluent User's Guide》§24.9.9（`#L83718-#L83766`）

## 查询对象与口径

在 **Sampling Options** 对话框启用 **DPM Variables** 后，下列非稳态统计量可用；在后处理或报告对话框中选择 **Unsteady DPM Statistics...** 类别访问。某些量的可用性取决于所用物理模型（`#L83718`）。各量的定义可参照相应瞬时量的定义；`Accum` 类变量解释见 Alphabetical Listing of Field Variables and Their Definitions（`#L83718`、`#L83766`）。

## 一、均值类（Mean DPM）

| 变量（原文名） | 出处 |
|:--|:--|
| Mean DPM Volume Fraction | `#L83722` |
| Mean DPM X, Y, Z Velocity | `#L83726` |
| Mean DPM Diameter | `#L83728` |
| Mean DPM Density | `#L83730` |
| Mean DPM Temperature | `#L83732` |
| Mean DPM Granular Temperature | `#L83738` |
| Mean DPM Number Density | `#L83740` |
| Mean DPM D20 | `#L83744` |
| Mean DPM D30 | `#L83746` |
| Mean DPM D32 | `#L83748` |
| Mean DPM D43 | `#L83750` |

## 二、累积类（Accum）

| 变量（原文名） | 出处 |
|:--|:--|
| Accum DPM Particles in Cell | `#L83724` |
| Accum DPM Parcels in Cell | `#L83742` |

## 三、RMS 类（RMS DPM）

| 变量（原文名） | 出处 |
|:--|:--|
| RMS DPM Volume Fraction | `#L83752` |
| RMS DPM X, Y, Z Velocity | `#L83754` |
| RMS DPM Diameter | `#L83756` |
| RMS DPM Density | `#L83758` |
| RMS DPM Temperature | `#L83760` |
| RMS DPM Granular Temperature | `#L83762` |
| RMS DPM Number Density | `#L83764` |

## 使用边界

- 可用性依赖物理模型；并非每个算例都会出现全部变量（`#L83718`）。
- 均值与 RMS 是经过单元的历史包裹的事件时间加权统计，不是瞬时单元平均值；公式见 [[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]（`#L83694`、`#L83716`）。
- Mean DPM D20/D30/D32/D43 与瞬时颗粒平均直径的定义联系见 [[FluentDPM-颗粒平均直径定义与常用Djk查表]]（`#L84016-#L84020`）。

## 相关

- [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]：采样事件与驻留时间含义。
- [[FluentDPM-非稳态DPM统计量-启用步骤]]：如何开启 DPM Variables 并进入该类别。
- [[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]：式 24.25–24.27。
- [[FluentDPM-颗粒平均直径定义与常用Djk查表]]：D20/D30/D32/D43 的瞬时定义。
