---
type: concept
title: Fluent电池-热滥用独立预览与仅热滥用运行
question: Fluent 热滥用模型的 Preview Thermal Abuse Model 独立预览要填哪些输入、可看哪些曲线？如何选择 Run Thermal Abuse Model Only？TUI 参数估计如何回填与评估？
description: 热滥用独立预览点 Preview Thermal Abuse Model…，在 Standalone Thermal Abuse Model 的 Model Inputs 填 T0、rho*Cp、Volume、Area、T_conv、T_rad、h、epsilon、Time Step、Total Time。
aliases: [Preview Thermal Abuse Model, Standalone Thermal Abuse Model, Run Thermal Abuse Model Only, ARC experimental data, Thermal Abuse Preview]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98146-#L98200"
related: ["[[Fluent电池-热滥用单方程模型设置]]", "[[Fluent电池-热滥用四方程模型与材料数据库]]", "[[Fluent电池-参数估计工具与TUI拟合流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-热滥用独立预览与仅热滥用运行

> 覆盖：§31.2.3.6.9.3 Standalone Thermal Abuse Model 与 §31.2.3.6.9.4 Running the Thermal Abuse Model Only（#L98146-#L98200）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.41%20The%20Standalone%20Thermal%20Abuse%20Model%20Dialog%20Box.jpg)
图31.41：Standalone Thermal Abuse Model 对话框，Model Inputs 组含 T0、rho*Cp、Volume、Area、T_conv、T_rad、h、epsilon、Time Step、Total Time，并可 Compare with Experimental Data 与选择输出曲线。

## 独立热滥用模型预览

- 在跑 CFD 前可先运行独立热滥用模型计算反应行为并显示结果，以快速评估所用热滥用模型 #L98148。
- 点 **Preview Thermal Abuse Model…**，在 Standalone Thermal Abuse Model 对话框的 Model Inputs 组输入 #L98156-#L98174：

| 输入 | 含义 | 出处 |
|:---|:---|:---:|
| T0 | 初始温度 | #L98156 |
| rho*Cp | 体积热容 | #L98158 |
| Volume | 电池体积 | #L98160 |
| Area | 电池外表面积 | #L98162 |
| T_conv | 对流换热环境温度 | #L98164 |
| T_rad | 辐射换热环境温度 | #L98166 |
| h | 电池与周围环境换热系数 | #L98168 |
| epsilon | 电池表面发射率 | #L98170 |
| Time Step | 计算所用时间步长 | #L98172 |
| Total Time | 总计算时间 | #L98174 |

- 若要与实验数据对比：勾 **Compare with Experimental Data**，在 File Name 填 ARC 实验数据文件名或 Browse 选择 #L98176。
- 输完后在 Plots of 组点击任一曲线项，程序即在后台自动计算并绘图 #L98178：**Temperature Profile**、**Heating Rate vs Time Profile**、**Heating Rate vs Temperature Profile**、**Reaction Progress Variable Profile**；查看后可据此调整速率参数。

## 仅运行热滥用模型

- 对单方程与四方程模型均可选 **Run Thermal Abuse Model Only (Battery Model is Turned off)**，只求解能量方程式19.3；否则还会求解两个电池电势方程式19.4 #L98184。

## 参数来源与 TUI 拟合

- 热滥用动力学参数特定于电池材料，默认设置可能不适合，必须提供自有电池参数 #L98186-#L98188。
- 单方程模型可用 TUI 中的 Ansys Fluent 参数估计工具由电池烘箱测试数据拟合动力学参数；拟合完成后 abuse rate 数据以 **Arrhenius** 和 **Table Data** 两种格式传给热滥用模型，并自动填充 #L98190-#L98196：
  - Arrhenius 型：填入 Battery Model 对话框的 Parameters for Kinetics Model 组；
  - Table Data 型：填入 Abuse Rate Data Table 对话框。
- 拟合所用实验条件会传给 Standalone Thermal Abuse Model 对话框；可运行独立模型评估拟合质量并调整 Arrhenius 参数或表数据以更好吻合实验 #L98196。
- 详见 [[Fluent电池-参数估计工具与TUI拟合流程]] #L98198。

## 相关

- [[Fluent电池-热滥用单方程模型设置]]
- [[Fluent电池-热滥用四方程模型与材料数据库]]
- [[Fluent电池-参数估计工具与TUI拟合流程]]
