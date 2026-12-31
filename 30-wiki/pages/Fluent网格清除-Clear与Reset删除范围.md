---
type: concept
title: Fluent网格清除-Clear与Reset删除范围
question: Fluent Meshing 的 Mesh → Clear（/mesh/clear-mesh）删除哪些网格对象、保留哪些，mesh/reset-mesh 与之有何区别？
description: 依据 §6.1.15：Clear 删除全部 interior nodes、interior faces 以及全部 live 与 dead cells，只保留 boundary nodes 与 boundary faces，之后可重新生成体网格；mesh/reset-mesh 进一步删除 boundary mesh；两者均要求确认。
aliases: [/mesh/clear-mesh, mesh/reset-mesh, Clear mesh, Reset mesh]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.1.15
    lines: "#L18911-#L18919"
related: ["[[FluentDomains-网格报告与清除仅活动域]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Fluent网格与求解模式切换限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格清除-Clear与Reset删除范围

> 覆盖：《Ansys Fluent User's Guide》§6.1.15（#L18911-#L18919）

## 单点断言

`Mesh → Clear`（`/mesh/clear-mesh`）删除全部 **interior nodes、interior faces 以及全部 live 和 dead cells**，只保留 **boundary nodes 与 boundary faces**，其后可重新生成体网格；`mesh/reset-mesh` 则进一步删除 boundary mesh（§6.1.15 #L18913、#L18919）。

## 依据

- 手册定义 Clear 的保留/删除集合如断言；只有边界节点与边界面被保留，因此可在其上重新生成体网格（#L18911-#L18913）。
- 清网格入口为 `Mesh → Clear`，等价文本命令 `/mesh/clear-mesh`（#L18915-#L18917）。
- 若要连 boundary mesh 一并删除，使用 `mesh/reset-mesh`（#L18919）。
- 两个命令都会要求确认（#L18919）。

## 适用范围与边界

- 若使用 domains 生成网格或分组 zones 报告，Clear 仅清除 active domain 内的网格，其余域不受影响；见 [[FluentDomains-网格报告与清除仅活动域]]（#L18923）。
- 原文未给 Undo/恢复方式或清除耗时的说明；不要从删除集合外推可恢复性（#L18913-#L18919）。

## 相关

- [[FluentDomains-网格报告与清除仅活动域]]：domains 情形下仅活动域被清除。
- [[Fluent文件IO网格与FluentMeshing限制]]：Fluent Meshing 网格/文件读写边界。
- [[Fluent网格与求解模式切换限制]]：meshing 与 solution 模式之间流转。
- [[Ansys Fluent User's Guide]]：§6.1.15 原文。
