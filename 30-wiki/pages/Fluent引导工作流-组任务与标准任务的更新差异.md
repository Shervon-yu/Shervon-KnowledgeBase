---
type: concept
title: Fluent引导工作流-组任务与标准任务的更新差异
question: Fluent 引导工作流中组任务与标准任务在更新次数和更新行为上有什么不同？
description: 依据 §2.6：组任务是一组标准任务的集合；更新组任务会按顺序更新组内全部任务，且组任务可随时更新；标准任务在未被编辑的情况下只能更新一次。
aliases: [组任务, Group Task, 标准任务, Update, Create Group]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.6
    lines: "#L11770-#L11777"
related: ["[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]", "[[Fluent引导工作流-其他首选项与默认值速查]]", "[[Fluent引导工作流-编辑数据保存三档选项的行为]]", "[[Fluent引导工作流-任务状态图标与含义速查]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Fluent许可等级与功能边界]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-组任务与标准任务的更新差异

> 覆盖：《Ansys Fluent User's Guide》§2.6 Grouping Tasks（#L11770-#L11777）。页型：P-01 断言页。

## 单点断言

**在 Fluent 引导工作流中，组任务（group task）是标准任务的集合，对组任务执行更新会**依次更新组内全部任务**，并且**组任务可以随时更新**；相比之下，一个标准任务在**没有被编辑**的情况下**只能更新一次**（§2.6，`#L11772`、`#L11776`）。

## 依据

- **创建入口**：在 Fluent 引导工作流任务树中通过右键菜单的 **Create Group** 命令创建组任务（`#L11770`）。
- **定义**：组任务是一组被收集/归组在一起的标准任务（collection of standard tasks）（`#L11772`）。
- **更新行为**：更新（update）组任务时，系统顺序更新组内所有任务；标准任务在未经编辑时只能更新一次，而组任务可随时更新（`#L11776`）。

## 适用范围与边界

- 本页只断言**组任务与标准任务在更新次数/更新作用范围上的差异**（`#L11772`、`#L11776`）；组内任务顺序更新的具体失败处理、回滚或并发不在原句内，不补充。
- “标准任务未经编辑只能更新一次”的配套规则在 [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]：一旦编辑，Update 会恢复任务状态并使后续原本最新的任务变为 out-of-date，下游需手动更新（§2.7，`#L11780-#L11782`）。
- 组任务的右键菜单项（Insert Next Task、Update、Delete、Rename 等）属 §2.5 的界面操作罗列，不在本页展开；创建组任务键见 `#L11770`。
- 首选项对不同任务编辑数据/缓存的控制见 [[Fluent引导工作流-编辑数据保存三档选项的行为]] 与 [[Fluent引导工作流-其他首选项与默认值速查]]；它们不改变本页的更新语义。
- 原书任务树/右键菜单截图为 UI 截图，不承载本页结论，不嵌入。

## 相关

- [[Fluent引导工作流-可重复添加的任务]]：可多次添加的 4 个任务。
- [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]：标准任务被编辑后的更新与取消语义。
- [[Fluent引导工作流-其他首选项与默认值速查]]：任务相关首选项与显示规则。
- [[Fluent引导工作流-编辑数据保存三档选项的行为]]：编辑已完成任务时 mesh 数据的保存档位。
- [[Fluent文件IO网格与FluentMeshing限制]]：网格模式 I/O 与文件限制总览。
- [[Fluent许可等级与功能边界]]：产品层级对工作流功能的支持边界。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
