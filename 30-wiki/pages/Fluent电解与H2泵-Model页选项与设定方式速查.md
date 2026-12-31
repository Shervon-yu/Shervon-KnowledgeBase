---
type: concept
title: Fluent电解与H2泵-Model页选项与设定方式速查
question: Fluent 电解与 H2 泵模型 Model 选项卡中各选项和 Electrical System Setup 各方式分别做什么、何时出现？
description: Model 页含 MEA 层方法与器件类型、Electrochemistry Sources、Butler-Volmer/Tafel、Multicomponent Diffusion、Half Cell Voltage、Osmotic Drag、Capillary Pressure、Reaction Heat、Phase Change、Water Content 等开关。
aliases: [Electrolysis Model tab, Potential Electrochemistry Model tab, Electrical System Setup, Total Voltage, Total Current]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.3
    lines: "#L95146-#L95245"
related: ["[[Fluent电解与H2泵-启用与分区设置流程]]", "[[Fluent电解与H2泵-几何区域识别]]", "[[Fluent电解与H2泵-Parameters页电化学参数速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电解与H2泵-Model页选项与设定方式速查

> 覆盖：§30.3.3.1 Specifying Model Options（Model Tab）（#L95146-#L95245）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.5%20The%20Potential·Electrochemistry%20Dialog%20Box%20·Model%20Tab.jpg)
图30.5：Potential/Electrochemistry 对话框的 Model 页，上方为 MEA Layer and H2 Pump Method 与 Device Type，下方为 Options 与 Electrical System Setup 组。

## 选项速查

| 组 / 字段 | 作用或设置 | 出处 |
|:---|:---|:---:|
| MEA Layer and H2 Pump Method | 选 Resolved 或 Unresolved 0D | #L95152-#L95156 |
| Device Type | PEM Electrolysis、Alkaline Electrolysis 或 H2 Pump（三者在主计算中电化学不同） | #L95158-#L95160 |
| Electrochemistry Sources | 勾选计入电化学效应；只关心基础电势场时可关掉以抑制大部分电解模型效应，也可先关取得初始流动再开继续 | #L95164-#L95170 |
| Butler-Volmer Rate（默认） | 用于催化剂层内 transfer currents；关闭则改用 Tafel 近似（式20.7/20.8） | #L95172-#L95174 |
| Multicomponent Diffusion | 用全 multicomponent 扩散计算气相质量扩散率 | #L95176-#L95178 |
| Half Cell Voltage | 启用则用 Nernst 方程（式20.13/20.14）算阳极/阴极半电池电势；否则用常数 open-circuit voltage | #L95180-#L95182 |
| Osmotic Drag | 电渗拖曳项 | #L95184-#L95186 |
| Capillary Pressure | 毛细压力，助催化剂层生成气体穿过多孔层进入流道 | #L95188-#L95190 |
| Reaction Heat | 电解反应产热 | #L95192-#L95194 |
| Phase Change | 液态水与水蒸气相变 | #L95196-#L95198 |
| Water Content | 用式18.20/18.21 解 water content 输运方程，只影响 resolved 方法；要用膜水合影响电解质电导率可用 DEFINE_PROPERTY UDF 自定义 electrolyte conductivity | #L95200-#L95204 |

## Electrical System Setup 三种设定方式

| 方式 | 做法与结果 | 出处 |
|:---|:---|:---:|
| Set Up in B.C. Panels | 用你在相关边界对话框自行设置的电势边界 | #L95206-#L95210 |
| Specify Total Voltage | 输入电池或电堆 Total Voltage（常数或表达式）；此时忽略 anode/cathode 在 Potential 页的电势边界；Fluent 自动在 cathode tabs 设 0、在 anode tabs 施加固定总电压 | #L95212-#L95218 |
| Specify Total Current | 输入电池/电堆 Total Current（Amps，常数或表达式）；自动在 cathode tabs 设 0，在 anode tabs 施加常通量电流密度 | #L95220-#L95226 |

## 边界

- Specify Total Voltage/Current 生效时会覆盖在边界条件中手设的电势边界，二者不要同时按手设值校核 #L95212-#L95224。
- Water Content 只影响 Resolved 方法 #L95200-#L95204。

## 相关

- [[Fluent电解与H2泵-启用与分区设置流程]]
- [[Fluent电解与H2泵-几何区域识别]]
- [[Fluent电解与H2泵-Parameters页电化学参数速查]]
