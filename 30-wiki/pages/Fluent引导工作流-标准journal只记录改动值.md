---
type: concept
title: Fluent引导工作流-标准journal只记录改动值
question: 在 Fluent 引导工作流中使用标准 journal 时，它记录哪些值，工作流相关命令有什么前缀？
description: 依据 §2.3：引导工作流仍支持标准 journal，但只把发生改变的值记入 journal，使其更简洁易读；与工作流相关的命令使用 workflow 前缀（#L11696）。
aliases: [workflow标准journal, 仅记录改动值, workflow prefix]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.3
    lines: "#L11696-#L11696"
related: ["[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]", "[[Fluent引导工作流-zone按包围盒而非名称识别]]", "[[Fluent引导工作流-Python接口与TaskObject帮助查询]]", "[[Fluent引导工作流-通配符录入对journal回放的影响]]", "[[Fluent journal录制-TUI版本兼容指令set-tui-version]]", "[[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-标准journal只记录改动值

> 覆盖：《Ansys Fluent User's Guide》§2.3 Customizing Workflows 中标准 journal 段（#L11696）。页型：P-01 断言页。

## 单点断言

**在 Fluent 引导工作流中使用标准 journal 时，引导工作流仍然支持标准 journal，但会把**只有发生改变的值**记入 journal，因此 journal 更干净、更易读；与工作流相关的命令使用 **workflow 前缀**（workflow-related commands use the workflow prefix）**（§2.3，`#L11696`）。

## 依据

- 原文给出三条并列事实（`#L11696`）：① 引导工作流支持标准 journal（Standard journals are supported）；② 在使用工作流时只记录发生改变的值，使 journal 更干净、更易读（only values that are changed are recorded... cleaner and easier to read）；③ 与工作流相关的命令使用 workflow 前缀。
- **与普通 journal 记录范围的差别**：普通 §1.6.6 journal 记录完整命令（完整或部分键入都补全记录）且**记录所有默认值**（§1.6.6，`#L11120`、`#L11128`）；工作流标准 journal 的“仅记改动值”是专门简化后的记录规则，两者不矛盾（机制不同）。
- 工作流内标准 journal 与自定义 journal 不同：自定义 journal 必须从头在全新 Meshing 会话创建（`#L11700`），见 [[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]。

## 适用范围与边界

- 本页只断言 **§2.3 对工作流标准 journal 的记录策略（只记改动值、更易读）与 workflow 命令前缀**（`#L11696`）；原书正文未印出前缀的具体字符串（是 `workflow` 还是带分隔符/命令树层级），不得臆造，记为未定项。
- “只记录发生改变的值”不是“journal 不含默认值”：这是工作流模式下的特殊策略（`#L11696`）；普通 journal 全默认值记录见 §1.6.6（`#L11128`）；本页不把它外推到非工作流会话或 transcript。
- 通配符（Use Wildcard）录入的工作流 journal 在回放时会动态匹配 zone/label，见 [[Fluent引导工作流-通配符录入对journal回放的影响]]；该行为与“只记录改动值”是两个维度，不冲突。
- 录制 journal 自动写入的 `/file/set-tui-version "XX.X"` 是普通 journal 版本提示兼容行（§1.6.6 `#L11108-#L11118`），见 [[Fluent journal录制-TUI版本兼容指令set-tui-version]]；不要把它当作 workflow 前缀。
- §2.3.1 Python 接口说明代码块在 md 中为空，本页不引用。

## 相关

- [[Fluent引导工作流-可重复添加的任务]]：可多次添加的 4 个任务（含 Run Custom Journal）。
- [[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]：自定义 journal 的 fresh session 创建前提。
- [[Fluent引导工作流-zone按包围盒而非名称识别]]：工作流中 zone 名称变化时的识别机制。
- [[Fluent引导工作流-Python接口与TaskObject帮助查询]]：任务对象 Python 帮助查询入口。
- [[Fluent引导工作流-通配符录入对journal回放的影响]]：Use Wildcard/Filter Text 对工作流 journal 回放的影响。
- [[Fluent journal录制-TUI版本兼容指令set-tui-version]]：普通 journal 的 TUI 版本提示兼容行。
- [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]]：工作流文件/journal 中默认与用户设置跨模型保留规则。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
