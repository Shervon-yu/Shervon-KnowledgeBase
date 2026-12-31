---
type: howto
title: Fluent传热后处理-热平衡与平均换热系数报告
question: 如何用 Flux Reports 检查热平衡，用 Surface Integrals 报告焓的质量流率与面积平均换热系数？
description: 依据 §16.2.3，Flux Reports 可算各边界热流量并求和检查热平衡（仅边界、非内部/用户面）；Surface Integrals 选 Flow Rate + Enthalpy 报告 Q=∫Hρv·dA，选 Area-Weighted Average + Surface Heat Transfer Coef. 报告 (1/A)∫h dA；
aliases: [热平衡检查, Flux Reports 传热, Surface Integrals 焓, 面积加权平均换热系数, total heat transfer rate]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.3 Postprocessing Heat Transfer Quantities
    lines: "#L64389-#L64447"
related:
  - "[[Fluent自定义热流导出-字段与HTC口径]]"
  - "[[Fluent壁面热流-零热流绝热与正热流进入域约定]]"
  - "[[Fluent导热与对流传热求解设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent传热后处理-热平衡与平均换热系数报告

## 前提与可报告的变量

- 涉及传热的模拟可绘制或报告 `Temperature...` 或 `Wall Fluxes...` 类别下的变量（§16.2.3.1，`#L64405-#L64407`）。
- 报告的焓值在压力基与密度基求解器之间、不同工质（可压缩、不可压、理想气体等）下可能不同；定义以 Theory Guide 能量方程一节为准（§16.2.3.2，`#L64409-#L64411`）。

## 步骤 A：边界热流量与热平衡（Flux Reports）

1. 打开 `Results → Reports → Fluxes Edit...`（`#L64415-#L64417`）。
2. 计算每个边界的传热量，或对所有边界求和得到**热平衡**；建议用热平衡校核确认解真正收敛（`#L64415-#L64419`）。

边界：

- Fluxes **只能在边界上**计算，不能用于内部面或平面、点、等值面等用户自定义面（`#L64427`）。
- **Composition PDF Transport** 模型下，Flux Reports 的 Total Heat Transfer Rate 与 Total Sensible Heat Transfer Rate 只针对**拉格朗日相**解；因离散相模型的特性，这并不总能保证整体质量守恒。要检查**基于连续相计算**的热流平衡，应改用 Surface Integrals 建立 `Flow Rate of Enthalpy`（Temperature 类别）报告（`#L64421-#L64423`）。

## 步骤 B：穿过任意面的焓流率（Surface Integrals）

1. 打开 `Results → Reports → Surface Integrals Edit...`（`#L64431-#L64433`）。
2. Report Type 选 `Flow Rate`，Field Variable 选 Temperature 类别下的 `Enthalpy`，选择积分表面，即得焓的质量流率（§16.2.3.4，`#L64435-#L64439`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $Q=\displaystyle\int H\rho\,\vec{v}\cdot d\vec{A}$ | （16-2） |
| **文字式** | $\text{焓质量流率}=\displaystyle\int \text{焓}\times\text{密度}\times\text{速度矢量}\cdot d\text{面积矢量}$ |  |

符号与单位口径：$H$ 为比焓，$\rho$ 为密度，$\vec{v}$ 为速度矢量，$d\vec{A}$ 为有向面积微元；原文式 (16.2) 直接给出，未在 UG 正文展开单位，按 SI 时 $Q$ 为瓦特（W）。

## 步骤 C：面积平均换热系数

- 在 `Surface Integrals` 对话框，Report Type 选 `Area-Weighted Average`，Field Variable 选 Wall Fluxes 类别下的 `Surface Heat Transfer Coef.`，选择表面；对应定义（§16.2.3.5，`#L64441-#L64447`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\bar{h}=\dfrac{1}{A}\displaystyle\int h\,dA$ | （16-3） |
| **文字式** | $\text{面积平均换热系数}=\dfrac{1}{\text{面积}}\displaystyle\int \text{局部换热系数}\,d\text{面积}$ |  |

- $h$ 为局部表面换热系数、$A$ 为所选表面面积；该式即 UG 原文给出的 $(1/A)\int h\,dA$ 口径。

## 相关

- [[Fluent自定义热流导出-字段与HTC口径]]
- [[Fluent壁面热流-零热流绝热与正热流进入域约定]]
- [[Fluent导热与对流传热求解设置流程]]
