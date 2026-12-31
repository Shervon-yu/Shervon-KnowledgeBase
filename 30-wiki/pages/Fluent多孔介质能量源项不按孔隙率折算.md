---
type: concept
title: Fluent多孔介质能量源项不按孔隙率折算
question: 在多孔介质中给 1 m³ 含 60% 固体的区域设 100 W/m³ 能量源项，Fluent 实际加入多少功率，是否会按孔隙率折算？
description: 多孔介质能量源项按输入原值应用，不因孔隙率折算
aliases: [多孔能量源项, porous energy source no porosity adjustment, Fluent多孔热源]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.18
    lines: "#L42903-#L42905"
related: ["[[Fluent多孔介质用户输入设置流程]]", "[[Fluent多孔介质能量方程与有效导热系数]]", "[[Fluent单元区源项类型与单位速查]]", "[[Ansys Fluent User's Guide]]", "[[Fluent多孔介质后处理变量与口径速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质能量源项不按孔隙率折算

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.18（#L42903-#L42905）。页型：P-01 单点断言页。

## 单点断言

多孔介质的 solid 侧与 gas 侧能量源项都按输入值原样施加，**不针对孔隙率折算**：在体积 $1.0\ \mathrm{m^3}$ 的固体区设 $100\ \mathrm{W/m^3}$，即使固体仅占该体积 60%，实际仍施加 100 W（《Ansys Fluent User's Guide》#L42905）。

## 依据

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dot{Q}=q_{E}\,V$ | （原文未编号） |
| **文字式** | $\text{热功率}_{\text{【W】}}=\text{体积能量源项}_{\text{【W/m³】}}\times\text{区域体积}_{\text{【m³】}}$ |  |

原文 Important 句：For porous media, energy source terms on the solid and gas sides are applied exactly as entered with no adjustment for porosity；并以 $100\ \mathrm{W/m^3}$ 固体体积 $1.0\ \mathrm{m^3}$、固体占 60% 时仍送 100 W 为例（#L42905）。要含多孔介质生热对能量方程的影响，须启 Source Terms 选项并设非零 Energy source（#L42905）。

## 适用范围与边界

- 本条只针对能量源项；质量、动量、湍流、组分或其他标量源项也按 Defining Mass, Momentum, Energy, and Other Sources（p.1382）定义（#L42905）；源项单位按单位体积见 [[Fluent单元区源项类型与单位速查]]。
- 孔隙率 $\gamma$ 会影响介质传热预测、瞬态标量输运方程时间导数项、反应源项与体积力（这些源项∝介质内流体体积）（§7.2.3.8.13 #L42452），但**不会**把能量源项按孔隙率缩放。
- 非平衡热模型中重叠固体区的导热报告按 $(1-\gamma)k_s$（§7.2.3.8.14.2 #L42510），与源项口径不同。

## 相关

- [[Fluent多孔介质用户输入设置流程]]
- [[Fluent多孔介质能量方程与有效导热系数]]
- [[Fluent单元区源项类型与单位速查]]
- [[Ansys Fluent User's Guide]]
