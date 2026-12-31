---
type: concept
title: Fluent命名表达式的命名与使用约束
question: Fluent 命名表达式的命名、引用对象、输入/输出参数标记、删除限制及表达式管理器操作各有哪些约束？
description: 依据用户指南 §5.3：命名须字母开头、唯一且不得含连字符或与函数/常量重名；输入参数仅限常量值表达式；引用报表定义始终取瞬时值且 Average Over 须为 1；在用表达式不可删；并给表达式管理器与管理入口速查。
aliases: [Named Expressions, expression naming, expression input parameter, expression manager]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.3
    lines: "#L34673-#L35002"
related: ["[[Fluent表达式语法与单位校验]]", "[[Fluent表达式的变量来源与引用语法]]", "[[Fluent表达式用于后处理与统计的准入条件]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent命名表达式的命名与使用约束

## 查询对象与口径

- 对象：命名表达式的命名/引用/参数/删除/管理约束及直接应用位置（§5.3）。命名表达式保存为输入参数的函数，可多处复用；与“直接输入字段的表达式”区分（`#L34675`）。

## 约束与操作速查

| 主题 | 键值/要求 | 出处 |
|:---|:---|:---|
| 名称格式 | 字母开头，可含数字/下划线；不得含连字符 `-`（语言自动转 `_` 易与报表定义名冲突） | `#L34821-#L34827` |
| 唯一性 | 不得与其他命名表达式、报表定义、表达式常量/变量同名（如 `PI`、`avogadro`、`T`、`vol`、`mass`）；避免与函数同名（`exp`、`abs`） | `#L34825-#L34827` |
| 禁用 `-` 例 | 报表 `surface-temperature-1` 与表达式 `surface_temperature_1` 冲突 | `#L34827` |
| 输入参数 | 仅常量值表达式可勾 `Use as Input Parameter` | `#L34841-#L34845` |
| 输出参数 | `Use as Output Parameter` 可选 | `#L34847` |
| 刷新当前值 | `Refresh Current Value` 只对单值表达式可用（如 `Average(StaticPressure,["inlet_1"])`），场表达式不可用（如 `2*AbsolutePressure`） | `#L34853-#L34857` |
| 花括号引用 | `{名称}` 给定报表定义/cell register；会关闭自动补全并须提供 display name | `#L34835-#L34837` |
| 引用报表定义 | 始终取瞬时值；若该报表启用 Per Surface/Per Zone，则其 Average Over 必须为 1 | `#L34837`、`#L34891` |
| 循环依赖 | 禁止：如把速度入口大小设为 `Velocity.mag` 而别处未给定速度大小，结果为 0 | `#L34693` |
| 在用不可删 | 被引用的表达式不能删除 | `#L34883` |
| 量纲一致 | 不同量纲不可相加 | `#L34889` |
| 管理入口 | Outline 右键创建/编辑/删除/导入导出/标记参数/计算/打印；Setup → Named Expressions → New...；TUI `define/named-expressions/` | `#L34807-#L34813`、`#L34885-#L34899` |
| Expression Manager | Setup → Named Expressions → Manage...；可多选但并非所有操作支持多选（Edit 可能置灰） | `#L34983-#L35001` |
| 直接应用 | 边界/单元区字段、物性、控制台；物性可为表达式者：Density、Viscosity、Thermal conductivity、Absorption coefficient、Scattering coefficient、Lithium diffusivity、Partition coefficient、UDS diffusivities；Density 可为静温或绝对压力之一的函数，不能同时是两者 | `#L34707`、`#L34719-#L34799` |
| 绘图 | Plotting Expressions：可选主/次自变量、点数、Min/Max、Curves、复制剪贴板、缩放复位；图为对话框截图不引 | `#L34919-#L34941` |

## 边界

- 后处理/统计准入与 RMSE 见 [[Fluent表达式用于后处理与统计的准入条件]]；变量/常数速查见 [[Fluent表达式的变量来源与引用语法]]。
- 本页不重复每个入口的界面截图；原文的报表定义引用细节与 TUI 命令拼写以上表行号为准。

## 相关

- [[Fluent表达式语法与单位校验]]
- [[Fluent表达式用于后处理与统计的准入条件]]
- [[Ansys Fluent User's Guide]]
