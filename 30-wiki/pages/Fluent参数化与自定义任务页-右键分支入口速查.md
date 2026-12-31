---
type: concept
title: Fluent参数化与自定义任务页-右键分支入口速查
question: Fluent 2024 R2 的 Parameters and Customization 任务页介绍哪些工具，其右键分支分别打开用于定义和/或管理哪类对象的对话框？
description: 依据 §51.21：Parameters and Customization 任务页介绍求解 CFD 的参数化与自定义工具；其下分支可右键快速打开定义/管理 Parameters、Custom Field Functions、UDFs、UDS、UDM 的对话框。
aliases: [Parameters and Customization Task Page, Parameters & Customization, 参数化与自定义任务页, Fluent右键分支入口, parameters custom field functions UDFs UDS UDM]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.21 Parameters and Customization Task Page
    lines: "#L158357-#L158366"
related:
  - "[[Fluent自定义场函数-创建步骤与管理操作]]"
  - "[[Fluent输入输出参数-默认命名与删除后不复用规则]]"
  - "[[FluentUDS设置流程-单相与多相差异]]"
  - "[[FluentUDM-legacy数据后处理输出条件]]"
  - "[[FluentUDF与表达式已知限制]]"
  - "[[Fluent参数化研究-入门流程与功能区]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化与自定义任务页-右键分支入口速查

> 覆盖《Ansys Fluent User's Guide》§51.21 Parameters and Customization Task Page（`#L158357-#L158366`）。

## 查询对象与口径

- 本页查的是 **Parameters and Customization** 任务页的两句页面介绍，以及该页所列**右键分支集合**与其打开的定义/管理对话框对象之间的对应关系（`#L158359`、`#L158363`）。
- **第一句（页面用途）**：Parameters and Customization 任务页向读者介绍在 Ansys Fluent 中求解 CFD 模拟时可用的**参数化（parameterization）与自定义（customization）工具**（`#L158359`）。
- **第二句（分支入口）**：列在 **Parameters and Customization** 下的分支通过**右键（right-click）**提供快速访问，可打开用于**定义和/或管理** parameters、custom field functions、user-defined functions、user-defined scalars 与 user-defined memory 的对话框（`#L158363`）。

## 键值表：右键分支 → 对话框对象

| 键：右键分支（原文所列对象） | 该分支打开的对话框用于定义和/或管理 | 访问方式 | 出处 |
|:---|:---|:---|:---|
| **Parameters**（参数） | parameters | 在 Parameters and Customization 分支上右键快速访问 | `#L158363` |
| **Custom Field Functions**（自定义场函数） | custom field functions | 同上 | `#L158363` |
| **User-Defined Functions（UDFs）**（用户自定义函数） | user-defined functions | 同上 | `#L158363` |
| **User-Defined Scalars（UDS）**（用户自定义标量） | user-defined scalars | 同上 | `#L158363` |
| **User-Defined Memory（UDM）**（用户自定义内存） | user-defined memory | 同上 | `#L158363` |

## 例外、未定项与边界

- **OCR 噪音**：原文 `#L158363` 将对话框拼作 `dialoq`（dialoq boxes）；本页正文按 **dialog** 表述并标注原文拼写，不改变句意。
- 本节原文只给到“右键分支 → 打开用于定义和/或管理的对话框”这一入口级粒度；未逐一列出各分支的子菜单项、快捷键、打开后的对话框控件、默认值、适用版本条件或文件保存行为，本页不补猜。
- 各对象的深入内容不在本节：自定义场函数见 [[Fluent自定义场函数-创建步骤与管理操作]]；输入/输出参数见 [[Fluent输入输出参数-默认命名与删除后不复用规则]]；UDS 见 [[FluentUDS设置流程-单相与多相差异]]；UDM 见 [[FluentUDM-legacy数据后处理输出条件]]；UDF 限制见 [[FluentUDF与表达式已知限制]]。

## 相关

- [[Fluent自定义场函数-创建步骤与管理操作]]
- [[Fluent输入输出参数-默认命名与删除后不复用规则]]
- [[FluentUDS设置流程-单相与多相差异]]
- [[FluentUDM-legacy数据后处理输出条件]]
- [[FluentUDF与表达式已知限制]]
- [[Fluent参数化研究-入门流程与功能区]]
- [[Ansys Fluent User's Guide]]
