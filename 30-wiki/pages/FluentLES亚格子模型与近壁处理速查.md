---
type: concept
title: FluentLES亚格子模型与近壁处理速查
question: Fluent 的 LES 有哪些亚格子尺度模型，默认选哪个，各模型的 Dynamic Stress、Dynamic Energy/Scalar Flux 选项和近壁处理默认/推荐项是什么？
description: 用户指南 §15.13：LES 亚格子模型有 Smagorinsky-Lilly、WALE（默认）、WMLES、WMLES S-Omega、Kinetic-Energy Transport；Smagorinsky 可选 Dynamic Stress 及依赖它的通量项，KET 可选动态能量/标量通量；近壁默认 Kader，推荐 Harmonic r+ blending。
aliases: [LES, subgrid-scale model, WALE, Smagorinsky-Lilly, WMLES S-Omega, KET, Dynamic Stress, Harmonic blending, 亚格子模型, LES近壁处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.13
    lines: "#L62651-#L62700"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]", "[[FluentSRS空间离散选型-CD与BCD]]", "[[FluentLES统计稳态模拟流程-初始化到统计采样]]", "[[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]", "[[FluentELES启用流程-从底层模型到RANS-LES接口]]"]
supersedes: []
updated: 2026-12-31
---

# FluentLES亚格子模型与近壁处理速查

> 覆盖：《Ansys Fluent User's Guide》§15.13（#L62651-#L62700）

## 定义

LES 在 Viscous Model 对话框中选择 Large Eddy Simulation（仅 3D）后，需要选定**亚格子尺度（SGS）模型**来模化小于网格尺度的湍流，并选择近壁处理方式（§15.13 `#L62651`–`#L62700`）。

## P-04 速查表

### 亚格子模型

| 模型 | 默认/选项说明 | 出处 |
|:---|:---|:---|
| Smagorinsky-Lilly | 可启用 **Dynamic Stress**；启用 Dynamic Stress 后才能启用 **Dynamic Energy Flux** 与 **Dynamic Scalar Flux** | `#L62659`–`#L62667` |
| WALE | **默认亚格子模型**；适合壁面附近含层流/转捩的复杂剪切流 | `#L62655`、`#L62657` |
| WMLES | 壁面模化 LES；用于高 Re 壁面流动 | `#L62657` 及 §15.2.2.1 |
| WMLES S-Omega | 壁面模化 LES 的 S-Omega 变体 | `#L62657` |
| Kinetic-Energy Transport（KET） | 可启用 Dynamic Energy Flux、Dynamic Scalar Flux | `#L62663`–`#L62667` |

- **Dynamic Fvar**：当 Species 对话框中选择了 Non-Premixed 或 Partially Premixed Combustion 时，所有亚格子模型都可用 Dynamic Fvar（动态混合分数方差）（`#L62669`–`#L62673`）。
- **仅 Smagorinsky-Lilly 系**支持 Dynamic Stress（以及依赖它的两个动态通量选项），其他模型不提供该组合（`#L62659`–`#L62667`）。

### 近壁处理（LES Near-Wall Treatment）

| 选项 | 状态 | 出处 |
|:---|:---|:---|
| Kader blending Wall Functions | **当前默认** | `#L62679`–`#L62691` |
| Harmonic blending based on r+ | **推荐选项** | `#L62679`–`#L62691` |
| Werner-Wengle Wall Treatment | 可用；TUI 可用 `define/models/viscous/near-walltreatment/werner-wengle-wall-fn?` 启用 | `#L62693`–`#L62695` |

Harmonic blending 的 TUI 命令为 `define/models/viscous/near-walltreatment/harmonic-blend-rplus-wf?`（`#L62691` 附近）。FLUENT 文档指出 Kader blending 是当前默认，但推荐基于 r+ 的 Harmonic blending（`#L62681`–`#L62691`）。

## 适用范围与边界

- 选定亚格子模型后还需设置动量离散等数值选项，见 [[FluentSRS空间离散选型-CD与BCD]]；LES 时间步与求解初始化见 [[FluentLES统计稳态模拟流程-初始化到统计采样]]、[[FluentSRS时间步-CFL小于1的建议判据]]。
- 本节列出的是 LES 的亚格子模型；ELES 的 Embedded Subgrid-Scale Model 选项与 LES 相似但多了 Dynamic Smagorinsky，且默认同为 WALE，见 [[FluentELES启用流程-从底层模型到RANS-LES接口]]。
- 网格的壁面解析/WMLES 要求见 [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]；DES/SDES 下的亚格子模型清单见 [[FluentSDES与SBES启用条件与Update-Interval限制]]。
- 近壁处理的通用原理与 RANS 的 y+-insensitive 处理见 [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.13 原文。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：LES/WMLES 选型。
- [[FluentSRS空间离散选型-CD与BCD]]：LES 动量离散。
- [[FluentLES统计稳态模拟流程-初始化到统计采样]]：LES 求解步骤。
- [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]：近壁网格。
- [[FluentELES启用流程-从底层模型到RANS-LES接口]]：ELES 子模型选项。
