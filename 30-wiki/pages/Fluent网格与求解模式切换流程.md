---
type: concept
title: Fluent网格与求解模式切换流程
question: Fluent 网格模式与求解模式互相切换的操作步骤、方向性前提和进程配置是什么？
description: 依据用户指南 §4.3 与 §4.1.3–4.1.4 的操作流程页：网格→求解点击 Switch to Solution 并转移网格；求解→网格用 switch-to-meshing-mode，仅限 3D 且未读入 mesh/case；切换前先规划进程数，Windows 受固定进程数约束而 Linux 默认 MPI 可增派。
aliases: [Switch to Solution, switch-to-meshing-mode, 模式切换, meshing solution mode switch]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.3
    lines: "#L9368-#L9385"
  - book: Ansys Fluent User's Guide
    section: §4.1.3
    lines: "#L8867-#L8867"
  - book: Ansys Fluent User's Guide
    section: §4.1.4
    lines: "#L8895-#L8895"
related: ["[[Fluent网格与求解模式切换限制]]", "[[Fluent模式切换后的进程数约束]]", "[[Fluent启动命令行关键选项与默认值]]", "[[Fluent许可等级与功能边界]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格与求解模式切换流程

## 目标与前提

在同一个 Fluent 会话内由网格模式转入求解模式，或由求解模式返回网格模式。前提：确认当前方向满足条件、已规划进程数，并了解含非共形界面 case 的已知丢失项。

## 操作步骤

1. **网格 → 求解**：点击窗口左上角 **Switch to Solution**；网格随之转移并读入新的求解会话。切换前按 [[Fluent模式切换后的进程数约束]] 确定进程数。
2. **求解 → 网格**：在文本界面执行 `switch-to-meshing-mode`。前提是当前为 **3D 会话**且**尚未读入任何 mesh 或 case 文件**。
3. **切换后核对**：若 case 含非共形界面，按 [[Fluent网格与求解模式切换限制]] 核对区名、相交 thread 边界条件与悬空 NCI 面。

## 完成判据与注意

- 切换成功的判据：目标模式会话中出现转移后的网格或网格模式命令可用；反向切换须在未读入文件前执行。
- 含 NCI 的 case 经网格模式中转再切回时存在三项设置不完整保留（见限制页）；不要假设设置自动恢复。
- 进程数限制：Windows 切换后不能改变进程数，需更多求解进程须另开会话；Linux 默认 MPI 下切换到求解模式可动态增派进程至 `-t` 指定值。细节与例见 [[Fluent模式切换后的进程数约束]]。
- 本流程只适用于 2024 R2 会话内切换；跨会话传递 mesh/case 文件不受反向切换的“未读文件”条件约束。

## 相关

- [[Fluent网格与求解模式切换限制]]：NCI case 切换后的三项限制。
- [[Fluent模式切换后的进程数约束]]：Windows 与 Linux 的进程数行为。
- [[Fluent启动命令行关键选项与默认值]]：`-meshing/-tm/-t` 启动组合。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
