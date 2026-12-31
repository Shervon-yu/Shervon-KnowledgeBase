---
type: concept
title: Fluent输入输出参数-默认命名与删除后不复用规则
question: Fluent 新建输入参数/输出参数时默认名称如何编号，删除已有默认参数后新参数会复用旧名吗？
description: 依据 §51.20.14 与 §51.20.15，新输入/输出参数自动获得 parameter-1、parameter-2、parameter-3… 形式的通用默认名；删除某个参数后其默认名不复用，例有 1/2/3 时删 2 后新建得 parameter-4，不回填 2。
aliases: [Fluent输入输出参数命名与输入参数表达式限制, Fluent输入参数默认命名, 输出参数默认命名, parameter-1, parameter-4, 参数默认名不复用]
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
  - book: Ansys Fluent User's Guide
    section: §51.20.15 Save Output Parameter Dialog Box
    lines: "#L158327-#L158355"
related:
  - "[[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]]"
  - "[[Fluent输出参数-保存方式与覆盖同类型限制]]"
  - "[[Fluent命名表达式的命名与使用约束]]"
  - "[[Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent求解控制与瞬态设置已知限制]]"
  - "[[Fluent参数化与自定义任务页-右键分支入口速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent输入输出参数-默认命名与删除后不复用规则

## 单点断言

新建输入参数或输出参数时，Fluent 自动赋予通用默认名 **parameter-1、parameter-2、parameter-3…**；**删除某个参数后，它的默认名不会被复用**：例如已有 parameter-1、parameter-2、parameter-3，删掉 parameter-2 后再新建，得到的是 **parameter-4**，不会回填 2（§51.20.14，`#L158325`；§51.20.15，`#L158355`）。

## 依据

- **默认命名序列**：原文写明新输入/输出参数获得通用默认名 `parameter-1, parameter-2, parameter-3, ...`（`#L158355`）；§51.20.14 以 `parameter_1` 形式记述同一序列（`#L158325`）。
- **删除后不复用**：删除某个参数后，其默认名不会被复用（`#L158325`、`#L158355`）。
- **编号示例**：已有 `parameter-1`、`parameter-2`、`parameter-3`，删除 `parameter-2` 后新建参数得到 `parameter-4`（`#L158355`；§51.20.14 同例 `#L158325`）。
- **适用范围**：该命名规则在 §51.20.14（输入参数表达式对话框）与 §51.20.15（输出参数保存对话框）两处都写明，故同时适用于输入参数与输出参数（`#L158325`、`#L158355`）。

## 适用范围与边界

- 本页只断言**默认名**的编号顺延规则；用户自行改写参数名不在此规则内。
- **分隔符抄录差异**：§51.20.15 写作连字符 `parameter-1`（`#L158355`），§51.20.14 原文 OCR 作下划线 `parameter_1`（`#L158325`）；两处分别照录，界面实际显示以软件为准，属待核项。
- 输入参数的表达式限制见 [[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]]；输出参数保存方式与覆盖范围见 [[Fluent输出参数-保存方式与覆盖同类型限制]]。
- 本页不涉及命名表达式的命名规则（另见 [[Fluent命名表达式的命名与使用约束]]），也不列 Reports 各对话框界面项。

## 相关

- [[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]]
- [[Fluent输出参数-保存方式与覆盖同类型限制]]
- [[Fluent命名表达式的命名与使用约束]]
- [[Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接]]
- [[Fluent后处理报告与图形对象已知限制]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Fluent参数化与自定义任务页-右键分支入口速查]]
- [[Ansys Fluent User's Guide]]
