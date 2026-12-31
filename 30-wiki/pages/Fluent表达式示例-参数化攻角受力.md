---
type: concept
title: Fluent表达式示例-参数化攻角受力
question: 如何在参数化攻角受力示例中查读来流方向、总力、力矩、升力与阻力各命名表达式的定义及输入/输出参数标记？
description: 依据用户指南 §5.4.4：AOA=5[deg] 设为输入参数，flowDir=vector(cos(AOA),sin(AOA),0.0)，用 Force(['wall-top','wall-bottom']) 与 Moment 求总力、力矩，再以 dot/vector 分解升力、阻力并作输出参数。
aliases: [Computing Forces with Parameterized Angle of Attack, AOA, flowDir, liftForce, dragForce]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §5.4.4
    lines: "#L35199-#L35309"
related: ["[[Fluent表达式语法与单位校验]]", "[[Fluent表达式的变量来源与引用语法]]", "[[Fluent表达式示例-受控出口温度]]", "[[Fluent表达式示例-抛物线入口与时变入口]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表达式示例-参数化攻角受力

## 查询对象与口径

- 对象：§5.4.4 在翼型绕流中把攻角 AOA 设为输入参数，用表达式计算总力、力矩、升力与阻力作为输出参数，并可纳入表达式报告定义监控收敛（`#L35199-#L35209`）。
- 约定：`AOA` 以 `[deg]` 给定，`flowDir` 是单位来流方向向量；`Force(['wall-top','wall-bottom'])` 返回壁面合力向量。

## 表达式键值表

| 名称 | 定义/作用（原文式口径） | 参数角色/说明 |
|:---|:---|:---|
| `AOA` | `5 [deg]` | 设为**输入参数**，供参数化研究扫描 |
| `flowDir` | `vector(cos(AOA), sin(AOA), 0.0)` | 来流方向；三分量无量纲，故 `vector` 由常量构造 |
| `totalForce` | `Force(['wall-top','wall-bottom'])` | 两翼面总气动力向量 |
| `moment` | `Moment(...)`（以某参考点为矩心，位置见原文） | 总力矩向量输出参数 |
| `liftForce` | `dot(totalForce, vector(-sin(AOA), cos(AOA), 0.0))` | 总力在垂直来流方向上的投影（升力） |
| `dragForce` | `dot(totalForce, flowDir)` | 总力在来流方向上的投影（阻力） |

> 原文各表达式的逐字符定义、矩心位置和更多中间量见 `#L35203-#L35307`；本表给查读入口，不臆造缺失字符。

## 操作查用要点

1. 在 Setup → Named Expressions 新建 `AOA`，勾 Use as Input Parameter；在其表达式字段勾 Use as Output Parameter 的为 `liftForce`、`dragForce`、`moment` 等观测量。
2. 依赖关系须无环：`flowDir` 依赖 `AOA`，分量表达式依赖 `totalForce`/`flowDir`；可在 Used In 列查看引用关系。
3. 若要监控收敛，可将输出参数纳入表达式报告定义；注意引用报表定义始终取瞬时值。
4. 若 `AOA` 扫描改变，来流方向及升/阻力随之更新；三角函数需角度单位一致（`AOA` 已带 `deg`）。

## 边界

- 原文部分公式的数学排版/图像在 OCR 中不完整，本页对未能逐字符确认处只给结构与作用，逐字定义以 `#L35203-#L35307` 为准；confidence 标 medium 原因即此。
- 运算函数语义见 [[Fluent表达式运算与函数速查]]；输入/输出参数约束见 [[Fluent命名表达式的命名与使用约束]]。

## 相关

- [[Fluent表达式语法与单位校验]]
- [[Fluent表达式示例-抛物线入口与时变入口]]
- [[Ansys Fluent User's Guide]]
