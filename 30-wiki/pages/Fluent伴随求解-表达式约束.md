---
type: concept
title: Fluent伴随求解-表达式约束
question: 用表达式定义伴随观测量时哪些函数与写法被禁止、为什么要避免不连续函数、角度为何要除以 1[rad]？
description: 依据用户指南 §48.2.2，说明 Expressions 观测量不得含 Flux functions、Report Definitions、gradient、normalize，须避免 floor/min/max 等不连续函数，三角角度须除以 1[rad]，标量单值表达式不能与矢量表达式直接组合。
aliases: [adjoint expression constraints, observable expression, 伴随表达式约束]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.2
    lines: "#L129364-#L129404"
related: ["[[Fluent伴随求解-观测量定义与表达式约束]]", "[[Fluent伴随求解-一次只选一个观测量与灵敏度符号]]", "[[Fluent伴随求解-观测导数后处理与场变量]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-表达式约束

> 覆盖：《Ansys Fluent User's Guide》§48.2.2（`#L129364-#L129404`）。

## 单点断言

用于伴随观测量的表达式必须是**对流动变量可微、且只含支持的变量与运算**的形式：不得含 Flux functions、Report Definitions、数学函数 gradient 与 normalize；应避免 floor、min、max 等不连续函数（导数无效，可能污染灵敏度），改用 softmax 等可微形式；三角函数的角度必须除以 `1[rad]`（如 `sin(aoa/1[rad])`）；标量单值表达式不能与矢量表达式直接组合（原文示例 `Average(Velocity.x,['wall'],Weight=None)*Force(['wall'])` 被提示改用矢量分量）（`#L129364-#L129404`）。

## 依据

- 单值表达式（返回一个标量）可直接作为观测量；场表达式可用于面积分/体积分；单值表达式与场表达式可在二元运算中混用（如带压力量与体积平均场的组合）（`#L129364-#L129390`）。
- 观测量单位随表达式返回量；所用变量如为场变量，必须与积分或二元运算的类型匹配（`#L129364-#L129388`）。
- 当表达式含所有变量均不支持的项时，初始化/求值会打印警告：`Warning: the adjoint observable does not support the expression: DensityAll.`（`#L129400-#L129404`）。
- 可用变量类别见 [[Fluent伴随求解-观测量定义与表达式约束]]；观测量类型与输入见同页键值表。

## 适用范围与边界

- 本页只约束表达式写法；观测量能否使用还受 [[Fluent伴随求解-模型适用范围]] 与 [[Fluent伴随求解-一致性检查-Warning与Error]] 约束。
- 一次伴随计算只使用高亮的一个观测量，Sensitivity Orientation 口径见 [[Fluent伴随求解-一次只选一个观测量与灵敏度符号]]。

## 相关

- [[Fluent伴随求解-观测量定义与表达式约束]]：类型、输入与变量类别清单。
- [[Fluent伴随求解-一次只选一个观测量与灵敏度符号]]：观测量选择与符号方向。
- [[Fluent伴随求解-观测导数后处理与场变量]]：灵敏度场变量的含义。
- [[Fluent伴随求解-一致性检查-Warning与Error]]：表达式不支持时的警告与处理。
