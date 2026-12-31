---
type: concept
title: Fluent动网格预览-DisplayZoneMotion与PreviewMeshMotion
question: Fluent 动网格的 Display Zone Motion 与 Preview Mesh Motion 两种预览有何区别，各自何时用、有哪些可设输入，为什么预览网格运动前必须先保存 case？
description: 依据 Fluent 2024 R2 §13.6.10，Display Zone Motion 只更新所选 Rigid Body/User-Defined 面 zone 的图形位置（可作六自由度后处理）；Preview Mesh Motion 真实推进节点位置与网格连接，结束后只能重读 case 恢复，故必须先存 case；预览用网格运动并更新界面与监视器。
aliases: [Preview Mesh Motion, Display Zone Motion, 动网格预览, 预览网格运动, 预览区域运动]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.10
    lines: "#L57603-#L57674"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent稳态动网格-与瞬态差异及更新流程]]", "[[Fluent动态区运动-类型与设置口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动网格预览-DisplayZoneMotion与PreviewMeshMotion

## 单点断言

动网格预览有两级，最容易混淆的是**是否真的移动网格**：**Display Zone Motion** 只在图形上更新所选 Rigid Body / User-Defined 面 zone 的位置（可用于六自由度运动的后处理/轨迹查看）；**Preview Mesh Motion** 会真实更新节点位置与网格连接，因此执行前**必须先保存 case**，预览后只能通过重新读入该 case 恢复（§13.6.10，`#L57603-#L57674`）。

## Display Zone Motion

- 输入：Start Time、Time Step、Number of Steps；Preview 开始、Reset 复位。
- Number of Steps 为 0 表示仅将所选面 zone 定位到给定时刻；可显示刚体运动轨迹，用于六自由度后处理。
- 只更新图形，不改变实际网格与求解数据。

## Preview Mesh Motion

- 输入：Number of Time Steps、Time Step Size（启用 In-Cylinder 时自动由 Crank Angle Step Size 与曲轴转速换算）、Display Mesh 与 Display Frequency、Save Picture、Enable Autosave、Update Mesh Interfaces、Update Overset Interfaces、Update Monitors；Preview 或 Apply。
- 预览按网格运动与事件执行，控制台每步打印信息；结束时网格处于运动后的位置。
- 启用 In-Cylinder 时，控制台报告的最大单元扭曲只统计重网格区；全局网格质量应到 General → Report Quality 查看。
- 预览后若需继续正常计算，必须重新读入预览前保存的 case（并视需要读入数据）。

相关：[[Fluent稳态动网格-与瞬态差异及更新流程]]、[[Fluent动态区运动-类型与设置口径]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
