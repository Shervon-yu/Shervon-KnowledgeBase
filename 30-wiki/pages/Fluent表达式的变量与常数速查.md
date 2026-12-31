---
type: concept
title: Fluent表达式的变量与常数速查
question: Fluent 表达式可直接引用哪些场变量、求解变量、科学常数、变量别名与 Profile，各名称、取值与上下文语法是什么？
description: 依据用户指南 §5.2：表达式来源包括可用后处理场变量（带上下文写法 Variable(context="值")）、Time/Timestep/DeltaTime/Iteration、Table 5.3 科学常数、Table 5.4 别名（x/y/z、u/v/w、t/dt、T/P、mf、Amag、vol、mass）及 profile() 语法；径向 profile 不支持。
aliases: [Expression Sources, Table 5.2 Solution Variables, Table 5.3 Scientific Constants, Table 5.4 Variable Aliases, profile expression]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.2
    lines: "#L34561-#L34672"
related: ["[[Fluent表达式的变量来源与引用语法]]", "[[Fluent表达式语法与单位校验]]", "[[Fluent表达式运算与函数速查]]", "[[Fluent表达式中的归约函数与加权规则]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表达式的变量与常数速查

## 查询范围

§5.2 规定表达式来源（Expression Sources）分五类：Field Variables、Solution Variables、Scientific Constants、Aliases、Profiles（`#L34561-#L34573`）。本页只做名称—含义—取值速查；如何把变量写入表达式见 [[Fluent表达式的变量来源与引用语法]]。

## 场变量（§5.2.1）

- 表达式中可用的是 Fluent 后处理场变量的一个子集；完整清单在 Appendix: Supported Field Variables（书内 p.1078）（`#L34575-#L34577`）。
- 有些变量需要上下文，写法为 `Variable(context="<context value>")`，例：`MassFraction(species="co2")`（`#L34581`）。
- 多相模拟必须指定相上下文，例：`MassFraction(species="co2", phase="air")`（`#L34583`）。
- 变量所需的上下文在附录 Supported Field Variables 的 `Variables (type/context)` 列给出（`#L34585`）。

## 求解变量（Table 5.2，`#L34591-#L34604`）

| 变量 | 含义与取值规则 |
|:---|:---|
| `Time` | 当前时间；稳态下为 0，除非算例曾瞬态运行后切稳态，此时取瞬态最后时间 |
| `Timestep` | 当前时间步编号；稳态下为 0，除非瞬态运行后切稳态，此时取瞬态最后时间步编号 |
| `DeltaTime` | 当前时间步长；稳态下为 0，除非瞬态运行后切稳态，此时取瞬态最后时间步长 |
| `Iteration` | 全局迭代计数 |

## 科学常数（Table 5.3，`#L34608-#L34623`）

| 变量 | 含义 | 原文取值 |
|:---|:---|:---|
| `PI` | 圆周率 | 3.14159265358979323846 |
| `e` | 自然对数底 | 2.71828182845904523536 |
| `R` | 气体常数 | 8.314472 [J K^-1 mol^-1] |
| `avogadro` | 阿伏伽德罗数 | 6.02214199e23 [mol^-1] |
| `boltzmann` | 玻尔兹曼常数 | 1.3806503 [J K^-1]（原文如此，数量级疑为 OCR 缺漏，待核） |
| `clight` | 光速 | 2.99792458e8 [m s^-1] |
| `echarge` | 电子电荷 | 1.60217653e-19 [A s] |
| `g` | 重力加速度 | 9.8066502 [m s^-2] |
| `planck` | 普朗克常数 | 6.62606876e-34 [J s] |
| `stephan` | Stefan–Boltzmann 常数（原文拼写 stephan） | 5.670400e-08 [W m^-2 K^-2]（原文如此，K 指数疑为 OCR 缺漏，待核） |
| `mupermo` | 磁导率 | `4.0*PI*1.0e-7` [N A^-2] |
| `epspermo` | 电常数 | `1./(clight*clight*mupermo)` |

## 别名（Table 5.4，`#L34627-#L34649`）

| 别名 | 对应变量 | 别名 | 对应变量 |
|:---|:---|:---|:---|
| `x` | `Position.x` | `T` | `StaticTemperature` |
| `y` | `Position.y` | `P` | `StaticPressure` |
| `z` | `Position.z` | `mf` | `MassFraction` |
| `u` | `Velocity.x` | `Amag` | `FaceAreaMagnitude` |
| `v` | `Velocity.y` | `vol` | `CellVolume` |
| `w` | `Velocity.z` | `mass` | `CellVolume*Density` |
| `t` | `Time`（稳态为 0；瞬态后切稳态取瞬态最后时间） | `dt` | `DeltaTime`（稳态为 0；瞬态后切稳态取瞬态最后值） |
| `iter` | 全局迭代计数 |  |  |

## Profile 语法（§5.2.5，`#L34653-#L34671`）

- 用途：在表达式中指定边界/cell zone 条件、后处理与归约运算（`#L34655`）。
- 数据形态：表格数据，通常含 X、Y、Z（空间 profile）或 Time（瞬态 profile）列，另加一个或多个因变量列（`#L34655`）。
- 限制：**径向 profile 在表达式中不支持**（`#L34659`）。
- 前置：使用前必须先载入一个或多个 profile（见 Reading and Writing Profile Files，p.964）（`#L34661`）。
- 语法：`profile('<profile-name>', '<field-name>', frame='<reference-frame-name>')`；`frame` 仅用于空间 profile；指定 frame 时 profile 坐标视为该 frame 的坐标并在插值前转换到全局坐标（`frame='global'` 不转换）（`#L34663`）。
- 定义后可在所需边界条件或 cell zone 条件字段中选用该 profile 表达式（`#L34665`）。原文 Figure 5.1 为 Example Profile Expression 的界面截图（`#L34669`），本页不引截图。

## 相关

- [[Fluent表达式的变量来源与引用语法]]
- [[Fluent表达式语法与单位校验]]
- [[Fluent表达式运算与函数速查]]
- [[Fluent表达式中的归约函数与加权规则]]
- [[Ansys Fluent User's Guide]]
