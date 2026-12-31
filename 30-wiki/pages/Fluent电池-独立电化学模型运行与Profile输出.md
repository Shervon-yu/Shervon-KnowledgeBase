---
type: concept
title: Fluent电池-独立电化学模型运行与Profile输出
question: 如何在不下跑 CFD 的情况下独立运行所选电化学模型？Standalone Echem Model 对话框要填什么，NTGK/ECM/P2D 各生成哪些 profile 与可绘变量？
description: 在 Advanced Options 点 Run Echem Model Standalone…，填 Report Time Step、Total Run Time、Reference Temperature；P2D 带膨胀时再选机械载荷 External Pressure/Total Deformation/External Stiffness。
aliases: [Standalone Echem Model, Run Echem Model Standalone, ntgk-time-history-profile, p2d-time-history-profile, Plot Profile Data]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97153-#L97292"
related: ["[[Fluent电池-UDF挂接与AdvancedOptions功能入口]]", "[[Fluent电池-P2D独立老化模拟设置]]", "[[FluentMSMD电池模型-设置流程总览]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-独立电化学模型运行与Profile输出

> 覆盖：§31.2.3.6.1 Running the Standalone Echem Model（#L97153-#L97292）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3387_1893.jpg)
整页截图：Standalone Echem Model 对话框（原图整页图-p3387_1893），用于输入报告时间步、总运行时间、参考温度，P2D 膨胀时还含 Mechanical Load Type。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3388_1894.jpg)
整页截图：Plot Profile Data 对话框（原图整页图-p3388_1894），选择并绘制独立电化学计算生成的时间历程与空间场 profile。

## 何时用与输入

- 独立模式不跑 CFD，只用 Model Options 的工况（电负荷类型与值）与 Model Parameters 的电化学参数做快速分析，以确认子模型行为并在必要时调整设置 #L97155。
- 步骤 #L97159-#L97183：
  1. 点 **Run Echem Model Standalone…**；
  2. 在 Standalone Echem Model 填 **Report Time Step**（结果保存与报告间隔）、**Total Run Time**（总仿真时间）、**Reference Temperature**（模拟温度）；
  3. （仅带电池膨胀的 P2D）选 **Mechanical Load Type** 及参数：External Pressure（施加在电极层端面的外法向力 P_ext，正值为压缩，式19.78）、Total Deformation（电极层总厚度变化百分比，式19.79 右端项）、External Stiffness（外部约束有效刚度 E_ext，式19.80）；
  4. 点 **Draw Profile** 开始计算；完成后弹出 Plot Profile Data 对话框。

## 各模型生成的 Profile 与可绘变量

| 模型 | Profile 名称 | 可绘变量（随时间的 X-Y） | 出处 |
|:---|:---|:---|:---:|
| NTGK | `ntgk-time-history-profile` | soc（SOC）、voltage（电压）、current（电流）、power（功率） | #L97191-#L97199 |
| ECM | `ecm-time-history-profile` | 除上述四项外还有 v1（式19.9 的 V1）、v2（式19.9 的 V2） | #L97201-#L97205 |
| Newman P2D | `p2d-time-history-profile` 与 `p2d-field-profile` | 见下 | #L97207-#L97211 |

- P2D 时间历程 `p2d-time-history-profile`：current、voltage、power；电解质浓度 ce_x=0、ce_x=lp、ce_x=lps、ce_x=lpsn；颗粒表面锂浓度 cs_x=0、cs_x=lp、cs_x=lps、cs_x=lpsn；固相电势 phis_x=0、phis_x=lp、phis_x=lps、phis_x=lpsn；液相电势 phie_x=0、phie_x=lp、phie_x=lps、phie_x=lpsn #L97213-#L97253。
- 位置定义：x=0 正极外表面；x=lp 正极/隔膜界面；x=lps 隔膜/负极界面；x=lpsn 负极外表面；ce 为电解液锂离子浓度，cs 为电极活性材料表面锂浓度，phis 为电极固相电势，phie 为电解液液相电势 #L97257-#L97271。
- P2D 空间场 `p2d-field-profile`（仿真结束时）：phi_e（电解液相电势）、phi_s（电极相电势）、ce（电解液锂离子浓度）、cs_center（颗粒中心锂浓度）、cs_average（颗粒平均锂浓度）、cs_surf（颗粒表面锂浓度）#L97273-#L97287。
- **单位**：X-Y 图所有变量一律采用 SI 单位 #L97289-#L97291。

## 相关

- [[Fluent电池-UDF挂接与AdvancedOptions功能入口]]
- [[Fluent电池-P2D独立老化模拟设置]]
- [[FluentMSMD电池模型-设置流程总览]]
