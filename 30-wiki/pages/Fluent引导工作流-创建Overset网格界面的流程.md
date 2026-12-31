---
type: concept
title: Fluent引导工作流-创建Overset网格界面的流程
question: Fluent 引导工作流的 Create Overset Interface 任务如何创建重叠网格对象之间的界面，最少需要选择多少个 mesh objects？
description: 用户指南 §4.24：Create Overset Interface 任务用于为所选 overset mesh objects 创建界面。流程为指定名称（默认 overset-interface-1）、从列表中选择至少两个 mesh objects、点击 Create Overset Interface；如需调整可用 Revert and Edit → Update 或 Cancel。
aliases: [Create Overset Interface, Creating Overset Mesh Interfaces, overset-interface-1, overset mesh interface]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.24
    lines: "#L17361-#L17374"
related: ["[[Fluent引导工作流-体网格变换任务流程]]", "[[Fluent引导工作流-Manage-Zones区域管理选项速查]]", "[[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]", "[[Fluent引导工作流-Component-Mesh创建参数速查]]", "[[Fluent引导工作流-孤儿单元的含义与成因]]", "[[Fluent引导工作流-Overset-供体优先级与检查参数速查]]", "[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-最佳实践与限制兼容性]]", "[[Fluent引导工作流-通配符语法速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-创建Overset网格界面的流程

> 覆盖：《Ansys Fluent User's Guide》§4.24 Creating Overset Mesh Interfaces（#L17361-#L17374）

## 目标与前提

**目标**：用 **Create Overset Interface** 任务在所选 overset mesh objects 之间创建 interface（《Ansys Fluent User's Guide》§4.24，`#L17363`）。

**前提**：已生成至少两个可作为 overset mesh object 的网格对象；任务要求从列表中**选择两个或更多 mesh objects**（`#L17367`）。原文未说明这些对象必须如何生成或必须满足哪些重叠关系，本页不额外扩写。

## 有序步骤

1. **Name**：为 overset interface 指定名称，或使用默认名 `overset-interface-1`（`#L17365`）。
2. **选择 mesh objects**：从列表中选择 **two or more**（两个或更多）mesh objects（`#L17367`）。列表支持 Filter Text 文本/正则（`*`、`?`、`[]`）或 Use Wildcard 通配符过滤；含 `?` 或 `*` 时匹配项自动选中，`^`、`|`、`&` 分别表示 NOT、OR、AND（`#L17369`；语法见 [[Fluent引导工作流-通配符语法速查]]）。
3. **创建**：选择完成后点击 **Create Overset Interface**，随后进入工作流的下一任务（`#L17371`）。
4. **调整或取消**（如需要）：点击 **Revert and Edit**，修改后点 **Update**；或点 **Cancel** 取消本任务更改（`#L17373`）。

## 完成判据与注意

- 完成判据：已指定唯一名称并选中至少 2 个 mesh objects，然后点击 **Create Overset Interface** 进入下一任务（`#L17367`、`#L17371`）。
- 默认名为 `overset-interface-1`；若用户给定 Name，则使用用户输入（`#L17365`）。
- 列表的自动匹配只影响选择便利性，不改变“至少两个 mesh objects”的数量要求（`#L17367`、`#L17371`）。
- 原文没有给出创建后对 interface 的检查步骤、错误提示、可否编辑已有 interface 删除/重命名等规则；本页不作外推（`#L17373`）。

## 适用范围与边界

- 本页只对应 §4.24 的 Fluent Meshing 引导工作流 **Create Overset Interface** 任务（`#L17363-#L17373`）。它不等同于求解器阶段的 overset interface 参数设置、供体优先级或 orphan 检查；这些见相关页。
- §4.24 原文未出现命名 Figure 图号，只有正文与界面控件描述，因此本页无图可引（`#L17361-#L17374`）。
- 本节没有说明最少/最多对象数之外的约束（如对象类型、网格类型、是否要求同一致尺寸），也没有说明与 `Create Overset Interface` 同名的求解器 TUI 命令。

## 相关

- [[Fluent引导工作流-体网格变换任务流程]]：体网格生成后的平移/旋转变换任务（§4.26）。
- [[Fluent引导工作流-Manage-Zones区域管理选项速查]]：体网格生成后的 cell/face zone 管理选项（§4.28）。
- [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]：边界名称与类型更新任务（§4.19）。
- [[Fluent引导工作流-Component-Mesh创建参数速查]]：重叠网格工作流中局部 Component Mesh 的创建参数（§4.20.2）。
- [[Fluent引导工作流-孤儿单元的含义与成因]]：重叠网格中 orphan cells 的两种成因（§4.25）。
- [[Fluent引导工作流-Overset-供体优先级与检查参数速查]]：供体优先级方法、网格优先级与接口相交检查键值（§4.25）。
- [[Fluent重叠网格-拓扑约束与域连通性]]：重叠网格拓扑/域连通性背景。
- [[Fluent重叠网格-最佳实践与限制兼容性]]：重叠网格最佳实践与限制背景。
- [[Fluent引导工作流-通配符语法速查]]：列表筛选通配符语法。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
