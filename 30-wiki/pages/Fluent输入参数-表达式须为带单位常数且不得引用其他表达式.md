---
type: concept
title: Fluent输入参数-表达式须为带单位常数且不得引用其他表达式
question: Fluent 输入参数（input parameter）的表达式在定义上有什么限制，能否引用另一个表达式？
description: 依据 §51.20.14，输入参数表达式必须直接定义为带适当单位的常数值，不得引用另一个表达式；对话框 Name 显示表达式名，Definition 为当前值，Used In 指示被哪个单元区或边界使用且仅在创建输入参数后显示。
aliases: [Fluent输入参数表达式限制, input parameter expression, 输入参数常数单位, Parameter Expression Dialog Box]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.20 Reports Task Page
    lines: "#L157295-#L158356"
  - book: Ansys Fluent User's Guide
    section: §51.20.14 Parameter Expression Dialog Box
    lines: "#L158295-#L158326"
related:
  - "[[Fluent输入输出参数-默认命名与删除后不复用规则]]"
  - "[[Fluent输出参数-保存方式与覆盖同类型限制]]"
  - "[[Fluent命名表达式的命名与使用约束]]"
  - "[[Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接]]"
  - "[[Fluent求解控制与瞬态设置已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent输入参数-表达式须为带单位常数且不得引用其他表达式

## 单点断言

输入参数（input parameter）的表达式**必须直接定义为带适当单位的常数（constant value with appropriate units）**，并且**不得引用另一个表达式（cannot reference another expression）**（§51.20.14，`#L158321`）。

## 依据

- **定义限制一**：输入参数表达式必须直接定义为带适当单位的常数值（`#L158321`）。
- **定义限制二**：该表达式不得引用另一个表达式（`#L158321`）。
- **对话框字段口径**（§51.20.14 Parameter Expression 对话框）：
  - **Name**：显示输入参数表达式名（`#L158303-#L158317`）。
  - **Definition**：当前值（`#L158303-#L158317`）。
  - **Used In**：指示当前被哪个单元区或边界使用；该字段仅在输入参数创建之后显示（`#L158315-#L158317`）。

## 适用范围与边界

- 限制针对**输入参数**的表达式；输出参数（output parameter）的保存与覆盖规则不同，见 [[Fluent输出参数-保存方式与覆盖同类型限制]]。
- “带适当单位”是原文限定：不能只写无量纲数值而省略该量所需的单位。
- “不得引用另一个表达式”为原文直接否定；本页不扩展推断其内部实现，也不讨论普通命名表达式（命名表达式另有其规则，见 [[Fluent命名表达式的命名与使用约束]]）。
- 默认命名 `parameter-1` 等及删除后不复用规则见 [[Fluent输入输出参数-默认命名与删除后不复用规则]]；输入参数如何挂接到边界条件见 [[Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接]]。

## 相关

- [[Fluent输入输出参数-默认命名与删除后不复用规则]]
- [[Fluent输出参数-保存方式与覆盖同类型限制]]
- [[Fluent命名表达式的命名与使用约束]]
- [[Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Ansys Fluent User's Guide]]
