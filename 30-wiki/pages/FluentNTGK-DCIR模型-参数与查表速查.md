---
type: concept
title: FluentNTGK-DCIR模型-参数与查表速查
question: Fluent NTGK/DCIR 电池模型在 Model Parameters 页有哪些参数类型，各如何定义？U、Y、内阻、限制电流与极化参数数据来源是什么？
description: NTGK/DCIR 参数：Initial DoD（默认0=满充）、Reference Capacity（实验参考容量）；U、Y 系数或表用 Polynomial/Table/Raw Data/Parameter Estimation 之一，也可直接用 Internal Resistance 类型；U/Y 表最多50个DOD层×20温度层。
aliases: [NTGK/DCIR Model, NTGK parameters, U Coefficients, Y Coefficients, DCIR Internal Resistance Table, Raw Data Import]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L96443-#L96632"
related: ["[[Fluent电池查表-插值方法与表文件格式]]", "[[Fluent电池-参数估计工具与TUI拟合流程]]", "[[FluentMSMD电池模型-求解方法与ROM子步设置]]"]
supersedes: []
updated: 2026-12-31
---

# FluentNTGK-DCIR模型-参数与查表速查

> 覆盖：§31.2.3.4.3 Inputs for the NTGK/DCIR Model（#L96443-#L96632）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.10%20Model%20Parameters%20Tab—NTGK·DCIR%20Model.jpg)
图31.10：NTGK/DCIR 模型的 Model Parameters 页，含 Initial DoD、Reference Capacity、Data Types、NTGK Parameter Data Table、DCIR Method Settings 与 Visualize Model Parameters。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.11%20NTGK%20U-parameter%20Data%20Table%20Dialog%20Box.jpg)
图31.11：NTGK U-parameter 数据表对话框，按 DOD 与温度层输入 U 值。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.12%20The%20Import%20Raw%20Data%20Dialog%20Box.jpg)
图31.12：Import Raw Data 原始测试数据导入对话框，用 Load Discharging Files 导入不同温度与 C-rate 的放电曲线。

## 基本参数与数据类型

| 项 | 含义与默认值 | 出处 |
|:---|:---|:---:|
| Initial DoD | 初始放电深度（t=0）；默认 0 = 电池满充状态 | #L96455 |
| Reference Capacity | 实验获取模型参数所用电池容量 Q_ref（式19.5）；Nominal 与 Reference capacity 可不同 | #L96457 |
| U、Y 系数/表（式19.7） | 用 Polynomial、Table、Raw Data、Parameter Estimation 之一指定；也可直接用 Internal Resistance 数据类型给电池内阻 | #L96459-#L96469 |
| U Coefficients / Y Coefficients | 选 Polynomial 时直接输入式19.7 的多项式系数与温度修正 | #L96471 |
| U Table… / Y Table… | 选 Table 时每参数定义二维查表（最多 50 个 DOD 层 × 20 个温度层，每 DOD-温度对填一个值；可 Write/Read，compact 或 plain） | #L96473-#L96483 |
| Visualize Model Parameters | 仅 Polynomial/Table：选 U Function 或 Y Function 点 Plot | #L96629 |

- 模型极化参数基于电池单池极化测试曲线；默认值取自 Kim 论文，不同设计必须提供不同参数集 #L96487-#L96491。

## Raw Data 数据类型

- 点 **Import Testing Data…** → **Load Discharging Files** 导入不同温度与 C-rate 的放电测试数据文件 #L96493-#L96499。
- 若需考虑容量衰减，启用 **Capacity Fade Effect**；导入后容量衰减表自动填充（点 Capacity Fade Table… 可查看但不可修改）#L96501。
- 容量衰减因子：`capacity fade factor = discharging time * C Rate / 3600`（式见原文 #L96505）#L96503-#L96507。
- 导入后求解器保存测试数据的 U~I 关系并在电池仿真中使用 #L96507。
- **注意**：Raw Data 处理依是否含容量衰减而异；启用或关闭 Capacity Fade Effect 后须重新加载数据文件再处理 #L96511。

## Internal Resistance（DCIR）方式

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.13%20The%20Internal%20Resistance%20Data%20Table%20Dialog%20Box.jpg)
图31.13：内阻数据表对话框，按 Electric Current Levels 选择当前电流层，并输温度层、DOD 层及内阻值。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.14%20The%20Limiting%20Current%20Data%20Table%20Dialog%20Box.jpg)
图31.14：限制电流数据表对话框，输入随温度与 DOD 变化的三维极限电流表。

- 点 Internal Resistance Table… 打开表对话框：指定 Electric Current Levels 数；选 Selected Current Level；填 Current；再给 Temperature Levels、DOD Levels、Values of Temperature、Values of DOD、各 DOD-温度对的 Current Magnitude 值；每个电流层重复 #L96525-#L96547。
- 正电流=放电、负电流=充电，可分别模拟充放电内阻 #L96545。
- 表可 Write/Read 文件（compact 或 plain）#L96549。
- （可选）启用 **U Table** 并点 U Table… 输入各 DOD-温度对的 U 值（图31.11）#L96551。
- **注意**：若未提供 U 表，只能用电流或 C-rate 负荷，且只能模拟单电池或纯串联连接 #L96555。
- （无快充工况）限制电流：启用 **Limiting Current** → Temperature Method 选 report definition → Current Limiting Table… 输入限制电流三维表（输入类似 Fast Charging Data Table）#L96557-#L96573。

## 参数估计入口

- 点 **Parameter Estimation…** 可从测试数据拟合 U、Y（对话框见图31.15）；具体流程与默认值（Number of DOD Levels 10–20 默认20、Min DOD 0.01、Max DOD 0.95 等）见 [[Fluent电池-参数估计工具与TUI拟合流程]] #L96575-#L96625。

## 相关

- [[Fluent电池查表-插值方法与表文件格式]]
- [[Fluent电池-参数估计工具与TUI拟合流程]]
- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
