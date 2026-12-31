---
type: concept
title: Fluent引导工作流-Edit与Revert-and-Edit的编辑语义
question: Fluent 引导工作流中已完成任务的 Edit 与 Revert and Edit 在修改、取消与下游失效上分别如何处理？
description: 依据 §2.7：普通任务用 Edit，含 zone/label 选择列表的任务用 Revert and Edit。两者 Update 都会使后续原本最新的任务 out-of-date；差别在 Cancel：Edit 取消后任务保持最新，Revert and Edit 取消只丢弃改动、不恢复状态，当前及下游保持 out-of-date，须手动更新。
aliases: [Edit, Revert and Edit, out-of-date, Cancel, 已完成任务编辑]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.7
    lines: "#L11778-#L11803"
related: ["[[Fluent引导工作流-组任务与标准任务的更新差异]]", "[[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]]", "[[Fluent引导工作流-编辑数据保存三档选项的行为]]", "[[Fluent引导工作流-带单位字段改单位后数值自动换算]]", "[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent引导工作流-任务状态图标与含义速查]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Edit与Revert-and-Edit的编辑语义

> 覆盖：《Ansys Fluent User's Guide》§2.7 Editing Tasks（#L11778-#L11803）。页型：P-05 选型对照页。

## 选择任务与约束

编辑的对象是**已完成（complete）的任务**。任务最新且完成时所有控件被禁用，需按任务类型选入口：普通任务用任务内的 **Edit** 按钮或右键菜单 Edit 启用控件；包含 zone 或 label 选择列表的任务用 **Revert and Edit** 按钮（或右键菜单）进入（`#L11780`、`#L11782`）。这里的 out-of-date 指下游原本 up-to-date 的任务因当前任务状态/数值变化而需手动重新 Update（`#L11780`、`#L11782`）。

## 候选×准则对照

| 准则 | Edit（普通已完成任务） | Revert and Edit（含 zone/label 选择列表的任务） | 出处 |
|:--|:--|:--|:--|
| 进入编辑时 | 启用任务控件；任务先保持原有状态 | 先**回到该任务先前状态**，并立即使其后所有原本 up-to-date 的任务变为 out-of-date | `#L11780`、`#L11782` |
| 修改后 Update | 恢复任务状态（导致其后所有原本 up-to-date 的任务 out-of-date），并更新当前任务；下游保持 out-of-date 直到手动更新 | 用新值更新当前任务；后续任务已被置为 out-of-date，需手动更新 | `#L11780`、`#L11782` |
| Cancel 取消 | 所有改动被丢弃，任务状态**仍为 up-to-date** | 所有改动被丢弃，但**任务状态不恢复**；当前任务及所有下游任务保持 out-of-date，直到手动更新 | `#L11780`、`#L11782` |
| 适用对象 | 一般的已完成任务 | 包含 zone 或 label 选择列表的任务（如选择对象类步骤） | `#L11780`、`#L11782` |

## 推荐分支

- **普通任务只改数值/设置**：用 **Edit**；改完点 **Update**。这会让后续原本最新任务变为 out-of-date，更新完成后要按顺序手动 Update 下游（`#L11780`）。
- **普通任务改后反悔**：用 **Cancel**，丢弃改动且任务保持最新（`#L11780`）。
- **含 zone/label 选择列表的任务要改选择**：只能走 **Revert and Edit**；进入时下游即变为 out-of-date，改完用 Update 更新当前任务并手动更新下游（`#L11782`）。
- **Revert and Edit 进入后想放弃**：Cancel 只丢弃你的改动，不恢复任务状态与下游状态；必须手动逐个 Update 下游才能恢复 up-to-date（`#L11782`）。

## 验证与检查

- 进入前确认任务处于 complete/up-to-date；若控件仍禁用，先按任务类型选择 Edit 或 Revert and Edit（`#L11780`、`#L11782`）。
- 编辑后检查任务树图标/状态：当前任务经 Update 后应恢复；下游任务若显示 out-of-date，需手动 Update（`#L11780`、`#L11782`）。
- 带单位字段改单位后数值会自动换算，另有专页 [[Fluent引导工作流-带单位字段改单位后数值自动换算]]；“保存编辑数据”三档（是否保留可回退的 mesh 数据）见 [[Fluent引导工作流-编辑数据保存三档选项的行为]]，两者不改变本页 Cancel/Update 的语义。
- 组任务的整体更新规则见 [[Fluent引导工作流-组任务与标准任务的更新差异]]；任务树右键菜单里 Update 等操作入口见 §2.5（`#L11758`）。

## 适用范围与边界

- 本页只对照 §2.7 的 **Edit 与 Revert and Edit 语义**（`#L11780`、`#L11782`）；不涵盖 §2.7 末尾单位换算（另有 M2 页）与 Dockable Workflow Editor 界面（属 §2.12 首选项/P2 页，`#L11786-#L11802`）。
- 原文没有说明 Update 失败时回滚、并发编辑或 Cancel 后是否可以再 Update 恢复；本页不推断。
- 原书 UI 截图（任务控件、Dockable Workflow Editor 等）不承载本页结论，不嵌入。

## 相关

- [[Fluent引导工作流-组任务与标准任务的更新差异]]：组任务可随时更新，标准任务未编辑只能更新一次。
- [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]]：模板/journal 默认设置的模型依赖与用户显式设置的保留。
- [[Fluent引导工作流-编辑数据保存三档选项的行为]]：编辑已完成任务所需 mesh 数据如何保存与回退的副作用。
- [[Fluent引导工作流-带单位字段改单位后数值自动换算]]：带单位字段改单位后数值自动换算与后续更新。
- [[Fluent引导工作流-可重复添加的任务]]：可多次添加任务清单。
- [[Fluent文件IO网格与FluentMeshing限制]]：网格模式 I/O 与文件限制总览。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
