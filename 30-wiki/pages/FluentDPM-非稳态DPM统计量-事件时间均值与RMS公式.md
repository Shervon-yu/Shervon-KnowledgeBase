---
type: concept
title: FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式
question: Fluent 非稳态 DPM 统计量的事件时间平均式 24.25、权重式 24.26 与 RMS 式 24.27 如何写，N、n_p,i、t_i 各是什么，为什么权重含驻留时间？
description: 依据 Fluent 2024 R2 用户指南 §24.9.9，列出事件时间平均式 24.25、包裹权重式 24.26 与 RMS 式 24.27；N 为单元内包裹数，n_p,i 为第 i 个包裹的颗粒数，t_i 为其在单元内驻留时间。
aliases: [Equation 24.25, Equation 24.26, Equation 24.27, unsteady DPM mean RMS, parcel weight n_p,i t_i]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.9
    lines: "#L83700-#L83714"
related: ["[[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]", "[[FluentDPM-非稳态DPM统计量-启用步骤]]", "[[FluentDPM-非稳态DPM统计量-可输出变量清单]]", "[[FluentDPM-单元平均与RMS公式-事件时间加权]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式

> 覆盖：《Ansys Fluent User's Guide》§24.9.9（`#L83700-#L83714`）

## 一、事件时间平均（式 24.25）

对离散相变量 $\phi$，单元内基于事件的时间平均（均值）由式 24.25 计算（`#L83700-#L83702`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\langle\overline{\phi}\rangle=\dfrac{\displaystyle\sum_{i=1}^{N}\phi_i\,w_i}{\displaystyle\sum_{i=1}^{N}w_i}$ | （24.25） |
| **文字式** | $\text{变量的事件时间平均}=\dfrac{\displaystyle\sum_{i=1}^{N}\text{第 }i\text{ 个包裹的变量值}\times\text{权重}_i}{\displaystyle\sum_{i=1}^{N}\text{权重}_i}$ |  |

## 二、包裹权重（式 24.26）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $w_i=n_{p,i}\,t_i$ | （24.26） |
| **文字式** | $\text{权重}_i=\text{第 }i\text{ 个包裹的颗粒数}\times\text{第 }i\text{ 个包裹在单元内的驻留时间}$ |  |

符号：$N$ 为单元内包裹数；$n_{p,i}$ 为第 $i$ 个包裹中的颗粒数；$t_i$ 为第 $i$ 个包裹在该单元内的驻留时间（`#L83704-#L83708`）。

## 三、RMS（式 24.27）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\phi_{\mathrm{rms}}=\sqrt{\dfrac{\displaystyle\sum_{i=1}^{N}\left(\phi_i-\langle\overline{\phi}\rangle\right)^2w_i}{\displaystyle\sum_{i=1}^{N}w_i}}$ | （24.27） |
| **文字式** | $\text{变量均方根}=\sqrt{\dfrac{\displaystyle\sum_{i=1}^{N}\left(\text{第 }i\text{ 个包裹的变量值}-\text{变量的事件时间平均}\right)^2\times\text{权重}_i}{\displaystyle\sum_{i=1}^{N}\text{权重}_i}}$ |  |

出处：`#L83712-#L83714`。

## 为什么驻留时间进入权重

一个包裹在一个计算时间步内可能穿过多个单元，因此它对单元平均量的贡献取决于它在所考察单元内度过的时间步比例（`#L83708`）。时间平均 DPM 体积分数按包裹内颗粒数、单颗粒体积以及颗粒在单元内驻留时间与单个时间步长的关系计算（`#L83710`）。

这些统计量是对**所有经过该单元的包裹**做平均，所以不同于瞬时单元平均量（`#L83716`），详见 [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]。

## 相关

- [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]：逐相、事件时间平均、驻留时间加权的概念。
- [[FluentDPM-非稳态DPM统计量-启用步骤]]：开启 Data Sampling 与 DPM Variables。
- [[FluentDPM-非稳态DPM统计量-可输出变量清单]]：可输出均值/RMS/累积变量。
- [[FluentDPM-单元平均与RMS公式-事件时间加权]]：另一套耦合后处理统计公式，勿与本页混用。
