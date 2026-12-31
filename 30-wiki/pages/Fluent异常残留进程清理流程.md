---
type: concept
title: Fluent异常残留进程清理流程
question: Fluent 异常结束后如何找到并执行 cleanup-fluent 脚本清理残留进程，Windows 挂起时如何保留 transcript？
description: 依据用户指南 §4.5 的操作流程页：会话启动时在工作目录生成 cleanup-fluent-<机器名>-<PID> 脚本（无写权限则放 home）；Linux 用 sh 执行，Windows 双击 .bat；正常退出自动删除，异常后用以清理；Windows 挂起要在 DOS 命令行用 taskkill 而非任务管理器以保留 transcript。
aliases: [cleanup-fluent, Fluent残留进程, Fluent process cleanup, taskkill Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.5
    lines: "#L9430-#L9455"
related: ["[[Fluent检查点与保存退出流程]]", "[[Fluent批处理运行与ExitOnError]]", "[[Fluent并行计算与平台MPI限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent异常残留进程清理流程

## 目标与前提

移除异常结束后残留的 Fluent 相关进程。前提：会话异常退出且残留脚本仍在；正常退出时脚本会自动删除。

## 操作步骤

1. **定位 cleanup 脚本**：会话启动时在工作目录生成 `cleanup-fluent-<机器名>-<PID>`（如 `cleanup-fluent-thor-32895`）；若工作目录无写权限则写到 home 目录。
2. **执行脚本**：Linux 用 `sh cleanup-fluent-<机器名>-<PID>` 执行；Windows 双击对应 `.bat` 文件。
3. **确认清理**：异常后执行脚本以清理残留进程；会话关闭后残留的 cleanup 脚本可安全删除。
4. **Windows 会话挂起时**：若想保留完整控制台 transcript，应在 DOS 命令行用 `taskkill` 结束 Fluent，而不是用任务管理器终止应用。

## 完成判据与注意

- 脚本存在且可执行、残留进程退出即完成；Windows 用任务管理器会丢失完整 transcript。
- 正常退出路径不需要手动清理，脚本自动删除。
- 若需要先保存数据，先走 [[Fluent检查点与保存退出流程]]（放置 exit-fluent），再做异常清理。

## 相关

- [[Fluent检查点与保存退出流程]]：保存后退出与未保存退出确认。
- [[Fluent批处理运行与ExitOnError]]：批处理异常退出行为。
- [[Fluent并行计算与平台MPI限制]]：并行进程与 MPI 故障。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
