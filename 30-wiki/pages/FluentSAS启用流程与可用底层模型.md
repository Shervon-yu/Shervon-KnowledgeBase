---
type: concept
title: FluentSAS启用流程与可用底层模型
question: Fluent 的 Scale-Adaptive Simulation（SAS）如何与 SST 或其他 omega 基 URANS 模型组合启用，可用底层模型有哪些，动量离散默认用什么？
description: 用户指南 §15.11：SAS 用于非定常湍流，可与多数 ω 基 URANS 组合；用 SST 时直接在 Model 列表选 Scale-Adaptive Simulation (SAS)，其他模型（Standard/BSL k-ω、GEKO、Transition SST、WJ-BSL-EARSM、ω 基 RSM）先选底层再在 SRS Options 启用；动量推荐 BCD 且为默认。
aliases: [SAS setup, Scale-Adaptive Simulation, SAS with SST, SAS with k-omega, Scale-Resolving Simulation Options, 尺度自适应模拟]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.11
    lines: "#L62451-#L62474"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[FluentSRS空间离散选型-CD与BCD]]", "[[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]", "[[Fluent代数与间歇转捩模型启用选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSAS启用流程与可用底层模型

> 覆盖：《Ansys Fluent User's Guide》§15.11（#L62451-#L62474）

## 定义

Scale-Adaptive Simulation（SAS）是一种模拟非定常湍流的方法，可与大多数基于 ω 的 URANS 湍流模型组合（§15.11 `#L62453`、`#L62461`）。本页是 SAS 的启用流程与底层模型清单（P-02）。

## P-02 启用流程

| 步骤 | 操作 | 底层模型 / 条件 | 出处 |
|:---|:---|:---|:---|
| 1. 选择路线 | **路线 A（SST）**：直接在 Viscous Model 对话框的 **Model** 列表选 **Scale-Adaptive Simulation (SAS)**；**路线 B（其他 ω 基 URANS）**：先在 Model 列表选对应底层模型，再在 **Scale-Resolving Simulation Options** 组启用 **Scale-Adaptive Simulation (SAS)** | 路线 A 只针对 SST k-ω；路线 B 适用于下列其他模型 | `#L62453`、`#L62461` |
| 2. 可用底层模型（路线 B） | **Standard k-ω、BSL k-ω、Generalized k-ω（GEKO）、Transition SST、WJ-BSL-EARSM、基于 ω 的雷诺应力模型（RSM）** | 不含 ε 基 RANS、SA、LES；SAS 与多数 ω 基 URANS 兼容 | `#L62461` |
| 3. 动量离散 | 推荐 **Bounded Central Differencing（BCD）**，且为 SAS 的默认设置 | 在 Solution Methods 任务页可见 | `#L62471` |
| 4. 近壁处理 | 使用底层湍流模型自带的 **y⁺-insensitive wall treatment** | 不在 SAS 层单独选择壁面函数 | `#L62473` |

## 判据 / 检查

- 选择后确认 Viscous Model 的 Model 显示为 SAS（路线 A）或 SRS Options 中 SAS 已勾选（路线 B）（`#L62453`、`#L62461`）。
- Solution Methods 动量应为 BCD（默认）；若模型为 SST 但需要其他底层（如 Transition SST），走路线 B 而非路线 A（`#L62461`–`#L62471`）。

## 边界与注意

- SAS 的时间推进、时间步 CFL 与网格要求与一般 SRS 相同，见 [[FluentSRS时间步-CFL小于1的建议判据]] 及 [[FluentSRS空间离散选型-CD与BCD]]。
- SAS 与 DES/SDES/SBES 的定位差异见 [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]；ω 基 RSM 的底层子模型见 [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]。
- SAS 可作为代数/间歇转捩模型的挂载底层（仅 BSL/SST 组合），见 [[Fluent代数与间歇转捩模型启用选项速查]]。
- 图15.20、图15.21 为 UI 对话框截图，不引用。

## 相关

- [[Ansys Fluent User's Guide]]：§15.11 原文。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：SAS 在 SRS 家族中的定位。
- [[FluentSRS空间离散选型-CD与BCD]]：BCD 推荐与默认。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：公共选项。
- [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]：ω 基 RSM。
- [[Fluent代数与间歇转捩模型启用选项速查]]：可挂接转捩选项。
