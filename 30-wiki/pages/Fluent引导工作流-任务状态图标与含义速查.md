---
type: concept
title: Fluent引导工作流-任务状态图标与含义速查
question: Fluent 引导工作流任务树中绿勾、带星绿勾、闪电和感叹号四种状态图标分别表示什么，对继续定义任务有何影响？
description: 依据 §2.4：绿勾为完成；带星绿勾为完成但有警告，仍可继续定义其他任务；闪电为未完成；感叹号为需处理，须先解决问题才能继续；带星绿勾与感叹号可右键 Show Errors and Warnings 看详情。
aliases: [任务状态图标, complete with warnings, lightning bolt, exclamation point, Show Errors and Warnings]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.4
    lines: "#L11736-#L11749"
related: ["[[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]", "[[Fluent引导工作流-组任务与标准任务的更新差异]]", "[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent引导工作流-区命名模式与类型映射速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-任务状态图标与含义速查

> 覆盖：《Ansys Fluent User's Guide》§2.4 Task States（#L11736-#L11749）。页型：P-04 查表页。

## 查询对象与口径

- **键**：引导工作流任务树中任务旁显示的状态图标（§2.4 列出四种状态）。
- **值**：任务状态、存在问题的属性设置对后续操作的影响，以及能否从该状态打开 `Show Errors and Warnings` 查看详情。
- 版本 2024 R2；原书用图标表示状态，本页图标名称取自原文英文文字（绿色对勾、带星号绿色对勾、闪电、感叹号）。原 md 对图标字形的 OCR 是数学符号，不能视为精确图形。

## 键值表

| 状态图标（键） | 状态（值） | 含义与对后续操作的影响 | 问题详情入口 | 出处 |
|:---|:---|:---|:---|:---|
| 绿色对勾（green check mark） | complete（完成） | 任务完成；原文未附加问题说明 | 原文未给该状态的专门入口 | #L11740 |
| 带星号的绿色对勾（green check mark with an asterisk） | 完成但含有警告（complete but contains warnings） | 有一条或多条**有问题的属性设置**（problematic property settings）；但 Fluent 仍允许继续定义工作流中的其他任务。Console 窗口可能包含问题详情 | 在该状态下右键单击任务，选择 `Show Errors and Warnings`，弹出对话框列出识别到的问题 | #L11742-#L11744 |
| 闪电（lightning bolt） | incomplete（未完成） | 未完成；原文仅给出状态，未说明额外限制 | 原文未给该状态的专门入口 | #L11746 |
| 感叹号（exclamation point） | requires attention（需要处理） | 有一条或多条有问题的属性设置，需先处理（before proceeding further in the workflow）；Console 窗口可能包含问题详情 | 在该状态下右键单击任务，选择 `Show Errors and Warnings`，弹出对话框列出问题 | #L11748 |

## 例外与未定项

- 原文没有给出四种状态的严重度排序、是否可强制跳过“需要处理”状态，或“未完成”状态下的详情入口；不要从图标推断这些规则。
- 带星号警告状态下“仍允许定义其他任务”（#L11744）不等于该任务能成功更新或产出合格网格；原文未作此保证。
- §2.7 的“completed and up-to-date / out-of-date”是编辑更新时的状态语义（另见 [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]），不要与本页四种图标状态混同。
- 本节没有原书编号插图；md 中的数学符号字形为 OCR 噪声，本页不引用为图。

## 相关

- [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]：任务完成后的编辑、更新与下游 out-of-date 语义。
- [[Fluent引导工作流-组任务与标准任务的更新差异]]：组任务与标准任务的更新次数/顺序差异，更新时会涉及任务完成状态。
- [[Fluent引导工作流-可重复添加的任务]]：工作流中可重复添加的任务清单。
- [[Fluent引导工作流-区命名模式与类型映射速查]]：命名映射等设置可能引发任务警告，结合本页图标判断严重程度。
- [[Ansys Fluent User's Guide]]：出处。
