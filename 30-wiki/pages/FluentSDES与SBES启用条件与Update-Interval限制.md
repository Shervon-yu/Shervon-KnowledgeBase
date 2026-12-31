---
type: concept
title: FluentSDES与SBES启用条件与Update-Interval限制
question: Fluent 的 SDES/SBES 在哪些模型和计算类型下可用，Hybrid Model 与亚格子模型怎么选，Update Interval 的取值范围、最优值和限制是什么？
description: 用户指南 §15.16.26：SDES/SBES 仅 3D 瞬态，可用底层为 GEKO、BSL、SST、Transition SST 及配可扩展壁面函数/EWT 的 Realizable k-ε；Hybrid Model 有 SDES、SBES、SBES with UDF；Update Interval 整数 1–10、最优 5，Realizable k-ε 不可用。
aliases: [SDES, SBES, Shielded Detached Eddy Simulation, Stress-Blended Eddy Simulation, Update Interval k omega, Stress Blending, 屏蔽分离涡模拟, 应力混合涡模拟]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.16.26
    lines: "#L63189-#L63220"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentDES底层RANS模型与默认Cdes常数速查]]", "[[FluentELES启用流程-从底层模型到RANS-LES接口]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSDES与SBES启用条件与Update-Interval限制

> 覆盖：《Ansys Fluent User's Guide》§15.16.26–§15.16.27（#L63189-#L63220）

## 定义

SDES（Shielded Detached Eddy Simulation）与 SBES（Stress-Blended Eddy Simulation）是带屏蔽函数的混合 RANS–LES 模型：SBES 通过应力混合在 RANS 与 LES 区间更清晰地过渡；二者在 Fluent 中作为 SRS 选项启用，用于替代较早的 DES/DDES（§15.16.26 `#L63189`–`#L63220`、§15.2.2.2.3 `#L61765`–`#L61769`）。

## P-04 速查表

| 键 / 项目 | 取值 / 默认 | 条件与限制 | 出处 |
|:---|:---|:---|:---|
| 启用入口 | Viscous Model 的 SRS Options 中启用 **Stress Blending (SBES)** 或 **Shielded DES** | 仅 **3D、瞬态** 算例可用 | `#L63189`–`#L63197` |
| 可用底层 RANS 模型 | GEKO、BSL、SST、Transition SST、Realizable k-ε（Realizable 需配 scalable wall functions 或 EWT） | 不在此列表的模型不可用；仅支持基于 ω 方程的 RANS 模型 | `#L63189`–`#L63197`、`#L63213` |
| Hybrid Model | **SDES**（仅屏蔽）、**SBES**（屏蔽 + 应力混合）、**SBES with UDF**（用 `DEFINE_SBES_BF` 自定义分区混合） | SBES-UDF 允许按区域自定义混合函数 | `#L63199`–`#L63203` |
| 亚格子 LES 模型（仅 SBES/SBES-UDF 需选） | Smagorinsky-Lilly、Dynamic Smagorinsky-Lilly、**WALE（推荐）**、WMLES S-Omega | 推荐 WALE：在二维区域涡黏性最低，能让分离剪切层迅速产生三维湍流；SBES + WMLES S-Omega 通常无必要，因为 SBES-WALE 本身可充当 WMLES | `#L63205`–`#L63209` |
| Update Interval k-omega | 整数 **1–10**；**最优值 5**；**Realizable k-ε 不可用** | 含义：每隔多少个时间步更新一次 k、ω 方程与混合函数；动量与 LES 涡黏性每步更新。例：Interval=5 时每第 5 个时间步更新 k、ω | `#L63211`–`#L63217` |
| 推荐离散 | 动量推荐 Bounded Central Differencing（BCD），为默认 | SDES/SBES 推荐设置 | `#L63219` |

## 限制与失效模式

- 仅支持基于 **ω 方程**的 RANS 模型（`#L63213`）。
- **不兼容多相流**模型（`#L63213`）。
- **不兼容自适应时间步长（adaptive time-stepping）**（`#L63213`）。
- 对变密度或动网格，k 与 ω 的时间离散格式会自动切为**一阶**（`#L63213`）。
- 除上述外，SBES 的 RANS 区选择/屏蔽函数依赖局部网格与流场，WALE 亚格子模型推荐与 Update Interval=5 同上（`#L63205`–`#L63217`）。

## 相关

- [[Ansys Fluent User's Guide]]：§15.16.26–§15.16.27 原文。
- [[FluentDES底层RANS模型与默认Cdes常数速查]]：旧版 DES/DDES 的设置。
- [[FluentELES启用流程-从底层模型到RANS-LES接口]]：另一条局部解析路线 ELES。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：SRS Options 之外的同节公共选项。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：SDES/SBES 为何优先于 DES/DDES。
