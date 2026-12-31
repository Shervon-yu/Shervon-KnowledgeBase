---
type: concept
title: FluentDPM-非稳态DPM统计量-逐相事件时间平均定义
question: Fluent 非稳态 DPM 时间统计量按什么口径平均、何时采样，为什么其加权取决于驻留时间，为何不同于瞬时单元平均值？
description: 依据 Fluent 2024 R2 用户指南 §24.9.9，非稳态 DPM 的均值与 RMS 按离散相逐相基于域内包裹做事件时间平均，仅当包裹经过单元时采样；包裹一步内可穿多单元故按停留时间加权，结果是所有过经包裹的平均而非瞬时单元平均。
aliases: [event-based time averaging, per-phase unsteady DPM statistics, parcel residence time weighting]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.9
    lines: "#L83694-#L83694"
  - book: Ansys Fluent User's Guide
    section: §24.9.9
    lines: "#L83708-#L83708"
  - book: Ansys Fluent User's Guide
    section: §24.9.9
    lines: "#L83716-#L83716"
related: ["[[FluentDPM-非稳态DPM统计量-启用步骤]]", "[[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]", "[[FluentDPM-非稳态DPM统计量-可输出变量清单]]", "[[FluentDPM-单元平均与RMS公式-事件时间加权]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-非稳态DPM统计量-逐相事件时间平均定义

> 覆盖：《Ansys Fluent User's Guide》§24.9.9（`#L83694`、`#L83708`、`#L83716`）

## 核心定义

在瞬态模拟中，可计算离散相的**非稳态时间统计量（均值与 RMS）**。它们按**相**分别计算：对域内离散相包裹做**基于事件的时间平均（event-based time averaging）**（`#L83694`）。

- **采样事件**：只有在包裹经过某单元时，才采样该单元内离散相颗粒量的值（`#L83694`）。
- **覆盖范围**：统计量是对所有曾经过该单元的包裹做平均，因此不同于瞬时单元平均量（`#L83716`）。

## 驻留时间为何进入权重

一个包裹在一个计算时间步内可能穿过多个单元，所以它对单元平均量的贡献取决于它在该单元内停留时间占该时间步的比例（`#L83708`）。时间平均 DPM 体积分数由包裹中颗粒数、单颗粒体积以及颗粒在该单元内的驻留时间相对于单独时间步的关系计算（`#L83710`）。

原文因此将权重定义为包裹颗粒数与包裹在单元内驻留时间的乘积，并据此计算均值与 RMS，见 [[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]（`#L83706-#L83714`）。

## 与稳态/瞬时量的区别

| 对比对象 | 平均方式 | 出处 |
|:--|:--|:--|
| 非稳态 DPM 时间统计 | 对经过单元的历史包裹按事件时间加权平均 | `#L83694`、`#L83716` |
| 瞬时单元平均 DPM 变量 | 瞬时单元平均值 | `#L83716` |
| 稳态/瞬态耦合后处理的两套统计 | 非稳态时间统计与稳态/单元平均的事件时间平均是不同类别，后者见 [[FluentDPM-单元平均与RMS公式-事件时间加权]] | `#L83692`、`#L83766-#L83768` |

## 相关

- [[FluentDPM-非稳态DPM统计量-启用步骤]]：如何开启 DPM Variables 采样。
- [[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]：式 24.25–24.27。
- [[FluentDPM-非稳态DPM统计量-可输出变量清单]]：可输出的均值、累积与 RMS 变量。
- [[FluentDPM-单元平均与RMS公式-事件时间加权]]：另一套离散相场变量统计定义。
