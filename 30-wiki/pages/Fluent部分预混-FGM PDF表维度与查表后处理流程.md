---
type: concept
title: Fluent部分预混-FGM PDF表维度与查表后处理流程
question: FGM 的 PDF 查表是几维、各有哪几个自变量，怎样在 PDF Table 对话框中用 2D 曲线或 3D 曲面检查查表，非绝热表的焓切片默认停在哪一层？
description: FGM 绝热表为 4 维（平均混合物分数、平均反应进度变量、混合物分数方差、进度变量方差），非绝热加焓为第 5 维；在 PDF Table 对话框固定 2 个自变量得 3D 曲面、固定 3 个得 2D 曲线；非绝热表默认固定绝热焓切片，低于为热损失、高于为热增益。
aliases: [FGM PDF table dimensions, PDF Table dialog FGM, adiabatic slice, 4-dimensional PDF table, 5-dimensional PDF table]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.4.1
    lines: "#L74898-#L74940"
related: ["[[Fluent部分预混-FGM查表参数与物种上限速查]]", "[[Fluent部分预混-FGM标量输运选择与后处理求解流程]]", "[[FluentPDF查表-表参数与完全制表流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-FGM PDF表维度与查表后处理流程

> 覆盖：§20.3.2.4.1 Postprocessing the Look-Up Tables with Flamelet Generated Manifolds（#L74898-#L74940，含图 20.44 #L74908、图 20.45 #L74932）

## 结论（单点断言）

FGM 的 PDF 查表在**绝热**时是 **4 维**：独立自变量为平均混合物分数、平均反应进度变量、混合物分数方差、进度变量方差；**非绝热**时增加**焓**为第 5 个自变量。查表可用 2D 曲线与 3D 曲面后处理检查：固定两个或更多自变量，即可把高维表降为 3D 曲面或 2D 曲线（#L74900-#L74938）。

## 维数对照

| 情形 | 维数 | 独立自变量 | 依据 |
|:---|:---|:---|:---|
| 绝热 FGM | **4 维** | Mean mixture fraction；Mean reaction progress variable；Mixture fraction variance；Progress variable variance | #L74900 |
| 非绝热 FGM | **5 维** | 以上 4 个 + **Enthalpy（焓）** | #L74900、#L74936 |

## 操作流程（图 20.44 绝热、图 20.45 非绝热）

1. 打开 **PDF Table** 后处理对话框（同 §20.1.7.4 Postprocessing the Look-Up Table Data 的入口）#L74902。
2. **3D 曲面**：
   - 在 **Volume Parameters** 下选择一个要固定的离散自变量，用 **Index**（切片编号）或 **Value** 固定它 #L74914。
   - 在 **Surface Parameters** 下用同样方式选择并固定第二个离散自变量 #L74916。
   - 点 **Plot**：得到所选 Plot Variable 对剩下两个未固定自变量的 3D 曲面 #L74918。
3. **3D 曲面上的 2D 曲线**：
   - 按上两步在 Volume Parameters 与 Surface Parameters 固定两个自变量 #L74922。
   - 在 **Curve Parameters** 组选 **X-Axis Function**（曲线变量），并在 **Constant Value of Independent Parameter** 组固定最后一个剩余的离散自变量 #L74924。
   - 点 **Plot**：得到所选 Plot Variable 对剩下那个未固定自变量的 2D 曲线 #L74928。
4. **非绝热表（焓为第 5 个自变量，以焓层级 enthalpy levels 表示）**：
   - 默认焓层级固定在**绝热层**，界面显示 **Enthalpy Slice, Adiabatic = slice number** 标签（图 20.45）#L74936。
   - 焓切片编号**低于绝热切片编号 = 热损失（heat loss）**；**高于绝热切片编号 = 焓增益（enthalpy gain）** #L74936。
   - 之后按绝热表的步骤显示 3D 曲面或 2D 曲线 #L74938。

## 使用要点与边界

- 只有固定足够多的自变量才能画低维图：4 维表要显示 3D 曲面需固定 1 个（Volume）+1 个（Surface）共 2 个，剩 2 个作坐标轴；2D 曲线再固定 1 个作曲线自变量并固定最后 1 个，共固定 3/4 #L74914-#L74928。
- 非绝热表若不改焓层级，展示的是绝热层数据；要检查热损失侧需选低于 adiabatic slice 的编号，热增益选高于它的编号 #L74936。
- 本页是**后处理查表检查**而非计算 PDF 表；计算表在 Table 页点 Calculate PDF Table（§20.3.2.4 参数页）#L74896、#L74902。
- 表维数越高曲线切面越多；若查看结果可疑，应先查小火焰/表格分辨率与边界设定，再重算表。

## 相关

- [[Fluent部分预混-FGM查表参数与物种上限速查]]
- [[Fluent部分预混-FGM标量输运选择与后处理求解流程]]
- [[FluentPDF查表-表参数与完全制表流程]]
