---
type: concept
title: FluentDPM-物性平均系数默认值与启用条件
question: Fluent 离散相颗粒的组分平均系数 αY 与温度平均系数 αT 默认推荐取多少，取 none、1、0 或其他常数值时各代表什么，填写非 1 常数时必须补设哪些蒸发组分物性？
description: 依据 Fluent 2024 R2 用户指南 §24.7.2.2（P-01 单点断言）：Composition/Temperature Averaging Coefficient（式12.186/12.185 的 αY、αT）默认与推荐值为 1/3；下拉选 none 表示汽化与加热率方程取气相主体组分/温度；选 constant 可填 0–1，α=1 对应气相主体、α=0 回到颗粒表面；
aliases: [Composition Averaging Coefficient, Temperature Averaging Coefficient, alpha_Y, alpha_T, averaging coefficient 1/3, bulk gas composition]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.7
    lines: "#L82119-#L82131"
related: ["[[FluentDPM-颗粒热物性与平均系数速查]]", "[[FluentDPM-各颗粒类型物性输入对照表]]", "[[FluentDPM-蒸发扩散与相变物性参数速查]]", "[[FluentDPM-离散相材料类型与注射先行规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-物性平均系数默认值与启用条件

> 覆盖：《Ansys Fluent User's Guide》§24.7（#L81840-#L82344）。页型：P-01 断言页。

## 单点断言

Composition Averaging Coefficient（$\alpha_Y$，式 12.186）与 Temperature Averaging Coefficient（$\alpha_T$，式 12.185）**默认且推荐取 1/3**；当填写的常数值**不为 1** 时，必须为蒸发组分补设比热、黏度、导热系数三项物性（§24.7.2.2，`#L82119-#L82131`、`#L82235-#L82245`）。

## 依据

- **αY（组分平均系数）**：在 Create/Edit Materials 对话框 Properties 组的下拉中选择（`#L82121`）：
  - **none**：颗粒汽化与加热速率方程中的物性按**气相主体组分**取值；
  - **constant** 并填 0–1：启用物性平均；$\alpha_Y=1$ 对应气相主体混合物，$\alpha_Y=0$ 回到**颗粒表面组分**（`#L82121-#L82125`）。
- **αT（温度平均系数）**：同样可选 **none**（物性按气相主体温度）或 **constant**（填 0–1）；$\alpha_T=1$ 对应气相主体条件，$\alpha_T=0$ 回到**颗粒表面温度**（`#L82237`）。
- **强制补填（Both）**：当平均系数定义为**不是 1 的常数值**时，还须为蒸发组分指定 **Specific Heat、Viscosity、Thermal Conductivity**——位置在 Create/Edit Materials 对话框 Properties 组中连续相混合物对应的流体材料；这些蒸发组分物性**不支持用户自定义方法（UDF），不应使用**（`#L82129`、`#L82241`）。
- **默认值与精度**：默认与推荐平均值均为 **1/3**；但为改进模拟结果，须在 Create/Edit Materials 对话框为蒸气材料提供准确的**随温度变化**的数据（`#L82131`、`#L82245`）。

## 边界

- 两个系数彼此独立设置，各自有同一套 none/constant/0–1 语义（`#L82121`、`#L82237`）。
- 公式（式 12.186、12.185）见 Theory Guide；系数值本身不在本节给出其他默认分档。

## 相关

- [[FluentDPM-颗粒热物性与平均系数速查]]：Cp、Density 等相邻物性项。
- [[FluentDPM-各颗粒类型物性输入对照表]]：哪些颗粒类型使用两系数。
- [[FluentDPM-蒸发扩散与相变物性参数速查]]：蒸发组分的其他输入。
