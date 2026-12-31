---
type: concept
title: Fluent电池-P2D独立老化模拟设置
question: 如何用 Newman P2D 在独立模式下模拟电负荷循环下的电池老化？SEI 生长、析锂、求解控制与循环诊断变量有哪些？
description: 独立老化流程：E-chemistry 选 Newman P2D→Solution Options 选 Using Profile→Profile Types 选 Time-Scheduled 或 Event-Scheduled 并指定单循环电负荷文件→Advanced Options 点 Run Echem Model Standalone→勾 Enable Physics-Based 。
aliases: [Physics-Based Battery Life Model, standalone aging, SEI Growth Parameters, Lithium Plating Parameters, aging-cycle-history-profile]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97293-#L97426"
related: ["[[Fluent电池-老化效应剖面文件格式与两种用途]]", "[[Fluent电池-独立电化学模型运行与Profile输出]]", "[[Fluent电池-时间与事件排程Profile文件格式]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-P2D独立老化模拟设置

> 覆盖：§31.2.3.6.2 Simulating the Aging Process of a Battery (Standalone Mode) 的设置与变量部分（#L97293-#L97426）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.26%20The%20Standalone%20Echem%20Model%20Dialog%20Box%20·Battery%20Life%20M.jpg)
图31.26：Standalone Echem Model 对话框的 Battery Life Model 模式，含 Enable Physics-Based Battery Life Model、SEI Growth/Plating 参数与 Solution Controls。

## 流程（步骤1–8）

1. Model Options 的 E-chemistry model 选 **Newman P2D Model** #L97299。
2. Solution Options 组选 **Using Profile** #L97301。
3. Profile Types 选 **Time-Scheduled** 或 **Event-Scheduled** 并指定文件，定义单个电负荷循环的边界条件 #L97303。
4. Advanced Options 点 **Run Echem Model Standalone…** #L97305。
5. 在 Standalone Echem Model 勾 **Enable Physics-Based Battery Life Model**，展开 Physics-Based Battery Life Model Parameters #L97313。
6. 除 Report Time Step、Reference Temperature 外，填 **Total Run No. of Cycle**（前面电负荷 profile 自动循环的次数）；**Note**：正式大量循环前先用小循环数（如 <20）做合理性检查并估算计算时间 #L97315-#L97319。
7. 设置下列参数（SEI、可选析锂、求解控制）#L97321-#L97401。
8. 点 **Draw Profile** 运行；完成后老化剖面自动载入 Fluent，可在 Plot Profile Data 对话框可视化分析 #L97403-#L97409。

## SEI Growth Parameters（式见 Theory Guide §19）

| 参数 | 物理量 | 出处 |
|:---|:---|:---:|
| EC Conc. | 体相电解液中碳酸乙烯酯（EC）浓度 C_EC（式19.58） | #L97327-#L97329 |
| EC Diff. | EC 扩散系数 D_EC（式19.58） | #L97331-#L97333 |
| SEI Dens. | SEI 密度 ρ_SEI（式19.60–19.62） | #L97335-#L97337 |
| SEI MW | SEI 分子量 M_SEI（式19.60–19.62） | #L97339-#L97341 |
| SEI Cond. | SEI 离子电导率 k_SEI（式19.56） | #L97343-#L97345 |
| Ref. Rate Const. | SEI 生成反应速率常数 κ_SEI（式19.61） | #L97347-#L97349 |
| Trans. Coef. c. | SEI 生成反应阴极电荷传递系数 α_c,SEI（式19.56） | #L97351-#L97353 |
| Eq. Potential | SEI 生成反应平衡电位 η_SEI（式19.56） | #L97355-#L97357 |

## Include Lithium Plating（可选）

勾选后填 #L97359-#L97385：

| 参数 | 物理量 | 出处 |
|:---|:---|:---:|
| Li Dens. | 析出锂密度 ρ_Li（式19.60–19.62） | #L97361-#L97363 |
| Li MW | 析出锂分子量 M_Li（式19.60–19.62） | #L97365-#L97367 |
| Ref. Curr. Dens. | 析锂沉积反应传递电流密度 i_Li（式19.57） | #L97371-#L97373 |
| Trans. Coef. c. | 析锂反应阴极电荷传递系数 α_c,Li（式19.57） | #L97375-#L97377 |
| Eq. Potential | 析锂反应平衡电位 η_Li（式19.57） | #L97379-#L97381 |
| Frac. of Li forming SEI | 沉积锂中转化为 SEI 的分数 β（式19.54、19.55） | #L97383-#L97385 |

## Solution Controls 与初始条件

- **Aging Speed Multiplier**：每个循环后作为 SEI 与析出锂浓度逐循环增量的缩放因子 #L97389。
- **Save Aging Effects Profile per N Cycles**：每隔 N 个循环保存老化效应剖面 #L97391。
- **Start from Aged Battery**：不从新电池而从老化电池起步；在 Import Aging Effects Profile 填文件名或 Browse 选择导入；导入后剖面存入 case 直到手动删除或同名覆盖，之后不必每次重导；在 Aging Effects Profiles 下拉选初始条件所用剖面 #L97393-#L97401。

## 输出变量与时间/循环历程

- 物理基电池寿命模型生成以下变量，保存在时间历程 profile `p2d-time-history-profile` 与循环历程 profile `aging-cycle-history-profile` 中 #L97411-#L97421：
  - `cs_sei_x=lps`：SEI 浓度（mol/m3）；
  - `cs_li_x=lps`：析出锂浓度（mol/m3）；
  - `r_film_x=lps`：负极颗粒表面电阻（Ohm-m2）；
  - `theoretical_capacity`：电池电极层理论容量（Ah/m2）；
  - 其中 x=lps 为隔膜/负极界面。
- **循环历程 profile**：在每个电负荷循环结束时（独立仿真到达 Time-Scheduled 或 Event-Scheduled profile 末尾时）保存老化变量 #L97423-#L97425。
- 一维空间结果的剖面文件详见 [[Fluent电池-老化效应剖面文件格式与两种用途]] #L97427 起。

## 相关

- [[Fluent电池-老化效应剖面文件格式与两种用途]]
- [[Fluent电池-独立电化学模型运行与Profile输出]]
- [[Fluent电池-时间与事件排程Profile文件格式]]
