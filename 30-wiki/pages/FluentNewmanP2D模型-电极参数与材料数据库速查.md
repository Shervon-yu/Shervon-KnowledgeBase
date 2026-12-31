---
type: concept
title: FluentNewmanP2D模型-电极参数与材料数据库速查
question: Fluent Newman P2D 模型的 Model Parameters 页如何按正极、负极、隔膜三列输入参数？理论容量、解析 Cs、老化效应与材料数据库各怎么用？
description: P2D 参数按 Positive Electrode/Negative Electrode/Separator 列输入：厚度、电极与固相网格数及偏置比、粒径、Cs,max、0%与100% SOC 化学计量比、初始 Cs/Ce、电解液体积分数、填料分数、Ds、活化能、Brugg、电导率、反应速率常数、传递系数、OCP、De、t+、离子电导率与活度项；可设常数/分段线性/多项式/UDF。
aliases: [Newman P2D parameters, P2D Model Parameters, Echem Material Database, Use Analytical Cs, Include Aging Effects, Theoretical Capacity]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L96821-#L97002"
related: ["[[FluentNewmanP2D模型-膨胀与电极层取向设置]]", "[[Fluent电池-P2D独立老化模拟设置]]", "[[FluentMSMD电池模型-三种子模型选型与建模流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentNewmanP2D模型-电极参数与材料数据库速查

> 覆盖：§31.2.3.4.5 Inputs for the Newman's P2D Model 的参数、数据库、解析Cs与老化剖面部分（#L96821-#L97002）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.20%20Model%20Parameters%20Tab—Newman’s%20P2D%20Model.jpg)
图31.20：Newman's P2D Model 的 Model Parameters 页，按 Positive Electrode、Negative Electrode、Separator 三列组织并含 Material Database、Use Analytical Cs、Include Aging Effects 等选项。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.21%20The%20Echem%20Material%20Database%20Dialog%20Box.jpg)
图31.21：Echem Material Database 对话框，选 Material Type（anode/electrolyte/cathode）与 Name 查看 Properties 后 Copy。

## 基本设置与三列参数

- **Theoretical Capacity** 自动由所填 Newman 输入参数计算并显示在 Model Parameters 页 #L96829。
- **Initial State of Charge**：默认 1 = 满充 #L96833。
- 下表参数按 Positive Electrode、Negative Electrode、Separator 三列填写（各列适用项以原文为准）#L96835-#L96943。

| 参数 | 含义 | 出处 |
|:---|:---|:---:|
| Thickness | 正/负极/隔膜厚度 l_p、l_n、l_s（式19.30） | #L96837-#L96839 |
| Number of Grids | 离散正极、负极、隔膜的网格点数 | #L96841-#L96843 |
| Grid Size Ratio | 偏置网格比例；默认 1 为均匀网格 | #L96845-#L96847 |
| Particle Diameter | 活性材料颗粒直径 | #L96849-#L96851 |
| Number of Grids in Solid | 颗粒球形区域的网格点数 | #L96853-#L96855 |
| Grid Size Ratio in Solid | 固相偏置网格比例；默认 1 均匀 | #L96857-#L96859 |
| Cs,max | 固相最大锂浓度（式19.20） | #L96861-#L96863 |
| Stoi. at 0% SOC / at 100% SOC | 0% 与 100% SOC 的化学计量比，用于算理论容量与电极初始锂浓度 | #L96865-#L96871 |
| Init. Cs | 电极初始锂浓度 | #L96873-#L96875 |
| Init. Ce | 电解液初始锂浓度 | #L96879-#L96881 |
| VOF of Electrolyte | 电极中电解液体积分数 ε_e（式19.21） | #L96883-#L96885 |
| Filler Fraction | 电极中填料体积分数 ε_f（式19.28） | #L96887-#L96889 |
| Ds | 参考温度 T_ref=25°C 下电极中锂离子扩散系数 D_s,ref（式19.21） | #L96891-#L96893 |
| Activation Energy E_d | 式19.21 中 E_d | #L96895-#L96897 |
| Brugg | Bruggeman 曲折度指数 β（式19.21） | #L96899-#L96901 |
| Conductivity | 电导率（式19.21） | #L96903-#L96905 |
| Ref. Rate Constant | 参考温度 25°C 下速率常数 k_m,ref（式19.21） | #L96907-#L96909 |
| Activation Energy E_r | 式19.21 中 E_r | #L96911-#L96913 |
| Trans. Coef. a / c | 阳极/阴极电荷传递系数 α_a、α_c（式19.20） | #L96915-#L96921 |
| OCP | 电极材料开路电位（式19.19），通常为嵌锂状态 c_s/c_s,max 的函数，可用分段线性函数或 UDF | #L96923-#L96925 |
| De | 电解液相 Li+ 扩散系数 D_e（式19.21） | #L96927-#L96929 |
| t+ Factor | 锂离子迁移数（式19.21） | #L96933-#L96935 |
| Ionic Cond | 离子电导率（式19.22） | #L96937-#L96939 |
| Activity Term | 活度相关项 d(ln f±)/d(ln c_e)（式19.23） | #L96941-#L96943 |

- 上述 OCP、扩散系数、电导率、迁移数、活度项可设为常数、分段线性、多项式或 UDF（DEFINE_BATTERY_PROPERTY）#L96945。

## 材料数据库

1. 点 **Material Database** 打开 Echem Material Database #L96949-#L96957。
2. Material Type 选 `anode`、`electrolyte` 或 `cathode`；Name 选要复制的材料，Properties 组只读显示其物性 #L96959-#L96969。
3. 点 **Copy**，所选材料名称与属性复制到 Newman Model Parameters 对应字段 #L96971-#L96973。
- 数据库存于 ASCII 文件 `<installation directory>/fluent/fluent24.2.0/addons/msmdbatt/lib/echem_database.scm`；可修改数据或添加新材料以自建库 #L96977-#L96981。

## 解析 Cs 与老化效应

- **Use Analytical Cs**：勾选并填 **Cs Function Order**，用降阶解析法求解固相锂扩散方程；默认是数值离散求解 #L96983-#L96985。
- **Include Aging Effects**：把老化效应作为稳态输入剖面纳入 P2D 模拟 #L96987-#L96989：
  - 可（可选）输入文件名或 Browse 导入自定义老化剖面；导入后自动存入 case #L96991-#L96993；
  - 若老化剖面由独立模式的物理基电池寿命模型生成，则已自动可用、无需再导入 #L96995-#L96997；
  - 在 Select Aging Effects Profiles 下拉选用于本次电池老化条件的剖面；所选剖面中的 SEI 浓度、表面膜电阻、孔隙率等信息用于 P2D 计算 #L96999-#L97001。

## 边界

- 默认 P2D 参数取自 Cai & White，针对不同电池设计必须提供用户自己的参数集 #L97069-#L97071。
- 膨胀效应参数与电极层取向见 [[FluentNewmanP2D模型-膨胀与电极层取向设置]] #L97003 起。

## 相关

- [[FluentNewmanP2D模型-膨胀与电极层取向设置]]
- [[Fluent电池-P2D独立老化模拟设置]]
- [[FluentMSMD电池模型-三种子模型选型与建模流程]]
