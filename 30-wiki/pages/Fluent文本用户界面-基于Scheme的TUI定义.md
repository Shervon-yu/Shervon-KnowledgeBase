---
type: concept
title: Fluent文本用户界面-基于Scheme的TUI定义
question: Fluent 的文本用户界面（TUI）基于什么语言实现，能否被保存、编辑和编程定制？
description: 依据用户指南 §1.5：TUI（亦称 Console）用一种 Lisp 方言 Scheme 编写；它是以层级文本菜单访问底层过程式接口的界面，输入可存入文件、用文本编辑器修改后再读回执行，且与 Scheme 扩展语言紧密集成，可编程定制。
aliases: [TUI, Console, Scheme, 文本用户界面, 文本菜单]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.5
    lines: "#L10678-#L10687"
related: ["[[Fluent网格模式-tgrid与fluent启动文件的加载顺序]]", "[[Fluent首选项-全局设置与会话本地覆盖规则]]", "[[Fluent会话记录-journal与transcript的范围差异]]", "[[Fluent journal录制-TUI版本兼容指令set-tui-version]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent文本用户界面-基于Scheme的TUI定义

> 覆盖：《Ansys Fluent User's Guide》§1.5 Text User Interface（#L10678-#L10687）。页型：P-01 断言页。

## 单点断言

**Fluent 的文本用户界面（Text User Interface，TUI，亦称 Console）是用一种 Lisp 方言 Scheme 编写的、以层级文本菜单访问底层过程式接口的交互界面；它的输入可以保存进文件、用文本编辑器修改后读回执行，并与 Scheme 扩展语言紧密集成，因而可编程实现过程控制与自定义功能**（§1.5，`#L10680`、`#L10682`、`#L10684`）。

## 依据

- **语言基础**：TUI 亦称 Console，用一种 Lisp 方言——**Scheme**——编写；熟悉 Scheme 的用户可利用其解释能力创建自定义命令（`#L10680`）。
- **界面性质**：它是基于文本的菜单，是对底层过程式接口（underlying procedural interface）的层级式接口（`#L10680`）。
- **保存、编辑、读回**：文本界面中的输入可以存入文件，用文本编辑器修改，再读回由 Fluent 执行（`#L10682`）。
- **可编程性**：文本菜单系统与 Scheme 扩展语言紧密集成，可被编程用于过程控制与自定义功能（`#L10684`）。
- **命令覆盖**：Fluent 全部文本命令见原书的 Fluent Text Command List（`#L10686`）。

## 适用范围与边界

- 本页只给 **TUI 的定义性单点结论（语言+菜单接口+可保存/编辑/回放+可编程）**，不是 Scheme 编程教程，也不展开具体 TUI 命令树。
- Scheme 文件的加载方式与回显差异见 [[Fluent Scheme源文件-载入方式与回显差异]]；启动时 `.fluent`/`.tgrid` 中的 Scheme 加载见 [[Fluent网格模式-tgrid与fluent启动文件的加载顺序]] 与 [[Fluent启动文件-fluent与tgrid加载规则]]。
- TUI 命令可以被录制成 journal 并回放；journal 与 transcript 的记录范围、回放依赖与选型见 [[Fluent会话记录-journal与transcript的范围差异]]；录制 journal 时自动写入的版本提示兼容行见 [[Fluent journal录制-TUI版本兼容指令set-tui-version]]。
- 原书 §1.5 未给出 Scheme 版本、解释器实现细节或异常栈；本页不补充。

## 相关

- [[Fluent网格模式-tgrid与fluent启动文件的加载顺序]]：以网格模式启动时通过 Scheme 加载 `.fluent`/`.tgrid` 与 `ti-menu-load-string` 的实例。
- [[Fluent首选项-全局设置与会话本地覆盖规则]]：TUI/GUI 所在 Fluent 会话的首选项作用域。
- [[Fluent会话记录-journal与transcript的范围差异]]：TUI/GUI 命令序列如何被 journal 记录、为何 transcript 不能读回。
- [[Fluent journal录制-TUI版本兼容指令set-tui-version]]：录制 journal 时自动写入的 TUI 版本提示兼容指令。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
