---
type: concept
title: Fluent燃料电池电解模型-孔隙堵塞对传递电流的修正
question: Fluent 的 Fuel Cell and Electrolysis 模型中 Pore Blockage for Transfer Current 如何修正阳极与阴极的传递电流源项，公式中的指数与液相饱和度分别表示什么？
description: 依据 §32.2.6.2：对多相 PEMFC，液相堵塞反应表面时用 Pore Blockage for Transfer Current 指数 r 和液相饱和度 s 修正 R_an 与 R_cat，R_new=(1−s)^r R；该指数与 Eq.20.87 的 Pore Blockage for Gas Diffusion（r_s）是不同参数；原文该段符号说明 OCR 缺字。
aliases: [Pore Blockage for Transfer Current, Fluent孔隙堵塞传递电流, 燃料电池液相堵塞修正]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.2
    lines: "#L100103-#L100992"
  - book: Ansys Fluent User's Guide
    section: §32.2.6.2
    lines: "#L100389-#L100393"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent燃料电池电解模型-模型选项与默认状态速查]]", "[[Fluent多相流模型设置流程与体积分数格式]]", "[[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent燃料电池电解模型-孔隙堵塞对传递电流的修正

> 覆盖：《Ansys Fluent User's Guide》§32.2.6.2（#L100389-#L100393）

## 符号式与文字式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $R_{an}^{new}=(1-s)^{r}R_{an}$ | （32.2-1） |
| **文字式** | $\text{阳极传递电流体积源项}_{\text{【A/m³】}}^{\text{修正后}}=\left(1-\text{液相饱和度}\right)^{\text{孔隙堵塞指数}}\times\text{阳极传递电流体积源项}_{\text{【A/m³】}}$ |  |

**符号说明**：$R_{an}$ 为阳极传递电流体积源项（单位 A/m³，对应 Eq. 20.66 中的反应速率项）；$R_{an}^{new}$ 为液相堵塞修正后的源项；$s$ 为液相饱和度；$r$ 为界面中指定的 **Pore Blockage for Transfer Current** 指数。原文同一句给出 $R_{cat}^{new}=(1-s)^r R_{cat}$，阴极仅把下标 an 换成 cat（`#L100389-#L100393`）。

## 依据与适用规则

- 该参数位于 §32.2.6.2 Parameters 选项卡，用于考虑**液相堵塞反应表面**对传递电流的影响，从而修正 Eq. 20.66–20.69 中的 $R_{an}$ 与 $R_{cat}$（`#L100389`）。
- 公式两行原式为 $R_{an}^{new}=(1-s)^r R_{an}$ 与 $R_{cat}^{new}=(1-s)^r R_{cat}$；随后原文写 “where is the pore blockage for transfer current”（`#L100389-#L100393`）。
- 原文在紧邻的上一参数 **Pore Blockage for Gas Diffusion** 中把它对应到 Eq. 20.87 的 $r_s$，用于多相 PEMFC 计算（`#L100387`）。该 $r_s$ 与本节传递电流修正里的指数 $r$ 是两个不同参数，不能互换。

## 未定项与边界

- **OCR 缺口**：原文在公式后的符号说明为 “where is the pore blockage for transfer current”，缺少变量名；本页依据公式中的指数位置把该参数记为 $r$，把液相饱和度记为 $s$（与同章多相液相饱和度记法一致），这是排印还原，不是原文新增假设。
- 原文此处未给出 $r$ 的默认值与取值范围，不杜撰。
- 本条是 §32.2 Fuel Cell and Electrolysis 模型的参数公式；§32.1 PEMFC 附加模块没有同名参数，不应移植。

## 相关

- [[Fluent燃料电池电解模型-模型选项与默认状态速查]]：Multiphase 与低温 PEMFC 限制。
- [[Fluent多相流模型设置流程与体积分数格式]]：液相饱和度与多相设置背景。
- [[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]：水饱和度 UDS-2 等对应字段。
- [[Ansys Fluent User's Guide]]：原书 §32.2.6.2。
