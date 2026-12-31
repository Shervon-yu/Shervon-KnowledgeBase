---
type: concept
title: Fluent水密工作流-自定义Journal任务流程
question: Fluent 水密几何工作流中 Run Custom Journal 任务如何把自定义 journal 命令加入工作流，它在任务顺序和自定义工作流中有什么限制？
description: 依据 Fluent 2024 R2 用户指南 §3.27，给出把自有 journal 片段粘贴进 Run Custom Journal 任务并执行的操作顺序、编辑更新方式，以及不能作为自定义工作流首个任务、可重复添加等边界。
aliases: [Run Custom Journal, custom journal task, 水密自定义日志任务, 自定义journal命令]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.27
    lines: "#L14774-#L14789"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Fluent水密工作流-局部网格细化创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-自定义Journal任务流程

> 覆盖：《Ansys Fluent User's Guide》§3.27 Running Custom Journal Commands（#L14774-#L14789）

## 目标与前提

目标：用 Run Custom Journal 任务把自定义 journal 片段纳入 Watertight Geometry 工作流，补做额外的网格细化或拓扑/几何/网格变更（#L14776-#L14778、#L12024）。

前提：假设用户熟悉脚本与 meshing mode 下的标准 Fluent 命令（#L14786）；命令片段须来自自有 journal 文件，可用文本编辑器复制部分内容（#L14778）；Run Custom Journal 不能作为 custom workflow 的第一个任务（#L14786）。

## 有序步骤

| 步骤 | 操作 | 说明 |
|:---:|:---|:---|
| 1 | 在工作流合适位置添加 Run Custom Journal 任务 | 可加入任意多次；不得放在任务链最开始（#L14784-#L14786） |
| 2 | 用文本编辑器复制自有 journal 文件中需要的片段 | 只复制你要执行的部分，不要准备整份无关日志（#L14778） |
| 3 | 把片段粘贴到任务的文本窗口 | 该文本区即自定义命令输入处（#L14778） |
| 4 | 点击 Run Custom Journal | 在工作流中执行粘贴的命令，进行额外网格细化；完成后继续下一任务（#L14780） |
| 5 | 如需调整：Edit → Update，或 Cancel | 修改脚本片段后可重新运行更新（#L14782） |

## 完成判据与注意

- 成功判据：点击 Run Custom Journal 后任务执行，工作流可继续进入下一步（#L14780）。
- 不能放在第一个任务：原文明确该任务不能作为 custom workflow 的初始任务（#L14786）。
- 自定义 journal 也用于让拓扑、几何或网格变更在 Fluent workflow 中持久（#L12024）；工作流不再支持用 custom journal 读取外部 `.pzmcontrol`（#L12126）。
- 本任务只提供粘贴与执行入口；命令语法与可用 meshing mode 命令本页不展开，参见原文指向的 Fluent Text Command List（#L14786）。
- 本任务之外的其他工作流修改，若目标是让拓扑/几何/网格变化持久，也应进入 custom journal task（#L12024）。

## 相关

- [[Fluent水密工作流-任务限制速查]]：custom journal 与持久化相关限制。
- [[Fluent水密工作流-几何描述与共享拓扑应用流程]]：拓扑/几何持久变更落入 journal 任务的背景。
- [[Fluent水密工作流-局部网格细化创建流程]]：另一类局部细化操作。
