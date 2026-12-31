---
type: concept
title: FluentSystemCoupling耦合-排错日志文件速查
question: 双向耦合分析失败时 Fluent 运行目录里哪三个文件可用来排查，它们各自记录什么、cortexerror.log 中的示例消息是什么？
description: 依据用户指南 §49.11，以键值表列出 cortexerror.log（历史错误汇总，示例 Negative cell volume）、solution 1.log（当前运行使用的 SC 数据对应边界条件，不追加）与 solution.trn（当前运行完整摘要，最有用）及提交服务请求时附带全部文件的要求。
aliases: [cortexerror.log, solution.trn, troubleshooting system coupling logs]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.11
    lines: "#L133920-#L133931"
related: ["[[FluentSystemCoupling耦合-支持能力与限制]]", "[[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]", "[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-排错日志文件速查

> 覆盖：《Ansys Fluent User's Guide》§49.11 Troubleshooting Two-Way Coupled Analysis Problems（`#L133920-#L133931`）。

## 查询对象与口径

Fluent 运行目录中的文件（独立 Fluent 的 FFF 目录 / Workbench 设计点目录下的 Fluent 目录）可用于排查双向耦合问题（`#L133920-#L133931`）。

## 键值表

| 文件 | 记录内容 | 注意 |
|:--|:--|:--|
| cortexerror.log | 同一运行目录下历次运行中发生的所有错误的历史汇总 | 须区分最近一次运行的消息；示例消息：“Update-Dynamic-Mesh failed. Negative cell volume detected.”（表示网格在该时刻意外失败） |
| solution 1.log | 关于 Fluent 边界条件中哪些用到了来自 System Coupling 的数据 | 该文件从不追加，只含当前运行信息 |
| solution.trn（或其他 transcript 文件） | 当前/最近一次运行演化的完整摘要 | 判断耦合分析失败原因最有用的文件之一；可在 Fluent 问题设置完成时输入命令生成大量调试输出（原文命令位置为空白） |

## 未定项与例外

- 原文要求向 ANSYS 服务人员提交请求时附上上述全部文件（`#L133920-#L133931`）。
- “生成大量调试输出”的 TUI 命令在 md 中缺失，页面不补写。

## 相关

- [[FluentSystemCoupling耦合-Fluent侧设置要点]]：日志与设置的关系。
- [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]：恢复流程。
- [[FluentSystemCoupling耦合-支持能力与限制]]：能力与限制。
