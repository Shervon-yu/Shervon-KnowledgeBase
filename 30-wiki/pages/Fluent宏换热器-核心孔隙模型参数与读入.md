---
type: concept
title: Fluent宏换热器-核心孔隙模型参数与读入
question: 宏换热器芯体多孔介质参数（Core Porosity Model）如何用默认模型、自建新模型或外部文件给出，外部文件里的参数顺序是什么？
description: 依据 §16.5.3.2.6，压力损失参数与效能共同定义 Core Porosity Model：可选 default-model 常数、自建新模型（在 Core Porosity Model 对话框填模型名与气体侧压降参数：最小流量面速比 σ、入口损失系数 Kc、出口损失系数 Ke、气体侧表面积 A、最小流通截面积 Ac、芯体摩擦系数 a 与指数 b，以及核心摩擦相关项；
aliases: [Core Porosity Model, default-model, core porosity parameters order, heat exchanger core model]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.5.3.2.6 Setting the Pressure-Drop Parameters and Effectiveness
    lines: "#L67345-#L67411"
related:
  - "[[Fluent宏换热器-非分组模型设置流程]]"
  - "[[Fluent宏换热器-辅助流体物性与工况输入]]"
  - "[[Fluent宏换热器-限制条件]]"
supersedes: []
updated: 2026-12-31
---

# Fluent宏换热器-核心孔隙模型参数与读入

## 作用与三种给法（`#L67345-#L67357`）

压力损失参数与效能定义 **Core Porosity Model**：选定核心模型后 Fluent 自动设置该换热器 zone 的多孔介质输入（`#L67347`）。三种指定方式（`#L67349-#L67353`）：
1. 使用 Fluent 内置 `default-model`（典型换热器芯体的一组常数值，`#L67361`）；
2. 自定义新核心孔隙模型；
3. 从外部文件读取核心孔隙模型。
若不选核心孔隙模型，须自行在换热器 zone 的 Cell Zone Conditions 里设置多孔介质参数（见 User Inputs for Porous Media，`#L67355`）。自建模型保存在 case 文件中（`#L67357`）。

## 自建新模型（`#L67365-#L67391`）

1. 在 Core Porosity Model 下拉列表中选定 `default-model` 后点右侧 `Edit...`，打开 Core Porosity Model 对话框（图 16.78）（`#L67369`）。
2. 在对话框顶部 Name 填新模型名（`#L67375`）。
3. 在 `Gas-Side Pressure Drop` 下填 Theory Guide 式 6.2 与 6.3 所用的参数（`#L67377-#L67389`）：
   - Minimum Flow to Face Area Ratio（$\sigma$）；
   - Entrance Loss Coefficient（$K_c$）；
   - Exit Loss Coefficient（$K_e$）；
   - Gas-Side Surface Area（$A$）；
   - Minimum Cross Section Flow Area（$A_c$）；
   - Core Friction Coefficient（$a$）与 Core Friction Exponent（$b$）。
4. 点 `Change/Create` 把新模型加入数据库（`#L67391`）。

## 外部文件读入（`#L67395-#L67407`）

- 外部文件格式（`#L67399-#L67401`）：第一个条目是模型名（如 modelname）；其后是气体侧（主流侧）压降参数，顺序为：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $(\sigma\ K_c\ K_e\ A\ A_c\ a\ b)$ | 文件第2段 |
| **文字式** | $(\text{最小流量面速比}\ \text{入口损失系数}\ \text{出口损失系数}\ \text{气体侧表面积}\ \text{最小流通截面积}\ \text{芯体摩擦系数}\ \text{芯体摩擦指数})$ |  |

- 操作：Core Porosity Model 对话框点 `Read...` → 在 Select File 对话框指定 HXC Parameters File → OK；Fluent 读入参数并把新模型加入数据库（`#L67403-#L67407`）。

## 查看已有模型（`#L67409-#L67411`）

- 在 Core Porosity Model 对话框的 Database 下拉列表选择模型名，数据库中的参数值即显示在对话框中。

## 相关

- [[Fluent宏换热器-非分组模型设置流程]]
- [[Fluent宏换热器-辅助流体物性与工况输入]]
- [[Fluent宏换热器-限制条件]]
