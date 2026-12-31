---
type: concept
title: FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制
question: Fluent 的侵蚀-动态网格耦合模拟为什么只能用于稳态流，允许使用哪两个启动入口，为什么不能从 Run Calculation 页或 solve/iterate 启动？
description: 依据 Fluent 2024 R2 用户指南 §24.5，说明侵蚀-动态网格耦合由准稳态方法实现故仅适用于稳态流；只能经 Erosion Dynamic Mesh Coupling Setup 对话框或 define/models/dpm/erosion-dynamic-mesh/run-simulation 启动，不能从 Run Calculation 或 solve/iterate 启动。
aliases: [Erosion Dynamic Mesh Coupling Setup, run-simulation, steady-only, solve/iterate unsupported]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.5
    lines: "#L81340-#L81342"
related: ["[[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]", "[[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]", "[[FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制

> 覆盖：《Ansys Fluent User's Guide》§24.5（#L81340-#L81342）

## 结论

侵蚀-动态网格耦合**仅可用于稳态流**，并且**不能**从常规 Run Calculation 页或 `solve/iterate` 启动。它有两个专用入口（`#L81340-#L81342`）：

1. **对话框入口**：Erosion Dynamic Mesh Coupling Setup 对话框（点击 **Run...**；设置入口为 Setup → Models → Discrete Phase → Erosion Dynamic Mesh Edit...）（`#L81346-#L81348`、`#L81476`）。
2. **TUI 入口**：`define/models/dpm/erosion-dynamic-mesh/run-simulation`（`#L81342`、`#L81480`）。

## 依据

- **为何仅稳态**：该模型以准稳态方法实现，即每个时间步内流动与颗粒侵蚀按稳态求解、网格按物理时间步更新（`#L81290-#L81292`），所以限制为稳态流（`#L81340`）。
- **为何不能用常规求解命令**：原文明确该耦合只能通过上述对话框或文本命令运行，Run Calculation 页与 `solve/iterate` 不启动该耦合循环（`#L81342`、`#L81480`）。

## 操作提示

- 运行前确认 General 页 Solver 为 **Steady**，且壁面已启用 erosion/accretion（`#L81334`）。
- 若误从 Run Calculation 启动，不会得到本耦合的侵蚀-变形循环；完整设置与启动步骤见 [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]。

## 相关

- [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]]：完整准备、设置与运行步骤。
- [[FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式]]：准稳态定义与式 24.13。
- [[FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取]]：专用入口启动后的循环与停止判据。
