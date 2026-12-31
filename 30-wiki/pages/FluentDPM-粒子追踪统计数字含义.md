---
type: concept
title: FluentDPM-粒子追踪统计数字含义
question: Fluent 在耦合 DPM 计算或稳态轨迹图形后处理时于控制台打印的 "number tracked…" 统计应如何解读，默认报告哪些事件、能否改、Track 按钮有什么用？
description: 依据 Fluent 2024 R2 用户指南 §24.9.2（P-01 单点断言）：两相耦合 DPM 计算或稳态颗粒轨迹图形后处理时，控制台打印追踪统计；这些数字是数值包裹（numerical parcels）经历的事件，不应作为有物理意义的信息（数值包裹可代表不同数量的颗粒相）；
aliases: [number tracked, particle tracking statistics, tracking-statistics text command, Track button]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L82835-#L82845"
related: ["[[FluentDPM-轨迹归宿类型速查]]", "[[FluentDPM-轨迹绘图选项与样式速查]]", "[[FluentDPM-离散相后处理功能总览]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-粒子追踪统计数字含义

> 覆盖：《Ansys Fluent User's Guide》§24.9.2（#L82835-#L82845）。页型：P-01 断言页。

## 单点断言

控制台打印的追踪统计数字只报告**数值包裹（numerical parcels）可能经历的事件次数，不应被视为有物理意义的信息**——因为一个数值包裹可代表不同数量的颗粒相（`#L82837-#L82839`）。

## 依据与操作

- **何时打印**：两相耦合 DPM 计算期间，或对稳态颗粒轨迹做图形后处理（§24.9.1）时，Fluent 在控制台打印追踪统计（`#L82837`）。
- **状态说明**：各数字对应颗粒状态（fate）的定义见 Trajectory Fates，见 [[FluentDPM-轨迹归宿类型速查]]（`#L82841`）。
- **默认范围**：默认只报告**至少发生过一次**的事件；可用 TUI **`define/models/dpm/numerics/tracking-statistics`** 修改该行为（`#L82843`）。
- **只追踪不显示**：点击 Particle Tracks 对话框底部的 **Track** 按钮，可在不显示轨迹的情况下追踪颗粒并列报（`#L82845`）。

## 相关

- [[FluentDPM-轨迹归宿类型速查]]：Escaped/Incomplete/Trapped/Evaporated/Aborted 等宿命定义。
- [[FluentDPM-轨迹汇总报告设置与存储规则]]：Summary 报告。
- [[FluentDPM-逐步行轨迹报告设置流程]]：Step by Step 报告。
