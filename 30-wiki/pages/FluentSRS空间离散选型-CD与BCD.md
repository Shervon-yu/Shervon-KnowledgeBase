---
type: concept
title: FluentSRS空间离散选型-CD与BCD
question: Fluent 做 SRS（LES/SAS/DES 等）时，动量方程的空间离散该选纯中心差分 CD 还是有界中心差分 BCD，各自代价是什么？
description: 用户指南 §15.2.4.2：纯中心差分（CD）数值耗散最小、解析小尺度最准，但可能产生棋盘式非物理振荡，对网格质量与 CFL 要求高；有界中心差分（BCD）略具耗散但更稳健，是复杂工程 SRS 的常用折中，在网格/时间步不理想时反而比 CD 更准。
aliases: [Central Differencing, Bounded Central Differencing, CD, BCD, SRS spatial discretization, 中心差分, 有界中心差分]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §15.2.4.2
    lines: "#L61823-#L61853"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]", "[[FluentSRS时间步-CFL小于1的建议判据]]", "[[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]", "[[FluentLES亚格子模型与近壁处理速查]]", "[[Fluent空间离散格式的选择]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSRS空间离散选型-CD与BCD

> 覆盖：《Ansys Fluent User's Guide》§15.2.4.2（#L61823-#L61853）

## 定义

SRS 模型工作在网格分辨率极限附近，最小尺度与网格间距、时间分辨率同量级，空间离散必须在**精度与稳健性**之间平衡（§15.2.4 `#L61803`–`#L61809`）。动量方程可选的两种中心型离散为：

- **Central Differencing（CD，纯中心差分）**：无数值耗散或耗散最小，能最高保真地解析已分辨的小尺度湍流结构（§15.2.4.2 `#L61823`–`#L61853`）。
- **Bounded Central Differencing（BCD，有界中心差分）**：在中心差分基础上加入有界性约束，允许使用中心差分而不产生非物理的棋盘式（checkerboard）振荡；比纯 CD 略具数值耗散（同上）。

## 判据 / 候选取舍

| 维度 | 纯 CD | BCD |
|:---|:---|:---|
| 数值耗散 | 最小（对解析尺度最准确） | 略高于 CD |
| 稳健性 | 对网格质量、CFL 敏感，可能出现棋盘式非物理振荡 | 更稳健，抑制非物理振荡 |
| 网格/时间步不理想时 | 解析结构的精度可能下降，甚至 LES 中湍流衰减过快 | 在网格不够细或 CFL 不理想时反而比纯 CD 给出更准结果 |
| 推荐场景 | 网格质量高、分辨率足够且 CFL 控制良好的解析研究；追求最高小尺度保真度 | 大多数工程 SRS（尤其 SAS、DES、SDES、SBES 等混合方法）的常用折中与 Fluent 推荐默认动量离散 |

判据与取舍见 §15.2.4.2（`#L61823`–`#L61853`）。若使用 CD 后出现非物理振荡或解析湍流过快衰减，可先改善网格质量/分辨率、减小时间步，再考虑改用 BCD（同上）。BCD 是 DES、SAS、SDES、SBES 等模型页中反复出现的推荐动量离散（§15.12 `#L62479` 等）。

## 适用范围与边界

- 本节建议适用于 SRS 模型；常规 RANS 的空间离散选型见 [[Fluent空间离散格式的选择]]。
- SRS 的时间离散应使用二阶隐式，时间步按主 SRS 区 CFL<1 选，见 [[FluentSRS时间步-CFL小于1的建议判据]]。
- 若选用纯 CD，需接受网格与 CFL 敏感性的代价；网格建议见 [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]。
- 本页给出定性取舍，未列出 Fluent 对每一种压力基/密度基求解器的具体可用性组合；设置前以 Viscous Model 对话框实际可选为准。

## 相关

- [[Ansys Fluent User's Guide]]：§15.2.4.2 原文。
- [[FluentSRS模型选型-LES-WMLES与混合RANS-LES]]：哪些模型属于 SRS。
- [[FluentSRS时间步-CFL小于1的建议判据]]：CFL 要求。
- [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]：CD 对网格质量敏感，先看网格要求。
- [[FluentLES亚格子模型与近壁处理速查]]：LES 相关设置。
- [[Fluent空间离散格式的选择]]：RANS/通用离散格式选型（既有页）。
