---
type: concept
title: Fluent表达式运算与函数速查
question: Fluent 表达式 Table 5.1 按类别列出哪些运算符、函数与归约函数，各有哪些参数与返回值要点？
description: 依据 §5.1 表5.1：按运算符、条件、通量、双曲、数学、归约、三角、向量八类列出 Fluent 表达式支持的函数名、参数形式与返回值。
aliases: [Table 5.1 Expression Functions, Expression Operators, Fluent表达式函数表]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.1 Table 5.1
    lines: "#L34391-#L34545"
related: ["[[Fluent表达式语法与单位校验]]", "[[Fluent表达式中的归约函数与加权规则]]", "[[Fluent表达式的变量与常数速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表达式运算与函数速查

## 查询对象与口径

- 对象：Table 5.1 的运算符/函数及 §5.1.1.3 正文给出的参数/语义；单位与表达式语法校验见 [[Fluent表达式语法与单位校验]]。
- 表中函数名按原文大小写；`[...]` 表示可选参数。

## 键值表

| 类别 | 函数/运算符（原文拼写） | 参数与要点 |
|:---|:---|:---|
| Operators | `+ - * / ** ^ > >= < <= == !=` | `**` 与 `^` 都表示乘方 |
| Conditional | `AND`、`IF`、`NOT`、`OR`、`XOR` | `IF(cond,a,b)` 的 a/b 类型与量纲须相同；AND/OR 可接收布尔场 |
| Flux | `FilmHeatTransferRate`、`FilmMassFlowRate`、`HeatTransferRate`、`MassFlow`、`RadiationHeatTransferRate`、`SensibleHeatTransferRate` | 可带 `[location,…]` 与 `phase=<phase>`；只在边界与 face zone 求值，不能用于 plane/isosurface 等后处理面 |
| Hyperbolic | `acosh`、`asinh`、`atanh`、`cosh`、`sinh`、`tanh` | 双曲函数 |
| Mathematical | `abs`、`besselJ(n,expr)`、`besselY(n,expr)`、`ceil`、`exp`、`floor`、`gradient`、`log`、`log10`、`max`、`min`、`mod`、`normalize`、`round`、`sqrt`、`step`、`trunc` | `besselJ/Y` 的 n 必须是 double 常量；`gradient` 可能不匹配求解器梯度；`normalize(expr,[loc…])` 按指定位置最大值缩放；`step(expr)` 要求无量纲实数，<0→0、=0→0.5、>0→1 |
| Reduction | `Area`、`AreaAve`、`AreaInt`、`Average`、`Centroid`、`Count`、`CountIf`、`Force`、`MassAve`、`MassFlowAve`、`MassFlowAveAbs`、`MassFlowInt`、`MassInt`、`Maximum`、`Minimum`、`Moment`、`PressureForce`、`Sum`、`SumIf`、`ViscousForce`、`Volume`、`VolumeAve`、`VolumeInt` | 权重与等价写法见 [[Fluent表达式中的归约函数与加权规则]] |
| Trigonometric | `acos`、`asin`、`atan`、`atan2`、`cos`、`sin`、`tan` | 三角函数 |
| Vector | `cross`、`dot`、`unitVector`、`<vector>.dir`、`vector` | `vector(X,Y,Z)` 三分量须同单位；`vector(X,Y,Z,unit)` 由常量构造；`.dir`=向量除以模；`cross/dot` 见下 |

## 向量函数语义

- `cross(<expr>, location)` 例：`cross(Force([...]), Centroid([...])).mag`；`dot(<vector1>,<vector2>)` 点积；`<vector>.dir` 为该向量除以 `.mag`（`#L34535-#L34545`）。
- `vector(Xexpr,Yexpr,Zexpr)` 可由三个标量场/单值表达式构造，如 `vector(-y, x, 0[m])`；三分量须同单位。
- `vector(X,Y,Z,unit)` 如 `vector(0.4, 0.5, 0.2, 'cm')`；`unitVector(X,Y,Z)` 由常量构造单位向量。

## 未定项

- 原文表格是完整符号清单；此页只列函数名与正文明确给出的语义，未逐项展开每个数学函数的定义域/特殊值。归约函数权重细节见专页。

## 相关

- [[Fluent表达式语法与单位校验]]
- [[Fluent表达式中的归约函数与加权规则]]
- [[Ansys Fluent User's Guide]]
