---
type: concept
title: FluentDES底层RANS模型与默认Cdes常数速查
question: Fluent 的 DES 可以基于哪些 RANS 模型启用，各底层模型的 Cdes 默认常数和专属选项是什么？
description: 用户指南 §15.12：DES 可用底层 RANS 模型为 SA、Realizable k-ε、SST k-ω、BSL k-ω、Transition SST；Cdes 默认值 SA 为 0.65，Realizable k-ε、SST、BSL 均为 0.61（Transition SST 该节未给数值）；推荐使用 BCD 动量离散。
aliases: [DES, Detached Eddy Simulation, Cdes, Spalart-Allmaras DES, SST DES, DDES, 分离涡模拟, 默认常数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.12
    lines: "#L62475-#L62650"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]", "[[FluentSDES与SBES启用条件与Update-Interval限制]]", "[[FluentLES亚格子模型与近壁处理速查]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDES底层RANS模型与默认Cdes常数速查

> 覆盖：《Ansys Fluent User's Guide》§15.12（#L62475-#L62650）

## 定义

DES（Detached Eddy Simulation）把底层 RANS 模型在部分区域切换为 LES 模式；Fluent 中 DES 通过给底层 RANS 模型添加 DES 选项启用，并有一个可调常数 **Cdes** 进入长度尺度（§15.12 `#L62475`–`#L62483`）。本节推荐 DES 的动量离散使用 Bounded Central Differencing（BCD），且这是默认设置（`#L62483`）。

## 速查表：底层模型、Cdes 默认值、选项

| 底层 RANS 模型 | Cdes 默认值 | 启用入口 / 专属选项 | 出处 |
|:---|:---|:---|:---|
| **Spalart-Allmaras（SA）** | **0.65**（可在 Model Constants 修改） | 先选 DES 再选 SA；选项：vorticity-based 或 strain/vorticity-based production、Delayed DES、viscous heating、curvature correction | `#L62487`–`#L62497` |
| **Realizable k-ε** | **0.61** | 在 Realizable k-ε 上启用 DES；选项：DDES、viscous heating、compressibility；EWT 始终启用 | `#L62523`–`#L62535` |
| **SST k-ω** | **0.61** | 在 SST 上启用 DES；选项：low-Re corrections、near-wall treatment、DDES、viscous heating、curvature correction、production limiters、Intermittency Transition；启用 Delayed DES 后可选 shielding functions F1、F2、DDES、IDDES | `#L62539`–`#L62557` |
| **BSL k-ω** | **0.61** | 选 k-omega→BSL→DES；选项：low-Re corrections、near-wall、DDES、viscous heating、curvature correction、compressibility、production limiters、Intermittency；shielding functions 同 SST | `#L62563`–`#L62577` |
| **Transition SST** | 该节未给出数值（不编造） | 在 Transition SST 上启用 DES；可启用 Delayed DES，再选择 Shielding Functions；底层采用 y+-insensitive 近壁处理 | `#L62585`–`#L62595` |

## 关键补充

- **TUI 长度尺度修正开关**：`/define/models/viscous/detached-eddy-simulation?` 可用于设置“只修改 ν_t 方程中的破坏项长度尺度”，默认是修改 ν_t 方程中所有长度尺度（`#L62497` 附近）。
- **DDES / shielding**：DES-SST 与 DES-BSL 在启用 Delayed DES 后才能选择 shielding functions；Shifted/Improved DDES 的具体函数定义见 §15.16.27。推荐使用重新标定的 DDES 函数（见 [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]）。
- **Cdes 的模型依赖**：不要把 SA 的 0.65 套到其他模型；不同底层模型分别使用各自默认值（`#L62487`、`#L62523`、`#L62539`、`#L62563`）。
- **已被取代**：Fluent 中 DES/DDES 已被 SDES/SBES 取代，后两者推荐优先，见 [[FluentSDES与SBES启用条件与Update-Interval限制]]（§15.2.2.2.3）。

## 适用范围与边界

- 本节只覆盖 DES 的底层模型与默认常数/选项；DES 与 DDES 的区别、灰色区问题见 [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]。
- 选项可用性受底层 RANS 模型限制：例如 Transition SST 的 DES 专属近壁/修正选项与 SST 不完全相同；启用前请以 Viscous Model 对话框显示为准。
- SDES/SBES 的 H 模型选择、WALE 亚格子与 Update Interval 不在本页，见对应页；LES 亚格子模型见 [[FluentLES亚格子模型与近壁处理速查]]。
- Fluent 同时提供 DES-Transition SST；若底层为 EWT/ε 基 DES，其近壁限制见 §15.17 壁面粗糙度禁用范围页。

## 相关

- [[Ansys Fluent User's Guide]]：§15.12 原文。
- [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]：DES 底层清单不含 RSM，RSM 另有自己的子模型。
- [[FluentSDES与SBES启用条件与Update-Interval限制]]：DES 的替代者与升级选项。
- [[FluentLES亚格子模型与近壁处理速查]]：LES 侧亚格子模型。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：DES/DDES 的机制与取舍。
