---
type: concept
title: Fluent电势与锂电-后处理变量清单
question: Fluent 电势模型、详细锂离子电池模型与电解模型分别有哪些可后处理的变量？在哪个类别下查找？
description: 后处理变量：Properties 类 Electric Conductivity；Potential 类有 Electric Potential、Electric Current Magnitude、Joule Heat Source、X/Y/Z Current 及电势梯度。
aliases: [Electric Potential postprocessing, lithium-ion battery variables, electrolysis postprocessing, Electric Current, Lithium Mass Flux]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.4
    lines: "#L95579-#L95648"
related: ["[[Fluent电势模型-启用与边界设置流程]]", "[[Fluent电势边界-SpecifiedFlux与Coupled选项]]", "[[Fluent锂离子电池-启用与设置流程]]", "[[Fluent电解与H2泵-启用与分区设置流程]]", "[[Fluent电池-后处理变量-MSMD核心场与热源速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电势与锂电-后处理变量清单

> 覆盖：§30.4 Postprocessing Electric Potential Field and Li-ion Battery Quantities（#L95579-#L95648）

## 变量速查

| 类别 | 可后处理变量 | 适用模型 | 出处 |
|:---|:---|:---|:---:|
| Properties | Electric Conductivity | 通用 | #L95581-#L95588 |
| Potential | Electric Potential、Electric Conductivity、Electric Current Magnitude、Joule Heat Source、X/Y/Z Current、dPotential/dx、dPotential/dy、dPotential/dz | 电势模型 | #L95588-#L95600 |
| Lithium | Lithium Concentration、Magnitude of Lithium Mass Flux Vector、X/Y/Z Lithium Mass Flux | 详细锂离子电池模型 | #L95600-#L95610 |
| Potential（电解） | Electrolyte Potential、Over Potential（仅 mixture）、Transfer Current（仅 mixture）、Osmotic Drag（仅 mixture）、Water Phase Change（仅 phases）、Water Content（仅 mixture）、Capillary Pressure（仅 mixture） | 电解与 H2 泵模型 | #L95610-#L95640 |

## 图形化用法

- 电势场可绘制 **Electric Current** 矢量图；详细锂离子电池可绘制 **Lithium Mass Flux** 矢量图 #L95640-#L95648。
- 变量类别与具体下拉名称以求解器版本界面为准；表中的“仅 mixture/仅 phases”表示须在相应多相状态下才可用 #L95610-#L95640。

## 边界

- 电解模型的多数附加变量仅在 mixture 多相模型（以及部分在 phases）下出现；若未启用 mixture 模型，仅能查看基础电势类变量 #L95610-#L95640。
- 详细锂离子电池的锂通量与 MSMD 电池模型的 Battery Variables 不同，后者见 [[Fluent电池-后处理变量-MSMD核心场与热源速查]]。

## 相关

- [[Fluent电势模型-启用与边界设置流程]]
- [[Fluent电势边界-SpecifiedFlux与Coupled选项]]
- [[Fluent锂离子电池-启用与设置流程]]
- [[Fluent电解与H2泵-启用与分区设置流程]]
- [[Fluent电池-后处理变量-MSMD核心场与热源速查]]
