---
type: concept
title: Fluent电解与H2泵-Parameters页电化学参数速查
question: Fluent 电解与 H2 泵模型 Parameters 页的 J_ref、Ea、C_ref、浓度指数、传递系数、E0、熵、Open Voltage 与参考温压如何解读？
description: Parameters 页电化学组含 J_ref/Ea、C_ref、浓度依赖指数、阳极/阴极电荷传递系数、标准态可逆电势 E0、反应熵；C_ref 与浓度指数在 PEM/泵仅阳极、碱性电解仅阴极出现；全局参数含 Open Voltage、Standard Temperature、Standard Pressure。
aliases: [Electrolysis Parameters tab, J_ref, Ea, C_ref, Open Voltage, Standard Temperature Pressure, 电解参数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.3
    lines: "#L95246-#L95315"
related: ["[[Fluent电解与H2泵-启用与分区设置流程]]", "[[Fluent电解与H2泵-Model页选项与设定方式速查]]", "[[Fluent电解与H2泵-Resolved与Unresolved膜电极层方法]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电解与H2泵-Parameters页电化学参数速查

> 覆盖：§30.3.3.2 Specifying Model Parameters（Parameters Tab）（#L95246-#L95315）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.6%20The%20Potential·Electrochemistry%20Model%20Dialog%20Box%20·Param.jpg)
图30.6：Potential/Electrochemistry 对话框的 Parameters 页，左侧为电化学参数（阳极/阴极侧或全局），右侧为全局参考条件。

## 电极反应相关参数

| 字段 | 含义与对应式 | 出现条件 | 出处 |
|:---|:---|:---|:---:|
| J_ref | 参考交换电流密度 j_an^ref / j_cat^ref（式20.9/20.10） | 阳极/阴极侧 | #L95256-#L95262 |
| Ea | 渗透活化能（式20.9/20.10） | 阳极/阴极侧 | #L95256-#L95262 |
| C_ref | 参考浓度 [A]^ref / [C]^ref（式20.5/20.6），单位 1 kg-mol/m³ | PEM 电解与 H2 泵仅 anode 可用；碱性电解仅 cathode 可用 | #L95264-#L95270 |
| Con. Exponent | 浓度依赖指数 γ_an / γ_cat（式20.5/20.6） | 同 C_ref 的左右侧限制 | #L95264-#L95272 |
| Exch. Coeff. a/c | 传递系数 α_an^an / α_cat^an（式20.5/20.6） | 阳极/阴极侧 | #L95274-#L95280 |
| Std. State E0 | 可逆电势 E_an^0 / E_cat^0（式20.13/20.14） | 仅 Model 页选 Half Cell Voltage 时出现 | #L95282-#L95284 |
| Entropy | 反应熵 ΔS_an / ΔS_cat（式20.13/20.14） | 阳极/阴极侧 | #L95282-#L95288 |

## 全局参数

| 字段 | 含义与出现条件 | 出处 |
|:---|:---|:---:|
| Open Voltage | 常数开路电压赋给阳极半电池电势 U_an^0（式20.11），并令阴极 U_cat^0=0；仅当 Half Cell Voltage 禁用时出现 | #L95290-#L95296 |
| Standard Temperature | 参考标准温度 T0，用于 Nernst 半电池电势（式20.13/20.14）；Half Cell Voltage 启用时出现 | #L95298-#L95302 |
| Standard Pressure | 参考标准压力 p0；同上出现条件 | #L95304-#L95308 |

## 边界

- 未在 Model 页启用的开关对应的字段不会出现（如 Half Cell Voltage 关时无 Std. State E0、有 Open Voltage）#L95282-#L95296。
- 留空则取各字段默认值；C_ref 与浓度指数的“仅阳极/仅阴极”限制由所选器件类型决定 #L95264-#L95270。

## 相关

- [[Fluent电解与H2泵-启用与分区设置流程]]
- [[Fluent电解与H2泵-Model页选项与设定方式速查]]
- [[Fluent电解与H2泵-Resolved与Unresolved膜电极层方法]]
