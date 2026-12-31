---
type: concept
title: FluentDPM-SCR尿素沉积风险-结晶风险公式
question: Fluent 的 SCR 结晶风险如何由液膜尿素质量分数与随膜温变化的极限质量分数定义，式 24.29 如何表示超过极限值的时间占比？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15，结晶风险 r_cryst 是观测时段内液膜尿素质量分数 y_film,urea 超过极限质量分数 y_limit(T_film) 的时间分数；y_limit 是膜温的函数，公式为式 24.29。页面注明原文 OCR 下积分记号按指示函数等价表述。
aliases: [r_cryst, crystallization risk, Equation 24.29, limiting urea mass fraction, y_limit]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84066-#L84072"
related: ["[[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]", "[[FluentDPM-SCR尿素沉积风险-副反应风险公式]]", "[[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-SCR尿素沉积风险-结晶风险公式

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（`#L84066-#L84072`）

## 结论

化学风险因子之一为**结晶风险** $r_{\mathrm{cryst}}$。开始结晶的极限尿素质量分数 $y_{\mathrm{limit}}$ 是膜温 $T_{\mathrm{film}}$ 的函数；因此 $t_0$ 到 $t_1$ 期间的风险，是液膜中尿素质量分数 $y_{\mathrm{film,urea}}$ 超过 $y_{\mathrm{limit}}$ 的**时间分数**（`#L84070`，式 24.29 `#L84072`）。

## 公式（式 24.29）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $r_{\mathrm{cryst}}=\dfrac{1}{t_1-t_0}\displaystyle\int_{t_0}^{t_1}\mathbf{1}\!\left[y_{\mathrm{film,urea}}>y_{\mathrm{limit}}(T_{\mathrm{film}})\right]\,dt$ | （24.29） |
| **文字式** | $\text{结晶风险}=\dfrac{1}{\text{终止时刻}-\text{起始时刻}}\displaystyle\int_{\text{起始时刻}}^{\text{终止时刻}}\text{指示}\!\left[\text{液膜尿素质量分数}>\text{极限尿素质量分数（膜温）}\right]\,dt$ |  |

说明：原文 md 中式 24.29 的积分上下限与条件排布有 OCR 失真；本页按紧邻正文“超过极限值的时间分数”用指示函数 $\mathbf{1}[\cdot]$ 等价表述（条件成立取 1、否则取 0）（`#L84070-#L84072`）。

## 变量含义

| 符号 | 含义 | 出处 |
|:--|:--|:--|
| $r_{\mathrm{cryst}}$ | 结晶风险；无量纲风险变量，范围 0–1 | `#L84064`、`#L84072` |
| $t_0,\,t_1$ | 统计时间段的起始与终止时刻 | `#L84070` |
| $y_{\mathrm{film,urea}}$ | 液膜中的尿素质量分数 | `#L84070` |
| $T_{\mathrm{film}}$ | 液膜温度 | `#L84070` |
| $y_{\mathrm{limit}}(T_{\mathrm{film}})$ | 开始结晶的极限尿素质量分数，随膜温变化 | `#L84070` |

## 相关

- [[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]：启用窗口与无量纲 0–1 口径。
- [[FluentDPM-SCR尿素沉积风险-副反应风险公式]]：另一项化学风险因子。
- [[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]：结晶风险如何按权重合成化学风险与总风险。
