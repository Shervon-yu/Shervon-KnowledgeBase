---
type: concept
title: Fluent模型常量-压力应变常数符号对照
question: Fluent 的 Model Constants 是否需要修改，C1-PS、C2-PS、C1'-PS、C2'-PS 以及 C1-SSG-PS 等 SSG 常量分别对应理论指南中的哪些压力应变常数？
description: 用户指南 §15.14：多数应用无需修改 Model Constants；C1-PS、C2-PS 对应线性压力应变式(4.231)/(4.232)的 C1、C2；C1'-PS、C2'-PS 对应式(4.233)；C1-SSG-PS 至 C5-SSG-PS 对应二次压力应变式(4.242)的 SSG 常数。
aliases: [Model Constants, C1-PS, C2-PS, C1'-PS, C2'-PS, SSG pressure strain constants, 压力应变常数, 模型常量符号]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.14
    lines: "#L62701-#L62704"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]", "[[FluentGEKO模型-系数调优顺序与分工]]", "[[FluentSpalartAllmaras模型设置选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent模型常量-压力应变常数符号对照

> 覆盖：《Ansys Fluent User's Guide》§15.14（#L62701-#L62704）

## 定义

Fluent 允许在 Viscous Model 的 Model Constants 中修改模型常量，但指南指出**多数应用并不需要修改**；常量物理含义见理论指南 §4.1–§4.6（§15.14 `#L62701`–`#L62703`）。本页只解决压力应变常量的**界面键名 ↔ 理论公式符号**对照。

## P-04 符号对照表

| Model Constants 键名 | 理论指南符号 | 出现于 | 出处 |
|:---|:---|:---|:---|
| C1-PS | C1 | 雷诺应力线性压力应变近似，理论式 (4.231) | `#L62703` |
| C2-PS | C2 | 同上，理论式 (4.232) | `#L62703` |
| C1'-PS | C1' | 线性压力应变近似的另一修正项，理论式 (4.233) | `#L62703` |
| C2'-PS | C2' | 同上，理论式 (4.233) | `#L62703` |
| C1-SSG-PS | C1 | 二次压力应变近似（SSG），理论式 (4.242) | `#L62703` |
| C1'-SSG-PS | C1* | 二次压力应变近似 SSG，理论式 (4.242) | `#L62703` |
| C2-SSG-PS | C2 | 二次压力应变近似 SSG，理论式 (4.242) | `#L62703` |
| C3-SSG-PS | C3 | 二次压力应变近似 SSG，理论式 (4.242) | `#L62703` |
| C3'-SSG-PS | C3* | 二次压力应变近似 SSG，理论式 (4.242) | `#L62703` |
| C4-SSG-PS | C4 | 二次压力应变近似 SSG，理论式 (4.242) | `#L62703` |
| C5-SSG-PS | C5 | 二次压力应变近似 SSG，理论式 (4.242) | `#L62703` |

## 适用范围与边界

- 本页仅列出 §15.14 明示的 **压力应变常量**别名；其他模型常量（如 SA 的 C_b1、C_b2、C_w1 等，k-ε 的 C_μ、C_1ε、C_2ε 等，DES 的 C_des，GEKO 的 C_SEP、C_NW 等）的默认值或调优规则不在 §15.14 文本内，应查相应设置小节与理论指南，本页不编造其数值。
- 线性/二次压力应变属于 ε 基 RSM 选项，见 [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]；何时需要改常量可参 [[FluentGEKO模型-系数调优顺序与分工]]（GEKO 系数）与公共选项页。
- 开启 Model Constants 修改不会改变常量符号归属；`C1-PS` 与 `C1-SSG-PS` 同表不同字母 C1 因模型不同而异，应按所用压力应变近似选对组。

## 相关

- [[Ansys Fluent User's Guide]]：§15.14 原文。
- [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]：线性/二次压力应变 RSM。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：公共选项与默认。
- [[FluentGEKO模型-系数调优顺序与分工]]：GEKO 系数调优。
- [[FluentSpalartAllmaras模型设置选项速查]]：SA 选项。
