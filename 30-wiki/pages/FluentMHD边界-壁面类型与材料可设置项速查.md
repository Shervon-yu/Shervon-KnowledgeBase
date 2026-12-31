---
type: concept
title: FluentMHD边界-壁面类型与材料可设置项速查
question: Fluent MHD 模型支持哪些壁面边界类型，电池区材料的电导率与磁导率能设成什么形式？
description: §33.2.1/§33.3.3.4：壁面分绝缘、导电、耦合与仅磁感应法的薄壁；电势法导电台用 Voltage 或 Current Density；电导率可常数、温度函数或 UDF，磁导率只能常数。
aliases: [MHD壁面边界, Insulating Wall MHD, Thin Wall Magnetic Induction, MHD电导率与磁导率]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.2.1 Solving Magnetic Induction and Electric Potential Equations
  lines: "#L101496-#L101496"
- book: Ansys Fluent User's Guide
  section: §33.3.3.4 Setting Up Boundary Conditions
  lines: "#L101716-#L101764"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD模块加载-有效case前提与绝对路径重载]]", "[[FluentMHD实现-UDF钩子与方程变量分工速查]]", "[[FluentMHD方法-磁感应与电势法的UDS标量速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD边界-壁面类型与材料可设置项速查

## 查询对象与口径

本页按 **MHD Model 对话框的 Boundary Condition 标签**查壁面类型与材料可设置项。所有 MHD 模型使用的边界条件必须在该标签内设置；**不支持 parameters、expressions 等任何形式的自定义边界条件**（§33.3.3.4 #L101722）。

## 键值表：壁面类型

| 键（壁面类型） | 含义/指定方式 | 条件与注意 | 出处 |
|:---|:---|:---|:---|
| **Insulating Wall（绝缘壁）** | 没有电流穿过边界的壁面 | 四类外壁之一 | #L101748 |
| **Conducting Wall（导电壁）** | 理想导体壁面 | 可选壁材料并修改物性；若用 Electric Potential 方法，须在边界指定 **Voltage** 或 **Current Density** | #L101750、#L101756、#L101758 |
| **Coupled Wall（耦合壁）** | 用于 MHD 方程也参与求解的 solid/solid 或 solid/fluid 区域之间 | 内壁（流体/固体或固体/固体）施加耦合边界条件 | #L101752、#L101496 |
| **Thin Wall（薄壁）** | 有限电导率的外壁；假定沿壁面法向作一维磁场或电势扩散 | **仅 Magnetic Induction 方法可用**；须指定壁材料及 **wall thickness** | #L101754、#L101756、#L101496 |

## 键值表：材料与物性

| 键/可设置项 | 可选值或约束 | 说明 | 出处 |
|:---|:---|:---|:---|
| Cell zone 的 Material Name | 仅可从一般 Fluent case 设置中已加入的材料选择 | 对 cell zone，MHD 边界标签中只能改其关联材料并修改物性 | #L101724、#L101732 |
| Electrical conductivity（电导率） | 常数；温度函数（piecewise-linear、piecewise-polynomial、polynomial）；或用户自定义函数 UDF | 在 Edit Material 对话框中设置 | #L101732 |
| Magnetic permeability（磁导率） | **仅常数** | 强磁场可使常磁导率假设失效（见模型限制页） | #L101732 |

## 例外与注意

- 导电台与薄膜壁可选 Material Name，并通过 Edit Material 修改材料属性；薄膜壁还必须输入厚度（#L101756）。
- 单元格区只允许改材料与物性；MHD 边界条件不能借助表达式或参数自定义（#L101722、#L101724）。
- 电势法下导电壁的指定量是边界上的 Voltage 或 Current Density；磁感应法下薄壁是唯一需要壁厚输入的类型（#L101754-#L101758）。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD模块加载-有效case前提与绝对路径重载]]
- [[FluentMHD实现-UDF钩子与方程变量分工速查]]
- [[FluentMHD方法-磁感应与电势法的UDS标量速查]]
- [[Ansys Fluent User's Guide]]
