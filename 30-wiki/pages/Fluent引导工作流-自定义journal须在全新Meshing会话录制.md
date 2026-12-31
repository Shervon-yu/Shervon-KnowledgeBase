---
type: concept
title: Fluent引导工作流-自定义journal须在全新Meshing会话录制
question: Fluent 引导工作流的自定义 journal 文件必须在什么会话中创建，可加入哪些工作流？
description: 依据 §2.3：自定义 journal 文件可创建并加入两类引导工作流之一（Running Custom Journal Commands p388），但必须从全新、刚启动的 Fluent Meshing 会话从头（from scratch）创建；文中的 scoped prism control 示例代码在 md 中为空。
aliases: [自定义journal, Run Custom Journal, from scratch, 全新Fluent Meshing会话]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.3
    lines: "#L11700-#L11700"
related: ["[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent引导工作流-标准journal只记录改动值]]", "[[Fluent引导工作流-zone按包围盒而非名称识别]]", "[[Fluent引导工作流-Python接口与TaskObject帮助查询]]", "[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent引导工作流-其他首选项与默认值速查]]", "[[Fluent批处理运行与ExitOnError]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-自定义journal须在全新Meshing会话录制

> 覆盖：《Ansys Fluent User's Guide》§2.3 Customizing Workflows 中自定义 journal 段（#L11700）。页型：P-01 断言页。

## 单点断言

**用于 Fluent 引导工作流的自定义 journal 文件，必须在一个**全新的、刚启动的 Fluent Meshing 会话**中从头（from scratch）创建；创建后可加入两类引导工作流之一（Watertight Geometry 或 Fault-tolerant Meshing，详见原书 Running Custom Journal Commands, p.388）**（§2.3，`#L11700`）。

## 依据

- 原文：自定义 journal 文件可被创建并添加到任一引导工作流（can be created and added to either workflow），具体加入方法见 Running Custom Journal Commands（p.388）；但自定义 journal **必须从零开始创建**——在一个全新的（fresh new）Fluent Meshing 会话中（`#L11700`）。
- 原文紧接着给出一个自定义 scoped prism control 的 journal 示例（为边界层创建 prism controls，并设置名称、类型、首层高度等参数），但提供的 md 中该代码块为空，无法逐条复核其命令，本页不重建或抄写（`#L11700`）。
- 该任务本身在可重复添加清单中：`Run Custom Journal` 可多次添加（§2.3，`#L11692`），见 [[Fluent引导工作流-可重复添加的任务]]。

## 适用范围与边界

- 本页只断言**创建该自定义 journal 的会话前提（fresh new Fluent Meshing session, from scratch）与可加入两类工作流**（`#L11700`）；原文没有解释为何必须全新会话，也没有给出旧 journal 改写的替代路径，不补充。
- “from scratch”不等于“运行 journal 前不必恢复状态”：普通 journal 回放前仍需恢复录制时的模型状态，且 journal 本身不记录状态（§1.6.6，`#L11086-#L11088`）；见 [[Fluent会话记录-journal与transcript的范围差异]]。
- 工作流内标准 journal 与自定义 journal 不是同一概念：标准 journal 在工作流中仍支持，但只记录改动值，并可使用 workflow 前缀，见 [[Fluent引导工作流-标准journal只记录改动值]]；自定义 journal 中 Prism 控制示例代码缺失属来源缺口。
- 自定义 journal 引用的 zone 名在名称变化时按包围盒识别（`#L11702`），见 [[Fluent引导工作流-zone按包围盒而非名称识别]]；旧版 journal/.wft 的 2020 R1 兼容界限见 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]。
- 本文没有提到 Python 接口命令（§2.3.1）与自定义 journal 创建方式的关系；不混为一谈。

## 相关

- [[Fluent引导工作流-可重复添加的任务]]：Run Custom Journal 是 4 个可多次添加的任务之一。
- [[Fluent引导工作流-标准journal只记录改动值]]：工作流内标准 journal 的记录差异与 workflow 前缀。
- [[Fluent引导工作流-zone按包围盒而非名称识别]]：名称变化后 zone 的识别机制。
- [[Fluent引导工作流-Python接口与TaskObject帮助查询]]：TaskObject/Python 帮助入口（§2.3.1）。
- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：旧版工作流 journal/.wft 的兼容限制。
- [[Fluent引导工作流-其他首选项与默认值速查]]：工作流其他首选项与 `.wft` 自动保存。
- [[Fluent批处理运行与ExitOnError]]：批处理运行与出错继续规则。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
