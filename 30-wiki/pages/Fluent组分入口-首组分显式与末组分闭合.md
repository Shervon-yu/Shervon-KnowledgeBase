---
type: concept
title: Fluent组分入口-首组分显式与末组分闭合
question: Fluent 组分入口边界中需要为几个物种显式输入质量分数，最后一种物种的质量分数如何确定？
description: 依据 §19.1.3，组分入口只需为物种列表第一个物种显式输入质量分数，最后一个（bulk）物种的质量分数由 1 减去其余已指定质量分数之和得到；壁面组分默认零梯度。
aliases: [species inlet mass fraction first species, last species mass fraction 1 minus sum, Fluent species boundary]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70349-#L70367"
related: ["[[Fluent组分顺序-最后组分不求解输运方程]]", "[[Fluent组分增删-边界与求解设置重置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent组分入口-首组分显式与末组分闭合

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

组分边界中只需为物种列表的**第一个物种显式输入质量分数**；**最后一个（bulk）物种的质量分数 = 1 − 其余已指定物种质量分数之和**（`#L70349-#L70367`）。

## 依据

- 入口边界需输入各物种质量分数；压力出口的回流物种质量分数与壁面默认零梯度另行列出（`#L70349-#L70367`）。
- 手册指出只能显式给定列表中首物种的 mass fraction，余下组分由 Fluent 计算，最后的 bulk species 通过 1 减去已指定质量分数之和得到（`#L70359-#L70367`）。

## 边界

- 该闭合关系对应入口物种质量分数输入；不要把“只输首物种”误读为无需检查其他已指定物种。
- 与末位物种不求解方程的区别：此处是边界条件质量分数闭合，那里是控制方程集合。

## 相关

- [[Fluent组分顺序-最后组分不求解输运方程]]：bulk 物种在求解中的角色。
- [[Fluent组分增删-边界与求解设置重置]]：增删物种会使这些边界设置重置。
- [[Ansys Fluent User's Guide]]：原书来源。
