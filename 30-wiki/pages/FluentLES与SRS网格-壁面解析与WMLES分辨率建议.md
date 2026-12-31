---
type: concept
title: FluentLES与SRS网格-壁面解析与WMLES分辨率建议
question: Fluent 做壁面解析 LES 与 WMLES/IDDES/SBES 时，近壁网格的壁面单位和边界层内节点数有哪些建议值？
description: 用户指南 §15.2.3.1：壁面解析 LES 推荐通道流 Δx+≈40、Δy+≈1、Δz+≈20，复杂几何无主流/展向之分时 Δx+≈20、Δy+≈1、Δz+≈20；IDDES/SBES 的 WMLES 模式可放宽为 Δx≈Δz≈(0.05–0.1)δ、Δy+≈1 且边界层内约 30 个节点，八叉树网格最低每边界层体积 5×5×5。
aliases: [wall-resolved LES mesh, WMLES mesh, Delta x plus, WFLES, 壁面解析LES, 壁面模化LES网格]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.2.3.1
    lines: "#L61785-#L61793"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentRANS网格-剪切层至少约10个法向单元]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]", "[[FluentLES统计稳态模拟流程-初始化到统计采样]]", "[[FluentSRS时间步-CFL小于1的建议判据]]"]
supersedes: []
updated: 2026-12-31
---

# FluentLES与SRS网格-壁面解析与WMLES分辨率建议

> 覆盖：《Ansys Fluent User's Guide》§15.2.3.1（#L61785-#L61793）

## 定义

壁面边界层在 SRS 中可能处于三种模式：RANS 模式、壁面解析 LES（wall-resolved LES）模式或壁面模化 LES（WMLES）模式；用户指南提醒**只有 IDDES 和 SBES 能可靠地以 WMLES 模式运行**（`#L61787`）。不同模式对近壁网格的尺度要求不同（`#L61789`–`#L61793`）。

## 判据 / 取值

| 模式 | 建议网格尺度 | 备注 | 出处 |
|:---|:---|:---|:---|
| RANS 模式 | 同常规 RANS 模型要求 | 见 [[FluentRANS网格-剪切层至少约10个法向单元]] | `#L61789` |
| 壁面解析 LES（通道类有流向/展向之分） | Δx+ ≈ 40，Δy+ ≈ 1，Δz+ ≈ 20 | 壁面单位无量纲网格间距 | `#L61789` |
| 壁面解析 LES（复杂几何，无明确流向/展向之分） | Δx+ ≈ 20，Δy+ ≈ 1，Δz+ ≈ 20 | 同上，流向/展向均取更严的 20 | `#L61789` |
| IDDES / SBES 的 WMLES 模式 | Δx ≈ Δz ≈ (0.05–0.1)δ；Δy+ ≈ 1；边界层内约 30 个节点 | 网格不再按壁面摩擦速度缩放，而按边界层厚度 δ 缩放 | `#L61791` |
| 八叉树（octree）类网格用于壁面函数型 LES | 边界层内最低 **5×5×5 单元 / 边界层体积** | 八叉树在边界层内接近各向同性均匀，适合 WFLES | `#L61793` |

## 适用范围与边界

- 本节网格建议适用于 LES/DES 类 SRS 方法；不能直接套用到 RANS 或转捩模型的低 Re 网格（转捩模型要求见 §15.2.1.6 `#L61659`–`#L61663`）。
- “只有 IDDES 与 SBES 可靠运行 WMLES 模式”是模型能力边界（`#L61787`）；LES、WMLES、SAS、DES、SDES、SBES 的机制与选型见 [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]。
- 时间推进还受 CFL 建议约束，见 [[FluentSRS时间步-CFL小于1的建议判据]]；统计采样运行流程见 [[FluentLES统计稳态模拟流程-初始化到统计采样]]。
- 上述推荐值用于壁面单位定义；八叉树网格常规生成质量另见网格质量页 [[Fluent网格质量评价指标]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.2.3.1 原文。
- [[FluentRANS网格-剪切层至少约10个法向单元]]：RANS 网格法向单元数要求。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：哪些模型支持 WMLES 模式。
- [[FluentLES统计稳态模拟流程-初始化到统计采样]]：LES 求解步骤。
- [[FluentSRS时间步-CFL小于1的建议判据]]：时间步建议。
