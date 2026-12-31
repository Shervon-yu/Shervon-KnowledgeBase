---
type: concept
title: Fluent引导工作流-任务树右键操作与对象预览速查
question: Fluent 引导工作流任务树的右键菜单各操作分别做什么，如何在不进入任务详情时预览任务对象？
description: 依据 §2.5：右键任务树可 Insert Next Task（可选任务按推荐排列）、Create Group、Update（完成/执行）、Delete、Rename；悬停任务并点出现的图标可预览该任务对象；大模型在 Fault-tolerant Meshing 中依 Task based display 偏好可能禁用自动显示。
aliases: [Operating on Tasks, Insert Next Task, Create Group, Update task, 任务树右键菜单]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.5
    lines: "#L11750-#L11769"
related: ["[[Fluent引导工作流-任务进度与高级选项提示速查]]", "[[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]", "[[Fluent引导工作流-其他首选项与默认值速查]]", "[[Fluent引导工作流-组任务与标准任务的更新差异]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-任务树右键操作与对象预览速查

> 覆盖：《Ansys Fluent User's Guide》§2.5 Operating on Tasks（#L11750-#L11769）。页型：P-04 查表页。

## 查询对象与口径

- **键**：引导工作流任务树中右键单击一个任务后，上下文菜单的操作名；以及悬停任务时出现的对象预览入口。
- **值**：该操作对应的行为、适用条件或原文限制。
- **口径**：2024 R2；§2.5 为上下文菜单与预览入口的查值表，不复述 §2.6/§2.7 的组任务更新次序和 Edit/Update 状态语义，相关规则链接到对应专页。

## 键值表：任务树右键菜单操作

| 操作（键） | 行为/条件（值） | 出处 |
|:---|:---|:---|
| **Insert Next Task** | 向工作流向流程中插入新任务；可插入的任务按“推荐什么”来排列（arranged by what is recommended） | #L11754 |
| **Create Group** | 将选中的多个任务组合成一个组任务 | #L11756 |
| **Update** | 完成或执行（complete, or execute）该任务 | #L11758 |
| **Delete** | 删除该任务 | #L11760 |
| **Rename** | 重命名该任务 | #L11762 |

## 键值表：任务对象预览入口

| 入口/条件（键） | 行为（值） | 出处 |
|:---|:---|:---|
| **悬停任务并点击出现的图标** | 若任务有可用显示，可在图形窗口显示该任务的对象，无需显式进入任务详情页 | #L11764-#L11768 |
| **较大模型在 Fault-tolerant Meshing 工作流中自动显示任务对象** | 该自动显示能力受 `Task based display` 偏好设置影响，对大模型可能被禁用；原文只说明自动显示会禁用，未否定手动悬停入口 | #L11764 |

## 例外与未定项

- Insert Next Task 只说明可选任务“按推荐排列”，原文没有给出各前序任务对应的完整候选任务列表或排序权重。
- 原文对悬停预览的措辞是“If a task has a particular display available（若该任务有可用显示）”；并非每个任务都必然提供对象预览。
- `Task based display` 偏好的具体阈值/默认值在 §2.12 查值页记录，本页不重复；见 [[Fluent引导工作流-其他首选项与默认值速查]]。
- §2.8 的任务更新消息/进度条显示位置是另一组界面查值，见 [[Fluent引导工作流-任务进度与高级选项提示速查]]。
- 本节原书图为任务操作相关界面截图，按规则不引；无编号的流程/曲线/云图类插图。

## 相关

- [[Fluent引导工作流-任务进度与高级选项提示速查]]：任务更新消息与进度条位置、Advanced Options 展开语义。
- [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]：任务完成后的编辑、Update 与 Cancel 状态语义。
- [[Fluent引导工作流-其他首选项与默认值速查]]：`Task based display` 等偏好设置查值。
- [[Fluent引导工作流-组任务与标准任务的更新差异]]：Create Group 后的组任务如何更新。
- [[Ansys Fluent User's Guide]]：§2.5 原文。
