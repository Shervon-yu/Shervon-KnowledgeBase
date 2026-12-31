---
type: concept
title: Fluent电池-后处理变量-CHT与电路网络速查
question: Fluent MSMD 电池后处理中，CHT Coupling/FMU-CHT 与 Circuit Network 两种求解方法分别在 Battery Variables 下提供哪些变量，哪些始终可用、哪些需启用 Enable Joule Heat in Passive Zones？
description: Battery Variables 类别下：CHT/FMU-CHT 提供 Potential Field、Current Magnitude、Electrical Conductivity、Total Heat Source、X/Y/Z Current Density in Battery。
aliases: [Battery Variables, CHT Coupling postprocessing, Circuit Network postprocessing, Network Voltage, Total Heat Source]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98452-#L98499"
related: ["[[Fluent电池-后处理变量-MSMD核心场与热源速查]]", "[[Fluent电池-后处理变量-P2D膨胀与热滥用速查]]", "[[FluentMSMD电池模型-求解方法与ROM子步设置]]", "[[Fluent电池-CHT与FMU-CHT耦合热源设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-后处理变量-CHT与电路网络速查

> 覆盖：§31.2.9 Postprocessing the MSMD Battery Model 中 CHT 与 Circuit Network 两类方法（#L98452-#L98499）

后处理在标准 Fluent 量与 **Battery Variables…** 类别下模型相关变量中进行 #L98454。

## CHT Coupling 与 FMU-CHT Coupling

| 变量 | 是否始终可用 | 出处 |
|:---|:---|:---:|
| Potential Field | 仅启用 Enable Joule Heat in Passive Zones | #L98456-#L98474 |
| Current Magnitude | 同上 | #L98458；#L98474 |
| Electrical Conductivity | 同上 | #L98462；#L98474 |
| Total Heat Source | **始终可用** | #L98464；#L98474 |
| X Current Density in Battery | 仅启用 Enable Joule Heat in Passive Zones | #L98466；#L98474 |
| Y Current Density in Battery | 同上 | #L98470；#L98474 |
| Z Current Density in Battery | 同上 | #L98472；#L98474 |

## Circuit Network

| 变量 | 是否始终可用 | 出处 |
|:---|:---|:---:|
| Potential Field | 仅启用 Enable Joule Heat in Passive Zones | #L98476-#L98498 |
| Current Magnitude | 同上 | #L98478；#L98498 |
| Electrical Conductivity | 同上 | #L98482；#L98498 |
| Network Current | **始终可用** | #L98484；#L98498 |
| Network Voltage | **始终可用** | #L98486；#L98498 |
| Network State of Charge | **始终可用** | #L98488；#L98498 |
| Total Heat Source | **始终可用** | #L98490；#L98498 |
| X Current Density in Battery | 仅启用 Enable Joule Heat in Passive Zones | #L98492；#L98498 |
| Y Current Density in Battery | 同上 | #L98494；#L98498 |
| Z Current Density in Battery | 同上 | #L98496；#L98498 |

## 相关

- [[Fluent电池-后处理变量-MSMD核心场与热源速查]]
- [[Fluent电池-后处理变量-P2D膨胀与热滥用速查]]
- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
