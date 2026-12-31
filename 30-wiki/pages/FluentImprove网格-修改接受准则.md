---
type: concept
title: FluentImprove网格-修改接受准则
question: Fluent 的 Improve 网格改进在什么情况下才真正修改网格，与 Tet 对话框的 Remove Slivers 有何关系？
description: 依据 §6.1.3：Improve 迭代做折叠、面交换、节点平滑与新节点插入，只在网格明显改善时修改；比较操作前后偏斜度，涉及单元原偏斜度越低所需改善幅度越大；是 Remove Slivers 的更精细版本。
aliases: [Improve mesh, Remove Slivers, mesh improvement acceptance]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.1.3
    lines: "#L18249-#L18251"
related: ["[[Fluent四面体Sliver手动改善-默认阈值]]", "[[Fluent边界网格改进-质量度量与边长交换判据]]", "[[Fluent网格偏斜度-等角偏差公式与适用单元]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentImprove网格-修改接受准则

> 覆盖：《Ansys Fluent User's Guide》§6.1.3（#L18249-#L18251）

## 单点断言

`Improve` 只有在操作使网格**明显改善（noticeably improved）**时才真正修改网格；判据是操作前后的单元偏斜度，而且涉及单元的原偏斜度越低，所需改善幅度越大（§6.1.3 #L18251）。

## 依据

- `Improve` 通过迭代折叠单元（collapsing cells）、交换面（swapping faces）、平滑节点（smoothing nodes）与插入新节点（inserting new nodes）来移除 sliver 或降低最大偏斜度（#L18251）。
- 它比较操作前后的单元偏斜度，只有明显改善才接受网格修改（#L18251）。
- 它是 Tet 对话框 `Refinement` 标签 `Remove Slivers` 选项的更精细（more elaborate）版本；自动移除通常发生在四面体网格细化期间（#L18251、#L18273）。

## 适用范围与边界

- 手册未给“明显改善”的具体函数或数值，只规定相对门槛方向；不能由此推算唯一阈值（#L18251）。
- 本页说明自动 Improve 的接受准则；`Tet Improve` 的 `Slivers` 标签手动平滑/交换/折叠默认阈值另见 [[Fluent四面体Sliver手动改善-默认阈值]]。
- 此工具不等同于一般边界节点平滑、域清除或其他网格修改命令（#L18251）。

## 相关

- [[Fluent四面体Sliver手动改善-默认阈值]]：手动 Slivers 标签默认阈值。
- [[Fluent边界网格改进-质量度量与边长交换判据]]：另一类边界网格改进判据。
- [[Fluent网格偏斜度-等角偏差公式与适用单元]]：偏斜度定义之一。
- [[Fluent网格质量评价指标]]：求解器侧质量指标与阈值。
- [[Ansys Fluent User's Guide]]：§6.1.3 原文。
