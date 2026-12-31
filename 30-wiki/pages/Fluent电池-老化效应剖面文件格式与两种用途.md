---
type: concept
title: Fluent电池-老化效应剖面文件格式与两种用途
question: Fluent 电池老化效应剖面 aging-field-profile.prof 内含哪些场变量？在独立模式与 CFD 耦合中如何作为输入，自定义剖面的最低字段要求与网格映射规则是什么？
description: 独立模式生成内置格式剖面文件 aging-field-profile.prof，每个剖面名 aging-cycle-number 含循环末采样的一维场：x、cs_sei、cs_li、eta_sei、eta_li、j_sei、j_li、delta_film、r_film、por_e。用途：Scenario A 在独立模式 Start from Aged Battery 作初始条件。
aliases: [aging-field-profile.prof, aging-cycle-number, Aging Effects Profiles, customized aging profile, Scenario A, Scenario B]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97427-#L97470"
related: ["[[Fluent电池-P2D独立老化模拟设置]]", "[[FluentNewmanP2D模型-电极参数与材料数据库速查]]", "[[Fluent电池-膨胀FSI案例与动网格设置流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-老化效应剖面文件格式与两种用途

> 覆盖：§31.2.3.6.2 的 Aging Effects Profiles 部分（#L97427-#L97470）

## 内置剖面文件与字段

- 物理基电池寿命模型的一维空间结果保存为 Ansys Fluent 内置格式 profile；独立模式下全部剖面写入 **`aging-field-profile.prof`**；剖面名为 `aging-cycle-number`（number=循环数）#L97429。
- 每个剖面含循环末采样的场变量 #L97431-#L97449：

| 变量 | 含义 | 单位 |
|:---|:---|:---|
| x | 负极网格中心坐标 | m |
| cs_sei | SEI 浓度 | mol/m3 |
| cs_li | 析出锂浓度 | mol/m3 |
| eta_sei | SEI 生成反应过电位 | V |
| eta_li | 析锂沉积反应过电位 | V |
| j_sei | 活性材料孔壁处 SEI 生成反应电流通量 | A/m2 |
| j_li | 活性材料孔壁处析锂反应电流通量 | A/m2 |
| delta_film | 负极颗粒表面膜厚度 | m |
| r_film | 负极颗粒表面膜电阻 | Ohm-m2 |
| por_e | 电解液孔隙率 | 无量纲 |

## 两种用途

| 场景 | 在哪选 | 作用方式 | 出处 |
|:---|:---|:---|:---:|
| Scenario A | 独立模式 Standalone Echem Model 勾 Start from Aged Battery | 作为独立老化仿真的初始条件 | #L97453 |
| Scenario B | CFD 的 P2D Model Parameters 勾 Include Aging Effects | 作为冻结时间快照，将老化效应纳入 Newman P2D 模型计算 | #L97457 |

## 自定义剖面

- 可基于实验数据自建老化剖面并导入 case；须符合 Ansys Fluent 内置 profile 格式（见 Profiles），并按场景包含最低要求变量 #L97459-#L97463。
- `cs_li` 为可选字段，缺省时按 0 处理 #L97465。
- 剖面 x 坐标（网格点数与负极厚度）可与 Newman P2D 模型网格不同；两者不一致时自动进行映射 #L97467-#L97469。

## 相关

- [[Fluent电池-P2D独立老化模拟设置]]
- [[FluentNewmanP2D模型-电极参数与材料数据库速查]]
- [[Fluent电池-膨胀FSI案例与动网格设置流程]]
