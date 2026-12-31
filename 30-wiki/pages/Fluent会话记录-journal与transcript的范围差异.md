---
type: concept
title: Fluent会话记录-journal与transcript的范围差异
question: Fluent 的 journal 与 transcript 各自记录什么，用途、完整性和能否回放有何不同，应如何选用？
description: 依据 §1.6.6–§1.6.7：journal 是命令记录/回放工具、不含状态且只记成功完成命令（Ctrl+C 中断不记），transcript 是完整输入输出留档且不能读回；两者可同时录制，同一时刻只能录一个 journal，transcript 除开启 Automatic Transcript 外也只开一个。
aliases: [journal, transcript, 会话记录, 录制回放, 自动记录]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.6.6
    lines: "#L11072-#L11134"
  - book: Ansys Fluent User's Guide
    section: §1.6.7
    lines: "#L11136-#L11158"
related: ["[[Fluent文本用户界面-基于Scheme的TUI定义]]", "[[Fluent journal录制-TUI版本兼容指令set-tui-version]]", "[[Fluent文件格式-默认CFF与压缩读写规则]]", "[[Fluent引导工作流-通配符录入对journal回放的影响]]", "[[Fluent Journal文件-录制与回放规则]]", "[[Fluent Transcript文件-录制规则与命名]]", "[[Fluent批处理运行与ExitOnError]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent会话记录-journal与transcript的范围差异

> 覆盖：《Ansys Fluent User's Guide》§1.6.6 Journaling（#L11072-#L11134）与 §1.6.7 Recording a Transcript（#L11136-#L11158）。页型：P-05 选型对照页。

## 选择任务与约束

要留下**可重放的命令序列/自动化批处理**，还是留下**本次会话完整输入输出以便日后查阅**，决定选 journal 还是 transcript：journal 是命令的记录与回放工具，transcript 是完整会话记录（`#L11076-#L11080`、`#L11138-#L11142`）。两者是不同机制，可同时录制（`#L11098`、`#L11156`）；均可从 `File → Write` 启动、同名按钮停止，或在退出 Fluent 时结束（`#L11130`、`#L11158`）。

## 候选×准则对照

| 准则 | journal | transcript | 出处 |
|:--|:--|:--|:--|
| 用途 | 自动化一组 Fluent 命令，或记录输入供以后复用；仅记录输入时，原文指出多数情况下 transcript 更有用 | 记录整段会话供日后参考（record for later reference） | `#L11076-#L11080`、`#L11142` |
| 记录内容 | 按输入顺序的命令序列（键入的文本命令或界面操作；界面命令记为 Scheme 代码行）；可由文本编辑器手工写，`;` 开头的行是注释；输入到文件结束才返回 stdin，每行回显 | 所有标准输入/输出的完整记录，含开始、结束和总耗时；界面命令也记为 Scheme 行；键入/界面输入及打印输出全部记录 | `#L11074`、`#L11082`、`#L11138-#L11140` |
| 完整性/成功条件 | 只记录**成功完成**的命令；被 Ctrl+C 停止的命令不记录；完整或部分键入的命令也会完整记录；所有默认值也记录；文本命令进行中发生界面事件时先记录界面事件 | 完整记录（不按命令是否成功筛选），但不能作为可重放输入读回 | `#L11120`、`#L11124`、`#L11126`、`#L11128`、`#L11142` |
| 状态与回放 | 简单记录/回放，不含也不回放任何状态信息；读回前应自行恢复录制时状态；不能在录制时切换文件夹 | 因包含消息和输出，**不能读回** Fluent 执行 | `#L11086-#L11088`、`#L11142` |
| 依赖/失败例 | 回放保存同名文件会弹覆盖确认，而 journal 无应答 → 无法继续；显示表面的命令需先读入网格 | 不适用回放 | `#L11090-#L11094` |
| 并发/多文件 | 同一时刻只能记录一个 journal；可随时读一个 journal；可一次读多个 journal（按对话框顺序）；journal 中可嵌套读其他 journal | 通常同一时刻只能记录一个 transcript；开启 Automatic Transcript 时可再录一个额外 transcript | `#L11098`、`#L11100-#L11106`、`#L11156` |
| 启动/读取 | 记录：`File → Write → Start Journal...`；读取：`File → Read → Journal`；journal 总在主顶层文本菜单加载 | 记录：`File → Write → Start Transcript...`；停止用 `Stop Transcript` 或退出 | `#L11130-#L11134`、`#L11158` |

## 推荐分支

- **要重放/自动化/批量执行**：用 journal，并在回放前先恢复所需状态、读入网格等前置条件（`#L11086-#L11094`）；录制好的 journal 里所有默认值也记录（`#L11128`）。
- **要完整留档排查、复现会话输入输出**：用 transcript；它不能读回，只作记录（`#L11138-#L11142`）。
- **两者都需要**：同时录制 journal 与 transcript（`#L11098`、`#L11156`）。
- **只需自动留档每次新会话**：开启 Preferences → General → Automatic Transcript；跨多个 journal 文件按顺序回放时可用 `File → Read` 多选（`#L11146`、`#L11100-#L11102`）。

## 适用范围与边界

- 本页只做 §1.6.6–§1.6.7 的**选型与范围对照**；journal 的版本兼容行见 [[Fluent journal录制-TUI版本兼容指令set-tui-version]]；录制时自动生成文件名的规则与 Automatic Transcript 细节见既有页 [[Fluent Transcript文件-录制规则与命名]]；journal 读写入口与一般录制约定见既有页 [[Fluent Journal文件-录制与回放规则]]。
- 工作流（Meshing 引导工作流）对标准 journal 的“只记录发生改变的值”和 workflow 命令前缀是另一规则，见 [[Fluent引导工作流-标准journal只记录改动值]]；通配符录入 journal 后的动态回放行为见 [[Fluent引导工作流-通配符录入对journal回放的影响]]。
- 本页不把“journal 只记录成功命令”推广为“transcript 也筛选命令”：原文明确 transcript 记录全部输入输出（`#L11140`）。
- 启动/停止按钮与对话框截图为 UI 截图，不承载本页结论，不嵌入。

## 相关

- [[Fluent文本用户界面-基于Scheme的TUI定义]]：journal 中界面命令为何记为 Scheme 行、TUI 输入如何产生。
- [[Fluent journal录制-TUI版本兼容指令set-tui-version]]：录制 journal 起始自动写入的版本兼容指令。
- [[Fluent文件格式-默认CFF与压缩读写规则]]：Fluent 文件读写约定。
- [[Fluent引导工作流-通配符录入对journal回放的影响]]：工作流模式下 journal 录制通配符与显式项的回放差异。
- [[Fluent Journal文件-录制与回放规则]]：既定 journal 文件录制/回放专页。
- [[Fluent Transcript文件-录制规则与命名]]：既定 transcript 自动命名与路径专页。
- [[Fluent批处理运行与ExitOnError]]：批处理中异常与继续执行的规则。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
