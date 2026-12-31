---
type: concept
title: FluentDPM-SCR尿素沉积风险-副反应风险公式
question: Fluent 的 SCR 副反应风险 r_sec 如何定义，什么膜温区间和膜上气相 HNCO 条件会被计入，为什么原文将其表述为时间分数？
description: 依据 Fluent 2024 R2 用户指南 §24.9.15，缩二脲和/或三聚氰酸固体沉积在膜温 423–433 K 起始、523 K 减弱，且液膜上方气相须存在 HNCO；副反应风险 r_sec 是满足温度区间与 HNCO 非零条件的时间分数（式 24.30）。
aliases: [r_sec, secondary reactions risk, biuret, cyanuric acid, HNCO, Equation 24.30]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9.15
    lines: "#L84074-#L84078"
related: ["[[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]", "[[FluentDPM-SCR尿素沉积风险-结晶风险公式]]", "[[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-SCR尿素沉积风险-副反应风险公式

> 覆盖：《Ansys Fluent User's Guide》§24.9.15（`#L84074-#L84078`）

## 物理触发条件

原文引用文献指出：缩二脲（biuret）和/或三聚氰酸（cyanuric acid）类固体沉积约在 $T_{\mathrm{min}}=423\text{–}433\ \mathrm{K}$ 开始形成，并在 $T_{\mathrm{max}}=523\ \mathrm{K}$ 减弱；此外，还要求液膜上方的气相中存在 HNCO（`#L84076`）。

因此，$t_0$ 到 $t_1$ 期间**副反应风险** $r_{\mathrm{sec}}$ 等于：液膜暴露于非零 HNCO 浓度，并且膜温处于 $T_{\mathrm{min}}$ 与 $T_{\mathrm{max}}$ 之间的**时间分数**（`#L84076`，式 24.30 `#L84078`）。

## 公式（式 24.30）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $r_{\mathrm{sec}}=\dfrac{1}{t_1-t_0}\displaystyle\int_{t_0}^{t_1}\mathbf{1}\!\left[\left(T_{\mathrm{min}}<T_{\mathrm{film}}<T_{\mathrm{max}}\right)\land\left(\text{HNCO}_{\mathrm{gas}}>0\right)\right]\,dt$ | （24.30） |
| **文字式** | $\text{副反应风险}=\dfrac{1}{\text{终止时刻}-\text{起始时刻}}\displaystyle\int_{\text{起始时刻}}^{\text{终止时刻}}\text{指示}\!\left[\left(\text{膜温下限}<\text{液膜温度}<\text{膜温上限}\right)\land\left(\text{膜上气相 HNCO 质量分数}>0\right)\right]\,dt$ |  |

**OCR 说明**：原文 md 中式 24.30 的右侧条件被识别为 `T_min<T_film<T_max` 与 `y_cell,hreo > y_cell,limit`（部分符号失真）；紧邻正文明确条件为“气相存在 HNCO（非零浓度）且膜温在指定上下限之间”，故本页按正文用指示函数表示，并对式 24.30 的记号保持 medium 置信度（`#L84076-#L84078`）。

## 阈值与参数

| 符号 | 含义 | 出处 |
|:--|:--|:--|
| $T_{\mathrm{min}}$ | 副反应起始温度下限，原文给出约 423–433 K | `#L84076` |
| $T_{\mathrm{max}}$ | 温度上限，原文给出 523 K | `#L84076` |
| 气相 HNCO | 液膜上方气相 HNCO 浓度须非零（对应可调阈值 `seco-rx-min-hnco`） | `#L84076`、`#L84142` |
| $r_{\mathrm{sec}}$ | 副反应风险；无量纲风险变量，范围 0–1 | `#L84064`、`#L84078` |

## 相关

- [[FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径]]：启用时机与风险解释边界。
- [[FluentDPM-SCR尿素沉积风险-结晶风险公式]]：另一项化学风险因子。
- [[FluentDPM-SCR尿素沉积风险-总风险权重合成公式]]：副反应风险与结晶风险如何合成。
