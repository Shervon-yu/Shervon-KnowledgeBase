---
type: concept
title: Fluent网格模式-tgrid与fluent启动文件的加载顺序
question: 以网格模式启动 Fluent 时，.tgrid 与 .fluent 文件按什么顺序加载，切换求解模式后 .fluent 会自动重载吗？
description: 依据用户指南 §1.3：网格模式启动时若 home 目录同时存在 .tgrid 与 .fluent，先加载 .fluent 再加载 .tgrid，故网格模式下 .tgrid 的 Scheme 函数优先；从网格模式切到求解模式不会自动重载 .fluent，需用 Scheme load 单独加载。
aliases: [.tgrid, .fluent, 网格模式启动文件, Scheme load, ti-menu-load-string]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.3
    lines: "#L9706-#L9801"
related: ["[[Fluent启动文件-fluent与tgrid加载规则]]", "[[Fluent文本用户界面-基于Scheme的TUI定义]]", "[[Fluent首选项-全局设置与会话本地覆盖规则]]", "[[Fluent journal录制-TUI版本兼容指令set-tui-version]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格模式-tgrid与fluent启动文件的加载顺序

> 覆盖：《Ansys Fluent User's Guide》§1.3 Starting Fluent in Meshing Mode（#L9706-#L9801）。页型：P-01 断言页。

## 单点断言

**以网格模式启动 Fluent 时，若用户 home 目录同时存在可选的 `.fluent` 与 `.tgrid` 文件，Fluent 先加载 `.fluent`、再加载 `.tgrid`，因此在网格（meshing）模式下 `.tgrid` 中定义的函数对 `.fluent` 中的同名函数有优先权；从网格模式切换到求解模式时，`.fluent` 不会自动重新加载，若需要其中函数必须用 Scheme 的 `load` 函数单独显式加载**（§1.3，`#L9722-#L9724`）。

## 依据

- **启动入口**：在 Launcher 选择 **Meshing**，或在命令行加 `-meshing` 以网格模式启动（`#L9708`）；启动与执行细节见原书 p.179（`#L9710`）。
- **`.tgrid` 文件**：home 目录下的可选文件，以网格模式启动时加载；可含 Scheme 函数，用来定制网格模式行为（`#L9714`、`#L9722`）。`ti-menu-load-string` 可在启动文件中执行文本命令，原文示例 `(ti-menu-load-string "file read-case test.msh")` 用于读入 `test.msh`（`#L9718`）。
- **`.fluent` 文件**：home 目录下的可选文件，启动时加载，用于定制求解模式行为（`#L9722`）。
- **两者同在时的加载顺序**：`.fluent` 先加载、`.tgrid` 后加载，故网格模式下 `.tgrid` 函数优先生效（`#L9722`）。
- **切换模式**：从网格模式切到求解模式时 `.fluent` 不会再次自动加载，必须另行用 Scheme `load` 显式加载（`#L9724`）。

## 适用范围与边界

- 本页规则限于 **§1.3 的网格模式启动**：两个文件均为可选，位于用户 home 目录（`#L9714`、`#L9722`）；原书未说明 `.fluent` 缺失或加载失败时的回退行为。
- **求解模式启动**时 home 目录 `.fluent`/`.tgrid` 的通用用途、优先级与 `ti-menu-load-string` 写法，另有专页 [[Fluent启动文件-fluent与tgrid加载规则]]（据 §3.25）；本页只保留 §1.3 网格模式启动的加载顺序断言，不把两处的启动模式表述混用。
- `ti-menu-load-string` 只是把 TUI 命令放进启动文件的 Scheme 调用示例（`#L9718`），不等于普通 journal 回放；journal 规则见 [[Fluent会话记录-journal与transcript的范围差异]]。
- 启动文件中的文本命令可能涉及 TUI 版本提示；录制 journal 自动写入的 `/file/set-tui-version` 属另一个机制，见 [[Fluent journal录制-TUI版本兼容指令set-tui-version]]。
- 原书 §1.3 余下双进程构建、动态派生进程等内容不属于本页断言范围；本批已在 B02 报告交代其与既有页的关系。

## 相关

- [[Fluent启动文件-fluent与tgrid加载规则]]：§3.25 对 home 目录 `.fluent`/`.tgrid` 的用途与求解模式优先级的通用说明。
- [[Fluent文本用户界面-基于Scheme的TUI定义]]：启动文件里 Scheme 函数与 TUI 命令所依赖的 TUI 语言基础。
- [[Fluent首选项-全局设置与会话本地覆盖规则]]：启动后的首选项全局作用域与本地覆盖规则。
- [[Fluent journal录制-TUI版本兼容指令set-tui-version]]：录制 journal 时与版本相关的 TUI 提示兼容指令。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
