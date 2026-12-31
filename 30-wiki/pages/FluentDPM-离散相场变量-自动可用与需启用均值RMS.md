---
type: concept
title: FluentDPM-离散相场变量-自动可用与需启用均值RMS
question: Fluent 后处理 Discrete Phase Variables 类别中哪些 DPM 变量自动可用，哪些必须先在 DPM 对话框启用 Mean Values 或 RMS Values，启用均值后有哪些变量、对内存与已有结果有何影响？
description: 依据 Fluent 2024 R2 用户指南 §24.9.8（P-04 查表页）：侵蚀率（各模型）、积聚率、辐射吸收/发射/散射、DPM 浓度、壁面力与法向压力、组分浓度、碰撞率及旋转变量自动可用；
aliases: [Discrete Phase Variables, Mean Values, RMS Values, DPM Volume Fraction, DPM Erosion Rate, DPM D32, Node Based Averaging]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83562-#L83690"
related: ["[[FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径]]", "[[FluentDPM-单元平均与RMS公式-事件时间加权]]", "[[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]", "[[FluentDPM-非稳态DPM统计量-启用步骤]]", "[[FluentDPM-非稳态DPM统计量-可输出变量清单]]", "[[FluentDPM-节点基平均-核函数与默认项]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-离散相场变量-自动可用与需启用均值RMS

> 覆盖：《Ansys Fluent User's Guide》§24.9.8（#L83562-#L83690）。页型：P-04 查表页。

## 类别与启用开关

Fluent 报告的离散相颗粒/包裹量（侵蚀/积聚率、辐射量，以及可选的单元平均粒径、速度、温度等）位于后处理对话框变量下拉列表的 **Discrete Phase Variables...** 类别（`#L83564`）。部分量随模型自动可用；单元平均量须先在 **Discrete Phase Model 对话框**的 **Contour Plots for DPM Variables** 下启用 **Mean Values**；RMS 量还须启用 **RMS Values**（`#L83566`）。**注意**：启用 Mean Values 跟踪单元平均量会**增加内存需求**（`#L83570`）。

## 自动可用变量（`#L83574-#L83622`）

| 分组 | 变量 | 锚点 |
|:--|:--|:--|
| 侵蚀率 | DPM Erosion Rate (Generic / Finnie / McLaury / Oka / DNV / Wall Shear) | `#L83576-#L83586` |
| 积聚与辐射 | DPM Accretion Rate、DPM Absorption Coefficient、DPM Emission、DPM Scattering | `#L83588-#L83594` |
| 浓度与壁面力 | DPM Concentration、DPM Wall X/Y/Z Force、DPM Wall Normal Pressure | `#L83596-#L83604` |
| 组分与碰撞 | DPM (species) Concentration、DPM Collision Rate | `#L83608-#L83610` |
| 旋转（仅颗粒旋转模拟） | Angular X/Y/Z Velocity、Angular Velocity Magnitude、Angular Velocity（Particle Vector Style 对话框中） | `#L83612-#L83622` |

## 启用 Mean Values 后可用的单元平均变量（`#L83624-#L83656`）

DPM Volume Fraction；DPM Particles in Cell；DPM Parcels in Cell；DPM Number Density；DPM X, Y, Z Velocity；DPM Diameter；DPM Density；DPM Temperature；DPM Enthalpy；DPM Specific Heat；DPM D20；DPM D30；DPM D32；DPM D43；DPM Granular Temperature；DPM Conc. of (component)（`#L83626-#L83656`）。

## 再启用 RMS Values 后可用的 RMS 变量（`#L83672-#L83678`）

DPM RMS X, Y, Z Velocity；DPM RMS Temperature；DPM RMS Diameter（`#L83674-#L83678`）。均值与 RMS 的计算式见 [[FluentDPM-单元平均与RMS公式-事件时间加权]]（原文式 24.23、24.24 位于 `#L83658-#L83682`）。

## 更新与失效边界

- 这些变量只在**耦合计算**时更新与显示；显示与报告颗粒轨迹不会影响其值（`#L83686`）。
- 在 **DPM 对话框 Numerics 页** 选择 **Enable Node Based Averaging** 后，任何此前已计算的 DPM 变量都将失效，必须重新计算（`#L83690`）。
- 非稳态另有事件时间加权统计量，见 [[FluentDPM-非稳态DPM统计量-逐相事件时间平均定义]]；开启步骤见 [[FluentDPM-非稳态DPM统计量-启用步骤]]。

## 相关

- [[FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径]]：源项类变量。
- [[FluentDPM-单元平均与RMS公式-事件时间加权]]：式 24.23、24.24 与符号。
- [[FluentDPM-非稳态DPM统计量-启用步骤]]：瞬态 DPM 统计的启用步骤；变量清单见 [[FluentDPM-非稳态DPM统计量-可输出变量清单]]。
- [[FluentDPM-节点基平均-核函数与默认项]]：Node Based Averaging 的影响。
