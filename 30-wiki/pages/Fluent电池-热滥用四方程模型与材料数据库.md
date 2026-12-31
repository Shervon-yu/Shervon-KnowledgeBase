---
type: concept
title: Fluent电池-热滥用四方程模型与材料数据库
question: Fluent 四方程动力学热滥用模型需要哪些初始变量与常数？内部短路反应 Enable Internal Short Heat 要填什么？如何从 Abuse Kinetics 材料数据库导入动力学数据？
description: Four-Equation Kinetics Model 需指定式19.35–19.39 的电池常数及 c_sei、c_ne、α、c_e 初始值。
aliases: [Four-Equation Kinetics Model, Enable Internal Short Heat, Internal Short Heat Reaction, A_ec, T_trigger, Material Database for Abuse Kinetics]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98102-#L98145"
related: ["[[Fluent电池-热滥用单方程模型设置]]", "[[Fluent电池-热滥用独立预览与仅热滥用运行]]", "[[Fluent电池-内外短路电阻设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-热滥用四方程模型与材料数据库

> 覆盖：§31.2.3.6.9.2 Four-Equation Kinetics Model（#L98102-#L98145）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.40%20The%20Material%20Database%20for%20Abuse%20Kinetics%20Dialog%20Box.jpg)
图31.40：Abuse Kinetics 的材料数据库对话框，从 Available Material List 选正极材料，在 Properties 查看反应属性后 Copy 导入动力学数据。

## 基本输入

- 选 **Four-Equation Kinetics Model** 时，需指定式19.35–19.39 中的电池常数（A、E、H 等）以及 `c_sei`、`c_ne`、`α`、`c_e` 的初始值 #L98104。
- 可勾 **Enable Internal Short Heat** 纳入内部短路反应（Theory Guide 式19.40），以考虑电池内部短路的可能引发与传播 #L98106。

## Internal Short Heat Reaction 参数

勾选内部短路后，在 Internal Short Heat Reaction 组指定 #L98108-#L98126：

| 参数 | 含义 | 出处 |
|:---|:---|:---:|
| A_ec | 反应指前因子 A_ec（式19.40） | #L98108-#L98110 |
| E_ec | 反应活化能 E_ec（式19.40） | #L98112-#L98114 |
| H_ec | 短路电化学反应热 H_ec（式19.39） | #L98116-#L98118 |
| T_trigger | 用户指定的触发温度 T_trigger（式19.41） | #L98120-#L98122 |
| Soc | 内部短路反应进度变量（式19.40） | #L98124-#L98126 |

## 从材料数据库导入动力学（Four-Equation）

1. 点 Material Name 旁的 **Material Database…** 按钮 #L98130。
2. 在 Material Database for Abuse Kinetics 对话框从 Available Material List 选合适的正极材料，Properties 组显示其反应属性（图31.40）#L98138-#L98140。
3. 点 **Copy** 导入：复制材料的名称显示在 Material Name 文本框，动力学数据自动复制到 Advanced Options 选项卡对应的各反应组 #L98142-#L98144。

## 相关

- [[Fluent电池-热滥用单方程模型设置]]
- [[Fluent电池-热滥用独立预览与仅热滥用运行]]
- [[Fluent电池-内外短路电阻设置]]
