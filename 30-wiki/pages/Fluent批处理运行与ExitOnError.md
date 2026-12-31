---
type: concept
title: Fluent批处理运行与ExitOnError
question: Fluent 批处理（后台）运行的操作步骤、输入文件要求、启动方式和完成检查是什么，Exit on Error 如何配合？
description: 依据用户指南 §4.2 的操作流程页：输入文件只能含 TUI 命令、注释以分号开头；Linux 用 fluent -g 重定向和后台符，Windows 用 -i/-wait/-hidden；Batch Options 三项默认值与 Exit on Error 退出码另见查表页；批处理设置不随 case 保存，批处理求解需 Premium 及以上许可。
aliases: [Fluent batch mode, Exit on Error, Batch Options, 后台运行, journal 批处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.2
    lines: "#L9248-#L9367"
  - book: Ansys Fluent User's Guide
    section: §1.2
    lines: "#L7589-#L7589"
related: ["[[Fluent批处理ExitOnError退出码与Batch Options默认值]]", "[[Fluent启动命令行关键选项与默认值]]", "[[Fluent检查点与保存退出流程]]", "[[Fluent许可等级与功能边界]]", "[[Fluent CFD分析流程与规划检查表]]", "[[Ansys产品改进计划的数据范围与退出]]", "[[Ansys Fluent User's Guide]]", "[[Fluent写Case与Data文件-扩展名与压缩规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent批处理运行与ExitOnError

## 目标与前提

用批处理/后台模式从文件读入命令、把输出写入文件，完成无需人员在场的迭代计算并保留残差等计算历史。前提：准备纯文本 TUI 命令的 journal；批处理求解要求 **Premium 及以上许可**。问题设置、初步计算与后处理一般仍用交互模式。

## 操作步骤

1. **编写输入文件**：可用既有 journal 或文本编辑器编写的命令文件；**只能包含文本界面（TUI）命令**，批处理期间 GUI 被禁用。注释行必须以 `;`（分号）开头；命令可用别名 `it`＝`/solve/iterate`、`rc`＝`/file/read-case`、`wd`＝`/file/write-data`；以 `/` 开头从顶层文本菜单解析，无别名者写完整路径（如 `/solve/initialize/initialize-flow`）。
2. **按平台启动**：Linux 用 `fluent -g` 配合输入/输出重定向与 `&` 后台执行，`-g` 表示无 GUI 无图形；Windows 用 `-g`（最小化到任务栏）、`-i journal`、`-wait`（脚本等待 Fluent 结束）或 `-hidden`（类似 `-wait` 且完全隐藏、非交互）。
3. **设置批处理选项**：打开 File → Batch Options...，按需配置 Confirm File Overwrite、Hide Questions、Exit on Error；也可在文本命令入口 `file → set-batch-options` 设置，三项可任意组合、随时开关。默认值与退出码见 [[Fluent批处理ExitOnError退出码与Batch Options默认值]]。
4. **获取 transcript 与退出状态**：Windows 后台要得到 transcript 输出文件，journal 中须含写 transcript 的命令。启用 Exit on Error 并经命令行或 journal 批处理运行时，按退出码表判断状态；Windows 必须用 `-wait` 启动才能取到该退出行为。

## 完成判据与注意

- 批处理正常跑完应得到预期输出文件与可核对的 transcript；退出码与出错行为见查表页。
- **批处理设置不随 case 文件保存**，只对当前会话有效；会话中再读入 mesh/case 也不改变它。journal 应在开头显式启用所需选项。
- 原书 Linux/Windows 的具体提交命令与示例输入文件多处为图片或缺失行，本页只重建文字可证部分；缺失命令不补写。

## 相关

- [[Fluent批处理ExitOnError退出码与Batch Options默认值]]：三项默认值、0/1/2 退出码与非法命令例外。
- [[Fluent启动命令行关键选项与默认值]]：`-g/-gr/-gu/-i/-command` 等启动选项。
- [[Fluent检查点与保存退出流程]]：长算中断保存与退出。
- [[Ansys产品改进计划的数据范围与退出]]：批处理会话同样被该计划统计。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
