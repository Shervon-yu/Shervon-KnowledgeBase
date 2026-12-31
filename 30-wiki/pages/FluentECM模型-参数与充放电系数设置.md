---
type: concept
title: FluentECM模型-参数与充放电系数设置
question: Fluent 等效电路模型（ECM）在 Model Parameters 页有哪些参数与数据类型？Chen 原始、Polynomial、Table、充放电不同系数如何选？
description: ECM 参数：Initial State of Charge（默认1=满充）、Reference Capacity（式19.9）；Rs、R1、R2、C1、C2、Voc 用 Chen's original（式19.11 全部系数）、Polynomial（式19.10）、Table 或 Parameter Estimation。
aliases: [Equivalent Circuit Model, ECM parameters, Chen's original, ECM Polynomial, Charging and Discharging Coefficients]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L96633-#L96776"
related: ["[[FluentECM模型-HPPC参数估计与HPPC库结构]]", "[[FluentMSMD电池模型-三种子模型选型与建模流程]]", "[[Fluent电池查表-插值方法与表文件格式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentECM模型-参数与充放电系数设置

> 覆盖：§31.2.3.4.4 Inputs for the Equivalent Circuit Model（参数与拟合入口部分，含图31.17；#L96633-#L96776）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.16%20Model%20Parameters%20Tab—Equivalent%20Circuit%20Model.jpg)
图31.16：Equivalent Circuit Model 的 Model Parameters 页，含 Initial State of Charge、Reference Capacity、Data Types、充放电系数组与 Parameter Estimation。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.17%20The%20Parameter%20Estimation%20Dialog%20Box%20for%20the%20ECM.jpg)
图31.17：ECM 的 Parameter Estimation 对话框，含 Testing Battery's Capacity、Circuit Model、Fitting Method 与 HPPC 测试数据加载。

## 基本参数

| 项 | 含义与默认值 | 出处 |
|:---|:---|:---:|
| Initial State of Charge | 初始 SOC；默认 1 = 电池满充状态 | #L96645 |
| Reference Capacity | 实验获得模型参数所用电池容量 Q_ref（式19.9）；Nominal 与 Reference 可不同 | #L96647 |
| Rs、R1、R2、C1、C2、Voc | 用 Chen's original、Polynomial、Table 或 Parameter Estimation 指定 | #L96649-#L96657 |

## 四种数据类型

| 数据类型 | 输入内容 | 出处 |
|:---|:---|:---:|
| Chen's original | 指定式19.11 的全部系数 | #L96651、#L96663 |
| Polynomial | 直接输入式19.10 的多项式系数 | #L96653、#L96665 |
| Table | 为每个 ECM 参数定义二维查表（方法同 NTGK 表） | #L96655、#L96667 |
| Parameter Estimation | 由 HPPC 测试数据拟合，见下与专页 | #L96657、#L96671 |

- 默认模型参数取自 Chen；若电池设计不同，必须给定不同参数集（Note）#L96659-#L96661。
- 可选 **Use Different Coefficient for Charging and Discharging**：启用后为充电参数单独指定系数 #L96669。

## 可视化（第8步）

- 仅 Chen's original、Polynomial 或 Table：在 Visualize Model Parameters 组 Parameter 下拉选对应函数（Rs、R1、R2、C1、C2、时间常数 R1*C1、R2*C2 等）点 Plot，绘制随 DOD 变化的曲线 #L96775。

## 参数估计工具与 HPPC 库

- Parameter Estimation 中需指定 Testing Battery's Capacity（从 Reference Capacity 复制，需核对）、Circuit Model（4P 单 RC 或 6P 双 RC）、Fitting Method（JH 仅用松弛段数据；LM 用脉冲+松弛段）及 HPPC 测试数据；可启用 Capacity Fade Effect #L96679-#L96695。
- HPPC 数据要求、文件格式、两种加载方式、拟合结果的数据类型传递规则、JH/LM 特性与 HPPC 库规范见 [[FluentECM模型-HPPC参数估计与HPPC库结构]] #L96697-#L96773。

## 相关

- [[FluentECM模型-HPPC参数估计与HPPC库结构]]
- [[FluentMSMD电池模型-三种子模型选型与建模流程]]
- [[Fluent电池查表-插值方法与表文件格式]]
