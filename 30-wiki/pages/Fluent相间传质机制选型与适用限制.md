---
type: concept
title: Fluent相间传质机制选型与适用限制
question: Fluent 多相流提供哪些相间传质机制，各自适用于什么工况且是否可同时使用？
description: 七种相间传质机制（空化、蒸发-冷凝、组分传质等）的适用场工况、可启模型与互斥/单调限制对照。
aliases: ["相间传质机制", "传质机制选型"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.10.2
    lines: "#L85815-#L86131"
related: ["[[Fluent多相流相间传质模型]]", "[[Fluent空化模型参数与默认值速查]]", "[[Fluent蒸发冷凝模型参数速查]]", "[[Fluent组分传质模型与传质系数选项速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent相间传质机制选型与适用限制

> 覆盖：《Ansys Fluent User's Guide》（#L85815-#L86131）。页型：P-05 选型对照页。

## 选择任务与约束
按相变机理（压力驱动空化、热驱动蒸发/冷凝、组分浓度驱动）与所用多相模型选机制。

## 候选×准则对照
原文按机制逐条列出适用范围与限制。

### 七种机制概况（`#L85815-#L85859`、`#L86129-#L86131`）

| 机制 | 要点 |
|:--|:--|
| constant-rate | 单向传质，给常数值，单位 1/时间（`#L85849`） |
| user-defined | 用 UDF 实现任意关联式（`#L85853`） |
| population-balance | 引入数密度函数描述颗粒群，借粒径、孔隙率、组成等区分粒子；参见 PBM（`#L85859`） |
| cavitation | Mixture、VOF、Eulerian 可用；推荐液相主相、汽相次相（`#L85863-#L85865`） |
| evaporation-condensation | VOF/Mixture 用 Lee；Eulerian 可选 Lee 或 Thermal Phase Change（`#L85969`） |
| species-mass-transfer | 仅 Mixture 或 Eulerian，见下述条件（`#L86027`） |
| boiling | 仅 Eulerian（Multiphase Model 启用 Boiling）（`#L86131`） |

## 推荐分支
同一机制不可与不兼容模型组合；见各参数表页的限制。

## 相关
- [[Fluent多相流相间传质模型]]
- [[Fluent空化模型参数与默认值速查]]
- [[Fluent蒸发冷凝模型参数速查]]
- [[Fluent组分传质模型与传质系数选项速查]]
- [[Ansys Fluent User's Guide]]
