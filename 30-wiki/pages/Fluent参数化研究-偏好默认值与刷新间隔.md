---
type: concept
title: Fluent参数化研究-偏好默认值与刷新间隔
question: File → Fluent Preferences → Parametric Study 中 Write Data、Capture Report Data、自动保存、自动刷新及刷新间隔、布局选项的默认值是什么？
description: 依据用户指南 §46.9：Write Data by Default 默认未勾选；Capture Simulation Report Data by Default 默认勾选；Auto Refresh 间隔默认 10 s、最小 5 s；另有逐点自动保存、自动刷新开关及 Show Current Case Parameters/Parametric Study View 布局开关。
aliases: [Fluent Parametric Study preferences, Write Data by Default, Auto Refresh Interval Fluent, Capture Simulation Report Data by Default]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.9
    lines: "#L126621-#L126652"
related:
  - "[[Fluent参数化研究-设计点表与CSV导入导出]]"
  - "[[Fluent参数化研究-界面控件与状态]]"
  - "[[Fluent参数化研究-更新方式与并行更新]]"
  - "[[Fluent参数化研究-项目管理与当前参数表]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-偏好默认值与刷新间隔

> 覆盖：《Ansys Fluent User's Guide》§46.9 Preferences（`#L126621-#L126652`）。

## 断言

路径：`File → Fluent Preferences → Parametric Study`。

| 偏好项 | 作用 | 默认/约束 |
|:---|:---|:---|
| `Write Data by Default` | 新建/导入设计点的 `Write Data` 列默认勾选，更新全部时保存数据 | **默认未勾选**（新建点不写数据） |
| `Capture Simulation Report Data by Default` | 默认勾选 `Capture Simulation Report Data`，更新时捕获报告数据 | **默认勾选** |
| `Save Project After Every Design Point Update` | 每个设计点更新完成后自动保存项目 | 开关 |
| `Auto Refresh of Design Point Status` | 按间隔自动刷新设计点状态；分布式并行更新须开启 | 开关 |
| `Auto Refresh Interval` | 自动刷新间隔 | **默认 10 s，最小 5 s**；可按案例/迭代次数/核数调整 |
| Layout Options → `Show Current Case Parameters` | 显示 Current Case Parameters 表 | 开关 |
| Layout Options → `Show Parametric Study View` | 在 Outline 显示 Parametric Study View | 开关 |

## 适用边界

- 两个 `By Default` 偏好只决定**新建/导入**设计点的初值；已有设计点仍以表中各行勾选为准（§46.6.5）。
- 自动刷新只在启用开关后按间隔进行；Concurrent Remote 分布式运行时必须开启（§46.6.2）。
- 偏好通用存储/作用范围见 [[Fluent偏好设置-作用范围与存储位置]]（若库内已有）。

## 相关

- [[Fluent参数化研究-设计点表与CSV导入导出]]：CSV 控制列初值与表列。
- [[Fluent参数化研究-界面控件与状态]]：状态与刷新。
- [[Fluent参数化研究-更新方式与并行更新]]：分布式更新要求自动刷新。
- [[Fluent参数化研究-项目管理与当前参数表]]：Current Case Parameters。
- [[Ansys Fluent User's Guide]]：本页出处章。
