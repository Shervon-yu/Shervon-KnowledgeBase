---
type: concept
title: FluentDPM-单元平均与RMS公式-事件时间加权
question: Fluent DPM 的单元事件时间平均（式 24.23）与 RMS 值（式 24.24）分别如何计算，公式中 N、n_p,i、t_i 各是什么，哪些量有 RMS 版本？
description: 依据 Fluent 2024 R2 用户指南 §24.9.8（P-01 断言页）：式 24.23 单元内离散相变量 φ 的事件时间平均 φ̄=Σφ_i t_i n_p,i / Σ t_i n_p,i，N 为单元内包裹数、n_p,i 为第 i 个包裹的颗粒数、t_i 为包裹驻留时间；
aliases: [Equation 24.23, Equation 24.24, event-based time average, DPM RMS, 单元事件平均]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83658-#L83690"
related: ["[[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]", "[[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]", "[[FluentDPM-非稳态DPM统计量-启用步骤]]", "[[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]", "[[FluentDPM-非稳态DPM统计量-可输出变量清单]]", "[[FluentDPM-节点基平均-核函数与默认项]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-单元平均与RMS公式-事件时间加权

> 覆盖：《Ansys Fluent User's Guide》§24.9.8（#L83658-#L83690）。页型：P-01 断言页。

## 单点断言

Fluent 的单元平均离散相变量按**事件时间（驻留时间×包裹颗粒数）加权**平均（式 24.23），其 RMS 值用同一权重计算偏差的均方根（式 24.24）；RMS 仅提供速度、温度与直径（`#L83658-#L83682`）。

## 事件时间平均（式 24.23）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\overline{\phi}=\dfrac{\displaystyle\sum_{i=1}^{N}\phi_i\,t_i\,n_{p,i}}{\displaystyle\sum_{i=1}^{N}t_i\,n_{p,i}}$ | （24.23） |
| **文字式** | $\text{单元平均离散相变量}=\dfrac{\displaystyle\sum_{i=1}^{N}\text{第}\,i\,\text{包裹的变量值}\times\text{包裹驻留时间}_i\times\text{包裹颗粒数}_{p,i}}{\displaystyle\sum_{i=1}^{N}\text{包裹驻留时间}_i\times\text{包裹颗粒数}_{p,i}}$ |  |

符号（`#L83664-#L83670`）：$N$ = 单元内包裹数；$n_{p,i}$ = 第 $i$ 个包裹中的颗粒数；$t_i$ = 包裹的驻留时间；$\phi_i$ = 第 $i$ 个包裹携带的离散相变量值（原文该行 OCR 缺失，据式 24.23 明示的求和项与 `#L83658` 的“discrete phase variable φ”还原）。

**OCR 说明**：md 中式 24.23 的 LaTeX 把分母 `Σ t_i n_{p,i}` 重复印出；按式面结构（分子为加权和、分母为权重和）取单个分母，即上式（`#L83662`）。

## RMS 值（式 24.24）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\phi_{rms}=\sqrt{\dfrac{\displaystyle\sum_{i=1}^{N}\left(\phi_i-\overline{\phi}_i\right)^{2}t_i\,n_{p,i}}{\displaystyle\sum_{i=1}^{N}t_i\,n_{p,i}}}$ | （24.24） |
| **文字式** | $\text{变量均方根}=\sqrt{\dfrac{\displaystyle\sum_{i=1}^{N}\left(\text{第}\,i\,\text{包裹的变量值}-\text{该包裹的平均变量值}_i\right)^{2}\times\text{包裹驻留时间}_i\times\text{包裹颗粒数}_{p,i}}{\displaystyle\sum_{i=1}^{N}\text{包裹驻留时间}_i\times\text{包裹颗粒数}_{p,i}}}$ |  |

原文式 24.24 的符号为 $\phi_{rms}=\sqrt{\sum_{i=1}^{N}(\phi_i-\overline{\phi}_i)^2 t_i n_{p,i}/\sum_{i=1}^{N} t_i n_{p,i}}$（`#L83682`）；原文未单列 $\overline{\phi}_i$ 的文字定义，按字面照录。

## 判据与边界

- **RMS 可用变量**：仅在 Mean Values 与 RMS Values 同时启用时提供 DPM RMS X、Y、Z Velocity、DPM RMS Temperature、DPM RMS Diameter（`#L83672-#L83678`）；各变量定义见 Field Function Definitions（p.4201）（`#L83684`）。
- **更新条件**：这些变量只在**耦合计算**时更新与显示；报告/显示颗粒轨迹不会改变其值（`#L83686`）。
- **Node Based Averaging**：启用后此前已计算的 DPM 变量失效，需重算（`#L83690`）。
- 非稳态的 DPM 统计均值/RMS 使用另一套事件时间加权定义（式 24.25–24.27），见 [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]，式 24.25–24.27 见 [[FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式]]。

## 相关

- [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]：变量清单与开关。
- [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]：瞬态时间统计的定义与采样口径。
- [[FluentDPM-节点基平均-核函数与默认项]]：Node Based Averaging 的核函数与默认。
