---
type: concept
title: Fluent表达式示例-抛物线入口与时变入口
question: 如何查读 Fluent 抛物线入口与时变入口示例中的半径表达式、速度表达式和时变系数定义？
description: 依据用户指南 §5.4.1–§5.4.2：圆管沿 Y 轴、截面 XZ，u_max=0.2 m/s；Radius=sqrt(Area(["in"])/PI)，radius=sqrt(x^2+z^2)，uprofile=umax*(1-(radius/Radius)^2)；时变版再乘 (sin(omega*Time)*0.1+1)，omega=2*PI/(10 s)。
aliases: [Parabolic Inflow Profile, Time-Varied Parabolic Inflow, uprofile, uprofile_transient]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.4.1–§5.4.2
    lines: "#L35015-#L35131"
related: ["[[Fluent表达式语法与单位校验]]", "[[Fluent命名表达式的命名与使用约束]]", "[[Fluent表达式示例-受控出口温度]]", "[[Fluent表达式示例-参数化攻角受力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表达式示例-抛物线入口与时变入口

## 查询对象与口径

- 对象：§5.4.1 圆管抛物线入口与 §5.4.2 在其上叠加周期 10 s 正弦脉动的时变入口；圆管轴线沿 +Y，入口截面位于 XZ 平面（`#L35015-#L35021`）。
- 位置别名 `x`、`y`、`z` 为 `Position.x/y/z`；`Time` 为解变量；入口面命名为 `"in"`。

## 表达式键值表

| 名称 | 定义（按原文口径） | 说明 |
|:---|:---|:---|
| `umax` | `0.2 [m/s]` | 抛物线中心线最大速度 |
| `Radius` | `sqrt(Area(["in"])/PI)` | 由入口面积反算圆管半径；需 `Area` 归约与 `PI` 常数 |
| `radius` | `sqrt(x^2 + z^2)` | 截面上到管轴的距离（管轴沿 Y） |
| `uprofile` | `umax*(1 - (radius/Radius)^2)` | 稳态抛物线速度剖面，赋给入口 ax-velocity 或速度大小（沿 +Y） |
| `omega` | `2*PI/(10 [s])` | 周期 10 s 对应角频率 |
| `uprofile_transient` | `uprofile*(sin(omega*Time)*0.1 + 1)` | 叠加 ±10% 正弦脉动；`Time` 瞬态取当前时间 |

## 查用要点

- 上表函数 `sqrt`、`sin`、归约 `Area`、常数 `PI` 均在表达式语言内合法；`TIME` 按原文拼写为 `Time`（`#L35033-#L35129`）。
- 稳态算例 `Time` 恒为 0（除非曾瞬态运行），故时变式只在瞬态有意义；详见 [[Fluent表达式的变量来源与引用语法]]。
- 赋给边界：在速度入口对应字段下拉选 expression 或输入命名表达式名；确保整个式子最终量纲为速度（`[m/s]`）。

## 边界

- 原文图为入口速度剖面对话框/云图截图（图 5.9、5.10），不引用；本页只给表达式查读口径，不替代实际边界条件设置。

## 相关

- [[Fluent表达式语法与单位校验]]
- [[Fluent表达式示例-受控出口温度]]
- [[Fluent表达式示例-参数化攻角受力]]
- [[Ansys Fluent User's Guide]]
