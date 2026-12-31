---
type: concept
title: Fluent电解与H2泵-Resolved与Unresolved膜电极层方法
question: Fluent 电解与 H2 泵模型的 Resolved 与 Unresolved 0D 膜电极层方法在电解质页与催化层输入上有什么不同？
description: Resolved 方法要求选电解质 zone、固体材料、孔隙率与绝对渗透率；Unresolved 0D 方法改选 Anode/Cathode Electrolyte 的 wall/wall-shadow 对，并填 Membrane Thickness 与 Membrane Electrical Conductivity。
aliases: [Resolved MEA, Unresolved 0D MEA, Electrolyte tab, Membrane Thickness, Membrane Electrical Conductivity, Species Permeation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.3
    lines: "#L95461-#L95538"
related: ["[[Fluent电解与H2泵-启用与分区设置流程]]", "[[Fluent电解与H2泵-Model页选项与设定方式速查]]", "[[Fluent电解与H2泵-Parameters页电化学参数速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电解与H2泵-Resolved与Unresolved膜电极层方法

> 覆盖：§30.3.3.4 Specifying Electrolyte/Membrane Properties（Electrolyte Tab）及其两子节（#L95461-#L95538）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.11%20The%20Electrolyte%20Tab%20of%20the%20Potential·Electrochemistry.jpg)
图30.11：Electrolyte 页的 Resolved 方法界面，包含电解质 zone 选择、固体材料、孔隙率与绝对渗透率等。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.12%20The%20Species%20Permeation%20Dialog%20Box.jpg)
图30.12：Species Permeation 对话框，用于定义各渗透组分的 Permeation Rate 与 Activation Energy。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.13%20The%20Electrolyte%20Tab%20of%20the%20Potential·Electrochemistry.jpg)
图30.13：Electrolyte 页的 Unresolved 0D 方法界面，改为选择 Anode/Cathode Electrolyte 壁面对并输入膜厚与膜电导率。

## 两种方法对照

| 项目 | Resolved MEA Layer Method | Unresolved 0D MEA Layer Method | 出处 |
|:---|:---|:---|:---:|
| 电解质区 | 选 Zone(s)、Solid Material | 在 Anode Electrolyte 与 Cathode Electrolyte 列表选 wall/wall-shadow 对，求解器据此加电化学源项 | #L95469-#L95474、#L95513-#L95518 |
| 输运/几何参数 | Porosity、Absolute Permeability（与多孔区相同） | MEA Parameters 组：Membrane Thickness（式18.27，源文措辞）与 Membrane Electrical Conductivity（式18.27） | #L95469-#L95518 |
| Species/Water Permeation | 可勾选并 Edit... | 可勾选并 Edit... | #L95469-#L95538 |
| Permeation 设置 | Number of Permeation Species、逐 Species 的 Permeation Rate（式18.24）与 Activation Energy（式18.24） | 同左 | #L95475-#L95513 |
| 催化层输入 | Resolved：在 Anode/Cathode 的 Catalyst Layer 填 ζ_an/ζ_cat 等比表面积 | Unresolved：填 Surface Volume Ratio（ξ，式18.28/18.29）、Layer Thickness、Catalyst Electrical Conductivity | #L95427-#L95460、#L95469-#L95518、#L95539 |

## 边界

- Unresolved 法仅在 Model 页选择 Unresolved 0D 时可用；它通过壁面对与膜参数替代解析出的电解质区 #L95513-#L95518。
- Resolved 法的电解质属性与膜水合/电导率可用 UDF（DEFINE_PROPERTY）扩展，见 Model 页 Water Content 说明 #L95200-#L95204。
- 膜水合仅影响 Resolved 方法 #L95200-#L95204。

## 相关

- [[Fluent电解与H2泵-启用与分区设置流程]]
- [[Fluent电解与H2泵-Model页选项与设定方式速查]]
- [[Fluent电解与H2泵-Parameters页电化学参数速查]]
