---
type: concept
title: Fluent化学加速方法-候选选型
question: Fluent 的 ISAT、DMR、Chemistry Agglomeration、Dimension Reduction、DCC 与 DAC 化学加速方法各适用于什么情况，如何组合？
description: 依据 §19.3，化学加速选项在 Integration Parameters 统一开关且有精度损失；多数情况 ISAT+DMR 最佳组合，ISAT 适用除 None-Direct Source 外所有 chemistry solver 且不用于表面反应，DCC/DAC 仅 CHEMKIN-CFD，DAC 与 ISAT 不兼容。
aliases: [chemistry acceleration selection, ISAT DMR combination, DCC DAC CHEMKIN-CFD]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72133-#L72536"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72135-#L72159"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72175-#L72181"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72297-#L72305"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72425-#L72437"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72441-#L72473"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72477-#L72536"
related: ["[[Fluent化学求解器-可用条件与选型]]", "[[FluentISAT-容差存储与日志速查]]", "[[FluentDMR-默认参数与目标物种速查]]", "[[Fluent加密CHEMKIN机理-求解器限制与禁用组合]]", "[[Ansys Fluent User's Guide]]", "[[Fluent化学聚集-默认容差与温度分箱速查]]", "[[Fluent维度约简-代表物种数边界与启用限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent化学加速方法-候选选型

> 覆盖：《Ansys Fluent User's Guide》§19.3（#L72133-#L72536）

## 选择任务与约束

当详细化学反应机理使 CFD 计算昂贵时，可选择 §19.3 的六种化学加速方法；它们都在 **Integration Parameters** 中开启，**全部会有精度损失**，必须调参验证；多数情况下 **ISAT + DMR** 合用最佳（`#L72137-#L72159`、`#L72297-#L72305`）。

## 候选×准则对照

| 候选 | 核心机制 | 适用/约束 | 主要代价或控制参数 |
|:--|:--|:--|:--|
| **ISAT**（In Situ Adaptive Tabulation） | 建立/检索反应映射表，减少直接积分 ODE | 适用除 None-Direct Source 外所有 chemistry solvers；不用于 surface reactions（`#L72175`） | 误差容限、存储上限、增长/检索；精度会损失（`#L72159-#L72181`） |
| **DMR**（Dynamic Mechanism Reduction） | 每个 cell/particle 每个 flow iteration 或 time step 基于 DRG 动态缩减机理 | 与 ISAT 合用通常最佳；非稳态 ignition 用 DMR + direct integration 可能更好（`#L72297-#L72305`） | 误差容限默认 0.01；减小更准更慢；平均加速约 2 倍以上（`#L72297-#L72337`） |
| **Chemistry Agglomeration** | 按 composition 聚类，减少 ODE 调用 | 通用 ODE 加速；无特定 solver 限制在本段列出 | Error Tolerance 与 Temperature Bin 越大越快但误差越大（`#L72425-#L72437`） |
| **Dimension Reduction** | 只输运 representative species，未代表 species 按平衡重构 | 面向 ≥700 species 机理；只能与 ISAT 同用；代表物种数须在边界内（`#L72441-#L72473`） | 精度/成本由代表物种数与选择决定 |
| **DCC** | 按温度/压力/初始组分聚类 | 仅 **CHEMKIN-CFD solver**（`#L72137-#L72159`） | 聚类 dispersion 与 cluster 数控制精度/成本（`#L72477-#L72499`） |
| **DAC** | Direct Integration with Chemistry Acceleration（CHEMKIN-CFD） | 仅 **CHEMKIN-CFD solver**；与 **ISAT 不兼容**（`#L72137-#L72159`、`#L72505`） | DAC Error Tolerance 默认 0.001；目标物种需选择（`#L72505-#L72536`） |

## 推荐分支

- 无特殊限制、追求通用加速 → 先考虑 **ISAT**；若能接受机理动态缩减，**ISAT + DMR** 通常是首选组合（`#L72297-#L72305`）。
- 非稳态点火对机理变化敏感 → 可评估 **DMR + direct integration**，或收紧 ODE/ISAT 容差。
- CHEMKIN 机理物种数 ≥700 → 评估 **Dimension Reduction**，但必须与 ISAT 联用并满足代表物种数边界（`#L72441-#L72473`）。
- 使用 CHEMKIN-CFD solver 且需组分聚类 → **DCC**；需 DAC 时不要同时启用 ISAT（`#L72477-#L72536`）。
- 加密 CHEMKIN 机理禁用 DMR/DR，见链接页。

## 验证要求

- 每个加速选项开启后都应做容差敏感性检查；高容差对大物种/温度可能够用，但污染物/次要物种需更低容差。
- 选中组合后核对各方法默认值与边界（ISAT 查表、DMR 目标物种、DR 代表性物种、DCC/DAC 限制）。

## 相关

- [[FluentISAT-容差存储与日志速查]]：ISAT 默认容差与存储。
- [[FluentDMR-默认参数与目标物种速查]]：DMR 默认值与 target species。
- [[Fluent化学求解器-可用条件与选型]]：chemistry solver 可用性。
- [[Fluent加密CHEMKIN机理-求解器限制与禁用组合]]：加密机理禁用组合。
- [[Ansys Fluent User's Guide]]：原书来源。
