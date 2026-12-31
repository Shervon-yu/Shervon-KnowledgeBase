---
type: concept
title: Fluent批处理ExitOnError退出码与Batch Options默认值
question: Fluent Batch Options 三项默认值是什么，启用 Exit on Error 后正常结束、命令错误、许可错误分别返回什么值，有哪些例外？
description: 依据用户指南 §4.2.3 的查表页：Confirm File Overwrite 默认开、Hide Questions 默认关、Exit on Error 默认关；启用后正常到尾返回 0，脚本文本命令错误与类型错误输入返回 1，许可错误返回 2；非法文本命令不退出；Windows 须用 -wait 才取得到退出行为，设置不随 case 保存。
aliases: [Batch Options defaults, Exit on Error exit code, Fluent批处理退出码]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.2
    lines: "#L9332-#L9366"
related: ["[[Fluent批处理运行与ExitOnError]]", "[[Fluent启动命令行关键选项与默认值]]", "[[Fluent许可等级与功能边界]]", "[[Fluent检查点与保存退出流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent批处理ExitOnError退出码与Batch Options默认值

## 查询对象与口径

本页按“选项名”和“运行结果”查 Fluent 批处理设置与退出码，依据 2024 R2 用户指南 §4.2.3。入口为 File → Batch Options...；文本命令入口为 `file → set-batch-options`，三项可任意组合、随时开关。退出码行为在**启用 Exit on Error 并经命令行或 journal 批处理运行**时生效。

## 键值表

### Batch Options 默认值

| 选项 | 含义 | 默认 |
|:--|:--|:--|
| Confirm File Overwrite | 覆盖文件前是否确认 | 开 |
| Hide Questions | 隐藏 Question 对话框 | 关 |
| Exit on Error | 出错时自动退出批处理 | 关（禁用） |

### Exit on Error 的结果→返回值

| 运行结果 | 返回值与行为 |
|:--|:--|
| journal 正常执行到末尾 | 退出，返回值 **0** |
| 脚本文本命令执行返回错误 | 退出，返回值 **1** |
| 文本命令收到类型错误的意外输入 | 退出，返回值 **1** |
| 许可错误 | 退出，返回值 **2** |
| 输入非法（invalid）文本命令 | **不退出**，继续处理下一条输入 |

## 例外与未定项

- Windows 下必须用 `-wait` 启动 Fluent 才能取到上述退出行为；`-hidden` 在 §4.2.2 被描述为类似 `-wait` 且完全隐藏、非交互。
- **批处理设置不随 case 文件保存**，只对当前会话有效；会话中再读入 mesh/case 也不改变它。journal 应在开头显式启用所需选项。
- 原书对非法文本命令未给退出码，只明示“不退出”；不要把它当作成功码 0。

## 相关

- [[Fluent批处理运行与ExitOnError]]：输入文件、启动方式与操作步骤。
- [[Fluent启动命令行关键选项与默认值]]：`-g/-i/-wait/-hidden`。
- [[Fluent许可等级与功能边界]]：批处理求解需 Premium 及以上。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
