---
type: concept
title: Fluent journal录制-TUI版本兼容指令set-tui-version
question: Fluent 录制 journal 时为何自动写入 /file/set-tui-version，版本号该填什么？
description: 依据 §1.6.6：开始录制 journal 时 Fluent 自动在开头写入 /file/set-tui-version "XX.X"（XX.X 为录制时版本），用于兼容新旧 TUI 提示；指定版本须在运行版本前后两个完整发行版内，2024 R2 填 "24.2"。
aliases: [set-tui-version, journal版本兼容, TUI版本, 24.2, 提示隐藏]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.6.6
    lines: "#L11108-#L11118"
related: ["[[Fluent会话记录-journal与transcript的范围差异]]", "[[Fluent文本用户界面-基于Scheme的TUI定义]]", "[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent引导工作流-通配符录入对journal回放的影响]]", "[[Fluent Journal文件-录制与回放规则]]", "[[Fluent批处理运行与ExitOnError]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent journal录制-TUI版本兼容指令set-tui-version

> 覆盖：《Ansys Fluent User's Guide》§1.6.6 Journaling 中版本兼容段（#L11108-#L11118）。页型：P-01 断言页。

## 单点断言

**Fluent 开始录制 journal 时，会自动在 journal 开头加入 `/file/set-tui-version "XX.X"`，其中 `XX.X` 是录制该 journal 时所用 Fluent 的版本号；该指令按版本隐藏新增的 TUI 提示、恢复被删除的提示，使旧版本录制的 journal 能在更新版本中工作。手动指定时版本必须在运行 Fluent 版本的前后两个完整发行版范围内；2024 R2 对应填写 `"24.2"`**（§1.6.6，`#L11108`、`#L11116`、`#L11118`）。

## 依据

- **自动写入**：当开始记录 journal 时，Fluent 会在 journal 顶部自动加入 `/file/set-tui-version "XX.X"`（`XX.X` 为录制时的 Fluent 版本）；该行通过版本对应的 TUI 提示集合，隐藏新版本新增的提示/恢复旧版本中已删除的提示，以兼容旧 journal（`#L11108`、`#L11116`）。
- **兼容范围**：指定的版本必须在运行 Fluent 版本的前后两个完整发行版之内（within two full releases）（`#L11116`）。
- **2024 R2 的取值**：原书明确：运行 2024 R2 时输入 `"24.2"`（`#L11118`）。
- **手写建议**：原书建议手写 journal 时也可在文件头手动加入该指令（`#L11112`；该行原文 OCR 印作 `/file/set-tuiversion`，缺一个连字符，正确命令形式以 `#L11108` 的 `/file/set-tui-version` 为准）。
- **它只管 TUI 提示**：该指令不记录任何模型状态；journal 仍是简单记录/回放，读回前须自行恢复状态（见 [[Fluent会话记录-journal与transcript的范围差异]]，`#L11086`、`#L11088`）。

## 适用范围与边界

- 本页只断言**录制 journal 自动写入的版本兼容指令及版本取值**（`#L11108-#L11118`）；不解释 Fluent 内部如何存储各版本提示表。
- **不等同于工作流 zone 名兼容**：2020 R1 之前录制的引导工作流 journal 与 `.wft` 模板因任务中的 zone 名称/列表变化而不能工作，是另一条独立限制，见 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]（§2.2，`#L11662`、`#L11666`）。
- 版本号语法与允许范围只覆盖原文所述 `XX.X` 两段式与“前后两个完整发行版”；更早的 journal 是否还能用、超出两版时如何表现，原文未说明，不推断。
- `journal` 的记录范围、回放注意事项与 transcript 的差异见 [[Fluent会话记录-journal与transcript的范围差异]]；工作流内通配符 journal 的录制见 [[Fluent引导工作流-通配符录入对journal回放的影响]]。
- 原书此段截图为 UI 截图，不嵌入。

## 相关

- [[Fluent会话记录-journal与transcript的范围差异]]：journal/transcript 的记录范围、回放依赖与选型。
- [[Fluent文本用户界面-基于Scheme的TUI定义]]：TUI 的 Scheme 基础与可编程性。
- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：旧工作流 journal/.wft 的 zone 名兼容限制。
- [[Fluent引导工作流-通配符录入对journal回放的影响]]：工作流中通配符录入对回放选择的影响。
- [[Fluent Journal文件-录制与回放规则]]：既定 journal 录制回放细节页。
- [[Fluent批处理运行与ExitOnError]]：批处理运行与异常继续规则。
- [[Fluent文件IO网格与FluentMeshing限制]]：网格模式 I/O 与文件限制总览。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
