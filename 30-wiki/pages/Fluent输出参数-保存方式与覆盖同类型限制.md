---
type: concept
title: Fluent输出参数-保存方式与覆盖同类型限制
question: Fluent 的 Save Output Parameter 对话框提供哪两种保存方式，Apply Report Settings to an Existing Output Parameter 会覆盖哪些已有输出参数？
description: 依据 §51.20.15，Save Output Parameter 用于保存特定输出参数以比较不同 case 的报告值；Create New Output Parameter 新建输出参数，Apply Report Settings to an Existing Output Parameter 把当前报告设置应用到既有输出参数，即覆盖同类型既有输出参数。
aliases: [Save Output Parameter, 输出参数保存, Create New Output Parameter, Apply Report Settings to an Existing Output Parameter]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.20 Reports Task Page
    lines: "#L157295-#L158356"
  - book: Ansys Fluent User's Guide
    section: §51.20.15 Save Output Parameter Dialog Box
    lines: "#L158327-#L158355"
related:
  - "[[Fluent输入输出参数-默认命名与删除后不复用规则]]"
  - "[[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]]"
  - "[[Fluent命名表达式的命名与使用约束]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent输出参数-41.3单值报告来源与保存管理]]"
supersedes: []
updated: 2026-12-31
---

# Fluent输出参数-保存方式与覆盖同类型限制

## 单点断言

Save Output Parameter 对话框用于保存特定输出参数，以便比较不同 case 的报告值（§51.20.15，`#L158327-#L158329`）；对话框提供两种保存方式（`#L158339-#L158355`）：**Create New Output Parameter** 新建一个输出参数（`#L158339-#L158341`）；**Apply Report Settings to an Existing Output Parameter** 把当前报告设置应用到既有输出参数，即**覆盖同类型的既有输出参数**（`#L158345-#L158347`）。

## 依据

- **目的**：保存特定输出参数，以便比较不同 case 的报告值（`#L158327-#L158329`）。
- **Create New Output Parameter**：新建输出参数（`#L158339-#L158341`）；新建时默认命名 `parameter-1…` 规则见 [[Fluent输入输出参数-默认命名与删除后不复用规则]]。
- **Apply Report Settings to an Existing Output Parameter**：把当前报告设置应用到已有输出参数，也就是覆盖同类型既有输出参数（`#L158345-#L158347`）。
- **对话框所属**：本页只覆盖 §51.20.15 的保存选项与覆盖口径（`#L158327-#L158355`）。

## 适用范围与边界

- 覆盖范围限定为**同类型**的既有输出参数（`#L158347`）；不要写成“覆盖任意既有输出参数”或“覆盖所有参数”。
- 新建与覆盖是二选一：想保留既有输出参数时选 Create New，想用当前报告设置更新同类输出参数时选 Apply 分支；原文本身没有给“推荐哪个”的默认建议，本页不附会。
- 输入参数的表达式限制（带单位常数、不得引用其他表达式）见 [[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]]，与输出参数保存方式分属不同页。
- 其他 Reports 对话框（Force Reports、Projected Surface Areas、Surface Integrals、Volume Integrals 等）为界面罗列，不在本页展开。

## 相关

- [[Fluent输入输出参数-默认命名与删除后不复用规则]]
- [[Fluent输入参数-表达式须为带单位常数且不得引用其他表达式]]
- [[Fluent命名表达式的命名与使用约束]]
- [[Fluent后处理报告与图形对象已知限制]]
- [[Fluent边界条件参数化设置流程-输入参数与Scheme-UDF挂接]]
- [[Ansys Fluent User's Guide]]
