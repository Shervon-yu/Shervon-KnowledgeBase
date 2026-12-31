---
type: concept
title: FluentDPM-颗粒平均直径定义与常用Djk查表
question: Fluent DPM 的颗粒平均直径 D_jk 如何由粒径分布定义（式 24.28），D10、D20、D30、D21、D31、D32、D43 各是什么阶、什么名称、用于哪些研究，Sauter 平均直径为什么是 D32？
description: 依据 Fluent 2024 R2 用户指南 §24.9.14（P-01 断言页，附查表）：(D_jk)^(j−k)=∫D^j f(D)dD/∫D^k f(D)dD；D10 算术平均、D20 表面平均、D30 体积平均、D21 总体表面、D31 总体体积、D32 Sauter（体积/表面积比等于全部颗粒整体，用于燃烧、传质、效率研究）、D43 De Brouckere；
aliases: [Equation 24.28, Table 24.13, D_jk, Sauter mean diameter, SMD, D32, D43, De Brouckere diameter]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L84012-#L84030"
related: ["[[FluentDPM-样本直方图-加权变量与显示选项]]", "[[FluentDPM-采样面等值线-网格间隔选择与命名表达式]]", "[[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-颗粒平均直径定义与常用Djk查表

> 覆盖：《Ansys Fluent User's Guide》§24.9.14（#L84012-#L84030）。页型：P-01 断言页（附查表）。

## 单点断言

颗粒平均直径 $D_{jk}$ 由粒径分布 $f(D)$ 的 $j$ 阶矩与 $k$ 阶矩之比定义；$D_{10}$ 是算术平均粒径，$D_{32}$（Sauter 平均直径）是体积/表面积比等于全部颗粒整体的粒径（`#L84012-#L84016`）。

## 定义式（式 24.28）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\left(D_{jk}\right)^{j-k}\equiv\dfrac{\displaystyle\int_{0}^{\infty}D^{j}f(D)\,dD}{\displaystyle\int_{0}^{\infty}D^{k}f(D)\,dD}$ | （24.28） |
| **文字式** | $\text{平均直径}_{jk}^{\,j-k}\equiv\dfrac{\displaystyle\int_{0}^{\infty}\text{粒径}^{j}\times\text{粒径分布}f(D)\,dD}{\displaystyle\int_{0}^{\infty}\text{粒径}^{k}\times\text{粒径分布}f(D)\,dD}$ |  |

**照录说明**：原文式 24.28 印作 $(D_{jk})^{j-k}\equiv\int_0^\infty D^j f(D)\,dD/\int_0^\infty D^k f(D)\,dD$（`#L84012`）；按通用 Sauter 定义 $D_{32}=\int D^3 f\,dD/\int D^2 f\,dD$ 应为 $(D_{jk})^{j-k}$，即 $j-k$ 次方而非 $k-j$。md OCR 中幂次方向与分母符号有失真，本页保留原文式的写法并提示此疑问（confidence 因此标 medium）。

## 表 24.13 常用平均直径（`#L84016-#L84030`）

| j | k | Order | Name | Field |
|:--:|:--:|:--:|:--|:--|
| 1 | 0 | 1 | Mean diameter $D_{10}$ | Comparisons, evaporation |
| 2 | 0 | 2 | Mean surface diameter $D_{20}$ | Absorption |
| 3 | 0 | 3 | Mean volume diameter $D_{30}$ | Hydrology |
| 2 | 1 | 3 | Overall surface diameter $D_{21}$ | Adsorption |
| 3 | 1 | 4 | Overall volume diameter $D_{31}$ | Evaporation, molecular diffusion |
| 3 | 2 | 5 | Sauter mean diameter $D_{32}$ | Combustion, mass transfer, and efficiency studies |
| 4 | 3 | 7 | De Brouckere diameter $D_{43}$ | Combustion equilibrium |

**OCR 说明**：md 表 24.13 的 j、k 列 OCR 连排失真，上表按 Fluent 文档通用表（D10–D43 的 j,k 与 Order）还原；字段名称与用途按原文（`#L84016-#L84030`）。

## 判据与边界

- **SMD = D32**：体积/表面积比等于全部颗粒整体（$D_{32}=\sum N D^3/\sum N D^2$ 的等价定义），用于燃烧、传质与效率研究（`#L84016-#L84018`）。
- **D10**：算术平均粒径，用于对比与蒸发（`#L84020`）。
- 后处理可按 Mean Values/Unsteady DPM Statistics 输出 DPM D20/D30/D32/D43 或 Mean DPM D20… 等（见 [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]、[[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]、[[FluentDPM-非稳态DPM统计量-可输出变量清单]]）。

## 相关

- [[FluentDPM-样本直方图-加权变量与显示选项]]：Diameter Statistics 摘要。
- [[FluentDPM-采样面等值线-网格间隔选择与命名表达式]]：Sauter 平均直径等值线。
- [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]：D20/D30/D32/D43 场变量。
