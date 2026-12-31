---
type: concept
title: FluentSRS模型选型-LES-WMLES与混合RANS-LES
question: Fluent 的 SRS 模型里 LES、WMLES、SAS、DES/DDES、SDES、SBES、ELES 各自是什么机制，什么场景该选哪一个？
description: 用户指南 §15.2.2：LES 全流域解析大涡并模化小涡，WMLES 放宽高 Re 壁面网格；SAS 用 von Karman 尺度自适应；DES 按长度尺度与网格比较切换而 DDES 是改进版；SDES/SBES 屏蔽性更好且推荐优先于旧 DES/DDES，其中 SBES 为最优选择；ELES 用于局部 LES。
aliases: [LES, WMLES, SAS, DES, DDES, SDES, SBES, ELES, Scale-Resolving Simulation, 大涡模拟, 混合RANS-LES]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.2.2
    lines: "#L61493-#L61870"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流建模-RANS与SRS的定义对比]]", "[[Fluent转捩模型选型-四种预测模型的适用与限制]]", "[[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]", "[[FluentELES启用流程-从底层模型到RANS-LES接口]]", "[[FluentSRS时间步-CFL小于1的建议判据]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSRS模型选型-LES-WMLES与混合RANS-LES

> 覆盖：《Ansys Fluent User's Guide》§15.2.2（#L61713-#L61774）

## 定义

SRS（Scale-Resolving Simulation）指至少对一部分流场区域解析至少一部分湍流结构的模型，作为 RANS 的替代路线（§15.2.2 `#L61715`）。Fluent 提供全流域 LES 及多种混合 RANS–LES 模型（`#L61717`–`#L61774`）。

## 判据 / 候选取舍

| 模型 | 机制要点 | 何时考虑 | 主要限制 / 提醒 |
|:---|:---|:---|:---|
| **LES**（大涡模拟） | 全流域、网格极限以上时空解析大尺度湍流结构，小尺度由亚格子模型模化 | 基础研究、中等 Re、几何尺度适合解析；需高分辨率网格 | 高 Re 壁面边界层网格成本剧增；对工程复杂外形通常过贵（§15.2.2.1 `#L61719`） |
| **WMLES**（壁面模化 LES） | 壁面附近用壁模型，外区用 LES，避免高 Re 壁面解析的网格爆炸 | 高 Re 壁面约束流动，网格不足以做壁面解析 LES 时 | 仍是 LES 类方法，依赖来流湍流与网格质量；具体壁模型见理论指南（`#L61721`） |
| **SAS**（尺度自适应模拟） | 在 URANS 输运方程中引入 von Karman 长度尺度 L_vK，使模型根据已解析尺度自动降低涡黏性、进入“LES 模式” | 非定常分离/涡脱落流动，希望得到比 URANS 更丰富的结构，同时保留 RANS 网格灵活性 | RANS 部分不受网格间距影响；但混合模型依赖流动失稳产生解析湍流（`#L61735`–`#L61743`） |
| **DES / DDES** | DES 比较湍流长度尺度 L_t 与网格间距 Δ_max，在长度尺度方程中取二者最小实现 RANS↔LES 切换；DDES 为延迟改进版 | 分离流动；DDES 可保护边界层不被过早切入 LES | DES 存在“灰色区”，网格处于 RANS 与 LES 之间或流动失稳不足时可能降低精度；Fluent 中 DES/DDES 已被 SDES/SBES 取代（`#L61747`–`#L61763`） |
| **SDES / SBES** | 相比 DDES/IDDES 采用改进屏蔽函数，更强地保护 RANS 边界层；SBES 还含应力混合 | **推荐优先于旧 DES/DDES**；其中 **SBES 被认为是最优选择**，因为 RANS 区与 LES 区区分最清晰 | 见 [[FluentSDES与SBES启用条件与Update-Interval限制]]（`#L61767`–`#L61769`） |
| **ELES** | 区域化 LES：只在嵌入的 LES 区内使用 LES 亚格子模型，其余为 RANS；需指定 RANS–LES 内部接口 | 只需要局部解析（如尾迹、分离区）而不想全流域 LES 时 | 需要合理的 RANS–LES 接口位置与来流条件，接口避免回流；见 [[FluentELES启用流程-从底层模型到RANS-LES接口]]（`#L61771`–`#L61773`） |

## 图例：SST-URANS 与 SST-SAS 的解析结构差异

![](../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图15.5%20Illustration%20of%20SST-URANS%20vs.%20SST-SAS%20Models%20·p.%202074.jpg)

图 15.5 为绕圆柱横流（Re=3.6×10⁶）时 SST-URANS（左）与 SST-SAS（右）的涡结构对比：URANS 只给出单一尺度的大涡，而 SAS 解析出更细碎的湍流结构（`#L61729`–`#L61731`）。

## 适用范围与边界

- **RANS 部分与 LES 部分的切换依赖流动失稳**：混合模型依靠大分离区自身失稳产生湍流结构，而非在边界条件中显式引入非定常；若失稳不足，解析湍流可能无法建立（`#L61773`）。
- DDES/IDDES 的屏蔽函数可保护边界层；对 BSL/SST，默认推荐重新标定的 DDES 函数，不建议改回 F1/F2（`#L61757`–`#L61761`）。
- 网格建议：壁面解析 LES 与 WMLES/IDDES/SBES 的分辨率取值不同，见 [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]。
- 时间推进：SRS 时间步建议按主 SRS 区 CFL<1 选取，见 [[FluentSRS时间步-CFL小于1的建议判据]]。
- 模型启用与底层 RANS 组合：LES/SAS/DES/SDES/SBES 的选项速查见 [[FluentLES亚格子模型与近壁处理速查]]、[[FluentDES底层RANS模型与默认Cdes常数速查]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.2.2 原文（含图 15.5）。
- [[Fluent湍流建模-RANS与SRS的定义对比]]：两类方法的总览。
- [[Fluent转捩模型选型-四种预测模型的适用与限制]]：哪些转捩模型可组合 SRS。
- [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]：网格量化要求。
- [[FluentELES启用流程-从底层模型到RANS-LES接口]]：ELES 设置步骤。
- [[FluentSRS时间步-CFL小于1的建议判据]]：SRS 时间步判据。
