---
type: concept
title: FluentNewmanP2D模型-膨胀与电极层取向设置
question: Fluent Newman P2D 模型启用 Include Swelling Effects 后要填哪些膨胀参数，Pouch/Cylindrical/Rounded Prismatic/UDF 四种电极层取向如何定义？
description: 勾 Include Swelling Effects 后按正极、负极、隔膜三列填 Swell Coefficient（Eq19.69 活性颗粒体积增长率）、Young's Modulus、Neutral Swell SOC。
aliases: [Include Swelling Effects, Swell Coefficient, Neutral Swell SOC, Electrode Layer Orientation, Pouch Cell, Cylindrical Cell, Rounded Prismatic Cell]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97003-#L97072"
related: ["[[FluentNewmanP2D模型-电极参数与材料数据库速查]]", "[[Fluent电池-经验膨胀模型参数设置]]", "[[Fluent电池-膨胀FSI案例与动网格设置流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentNewmanP2D模型-膨胀与电极层取向设置

> 覆盖：§31.2.3.4.5 第6步 Include Swelling Effects 与 Electrode Layer Orientation（#L97003-#L97072）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.22%20Electrode%20Layer%20Orientation.jpg)
图31.22：Electrode Layer Orientation 示意，含 Pouch cell、Cylindrical cell 与 Rounded prismatic cell 三种电池几何的层法向/圆柱轴定义。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3382_1888.jpg)
整页截图：Cylindrical cell 几何下电极层取向示意（原图整页图-p3382_1888），用于说明圆柱轴向量方向。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3382_1889.jpg)
整页截图：Rounded prismatic cell 几何下电极层取向示意（原图整页图-p3382_1889），用于说明圆柱轴与两原点连线两个向量。

## 启用与三列参数

启用 **Include Swelling Effects** 后对话框展开膨胀建模参数，须在 Positive Electrode、Negative Electrode、Separator 列下填写 #L97005-#L97009：

| 参数 | 含义 | 出处 |
|:---|:---|:---:|
| Swell Coefficient | 活性材料颗粒体积随归一化颗粒锂浓度的增长率（式19.69） | #L97011-#L97013 |
| Young's Modulus | 式19.72、19.79、19.80 中的杨氏模量 | #L97017-#L97019 |
| Neutral Swell SOC | 认为膨胀处于中性的电池 SOC | #L97021-#L97023 |

- 启用膨胀后，正极、负极（以及适用的隔膜）的 **Thickness、Particle Diameter、VOF of Electrolyte、Filler Fraction** 都按 **Neutral Swell SOC** 下的值输入；电化学模型计算中其真实值会围绕输入值波动 #L97025。

## 电极层取向 Electrode Layer Orientation（式16.38）

| 电池类型 | 需给向量（各给 X、Y、Z 分量） | 出处 |
|:---|:---|:---:|
| Pouch Cell | Layer Normal Vector：垂直于电池电极夹层表面的单位法向量 | #L97047-#L97049 |
| Cylindrical Cell | Cylinder Axis Vector：圆柱轴向量 | #L97051-#L97053 |
| Rounded Prismatic Cell | 两个向量：Cylinder Axis Vector 与 Vector Connecting Two Origins（软包棱柱电池两原点连线） | #L97055-#L97057 |
| UDF | 用 DEFINE_BATTERY_SWELL_LAYER_N 自定义复杂几何的电极层取向 | #L97059-#L97065 |

- 膨胀仿真完整设置步骤见 Setting a Battery Swelling Case（§31.2.3.8）#L97067。

## 边界

- 默认 P2D 参数取自 Cai & White；不同设计须提供用户参数集 #L97069-#L97071。
- P2D 的膨胀参数同时用于独立模式（见 [[Fluent电池-膨胀FSI案例与动网格设置流程]]）与三维 FSI 耦合仿真 #L97067、#L98222-#L98266。

## 相关

- [[FluentNewmanP2D模型-电极参数与材料数据库速查]]
- [[Fluent电池-经验膨胀模型参数设置]]
- [[Fluent电池-膨胀FSI案例与动网格设置流程]]
