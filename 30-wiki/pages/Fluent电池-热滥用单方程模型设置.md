---
type: concept
title: Fluent电池-热滥用单方程模型设置
question: Fluent 电池热滥用模型的 One-Equation Kinetics 如何启用？Arrhenius、Table Data、UDF 三种 Abuse Reaction Rate Type 各需输入什么参数？
description: Advanced Options 选 Thermal Abuse Model→One-Equation Kinetics Model；Abuse Reaction Rate Type 三选一：Arrhenius 需给式19.33–19.34 的电池常数及初始反应进度 α。
aliases: [Thermal Abuse Model, One-Equation Kinetics Model, Abuse Reaction Rate Type, Arrhenius, Abuse Reaction Rate Table, DEFINE_BATTERY_ABUSE_RATE]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98046-#L98101"
related: ["[[Fluent电池-热滥用四方程模型与材料数据库]]", "[[Fluent电池-热滥用独立预览与仅热滥用运行]]", "[[Fluent电池-参数估计工具与TUI拟合流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-热滥用单方程模型设置

> 覆盖：§31.2.3.6.9 开头与 §31.2.3.6.9.1 One-Equation Kinetics Model（#L98046-#L98101）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3417_1907.jpg)
整页截图：Advanced Options 启用 Thermal Abuse Model 后 Battery Model 对话框展开的热滥用参数区（原图整页图-p3417_1907）。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.39%20The%20Abuse%20Rate%20Data%20Table%20Dialog%20Box.jpg)
图31.39：Abuse Rate Data Table 对话框，按 Temperature Levels 输入 Temperature 与对应的升温速率 Rate dT/dt。

## 启用与模型选择

- Advanced Options 选 **Thermal Abuse Model**，Battery Model 对话框展开额外参数 #L98046-#L98048。
- 模拟热失控反应可选 **One-Equation Kinetics Model** 或 **Four-Equation Kinetics Model** #L98050-#L98056（理论见 Theory Guide 的 Thermal Abuse Model）#L98058。

## 单方程模型：Abuse Reaction Rate Type 三选一

| 类型 | 需输入 | 出处 |
|:---|:---|:---:|
| Arrhenius | 式19.33–19.34 中的电池常数（Parameters for Kinetics Model 组）及 α 的初始值 | #L98064-#L98072 |
| Table Data | Initial Reaction Progress Variable（式19.33/19.34 的 α 初值）；Specific Heat Release HW（式19.34）；点 Abuse Reaction Rate Table… 在 Abuse Rate Data Table 输入 Temperature Levels、Temperature、Rate dT/dt（dT/dt 为温度的函数） | #L98076-#L98094 |
| UDF | Initial Reaction Progress Variable、Specific Heat Release HW；在 Abuse Reaction Rate UDF 下拉选已编译的 `DEFINE_BATTERY_ABUSE_RATE`，该 UDF 用于计算式19.33/19.34 的 dα/dt | #L98096-#L98100 |

- Abuse Reaction Rate Table 对话框控件操作与 Battery Aging Table（Setting the Life Model）类似 #L98089-#L98094。
- 动力学参数特定于电池材料，默认设置可能不适用于你的电池，须提供自有参数数据 #L98186-#L98188。

## 相关

- [[Fluent电池-热滥用四方程模型与材料数据库]]
- [[Fluent电池-热滥用独立预览与仅热滥用运行]]
- [[Fluent电池-参数估计工具与TUI拟合流程]]
