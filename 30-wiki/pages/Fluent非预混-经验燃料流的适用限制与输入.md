---
type: concept
title: Fluent非预混-经验燃料流的适用限制与输入
question: 非预混燃烧中什么时候可以选用经验燃料流（Empirical Fuel Stream），需要输入哪些量，又受哪些模型限制？
description: 经验燃料流用于组分未知的燃料，只给元素与热值等经验参数；仅完全平衡化学支持，不能与RFL或稳态/非稳态小火焰同用，分子量仅在入口边界进或部分预混时需要。
aliases: [Empirical Fuel Stream, 经验燃料, 经验流选项, 经验次要流]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.2.4
    lines: "#L72777-#L72796"
related: ["[[Fluent非预混-次要流启用条件与开销]]", "[[Fluent非预混-富燃可燃极限RFL规则]]", "[[Fluent非预混燃烧-化学模型选型对照]]", "[[Fluent非预混-SpeciesModel边界流键值速查]]", "[[Fluent煤非预混燃烧-单双混合物分数对照]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混-经验燃料流的适用限制与输入

> 覆盖：§20.1.2.4 Empirical Fuel Streams（#L72777-#L72796）

## 结论（单点断言）

当燃料是成分尚不明确的混合物（如煤、石油焦或未表征的重油）时，可在 Species Model 中启用 **Empirical Fuel Stream**（必要时联合 **Empirical Secondary Stream**），不做物种级组成定义而改为给出元素组成与三个经验物质量：低位热值（Lower Heating Value）、比热（Specific Heat）和分子量（Molecular Weight）。

## 输入与规则

- **启用位置**：Species Model → Chemistry 选项卡中的 Empirical Fuel Stream（或 Empirical Secondary Stream）选项（#L72779-#L72788）。
- **必须输入**：燃料的 Lower Caloric Value（低位热值，用于生成热/能量平衡）、Specific Heat（平均比热）、Molecular Weight（分子量）。界面字段名以对话框为准（#L72779-#L72788）。
- **元素组成**：在 Boundary 选项卡按 C、H、O、N、S 的原子质量或摩尔分数输入；经验模式下物种分数输入区被灰色禁用（#L72779-#L72788、#L73088-#L73094）。
- **分子量的需要条件**：仅当经验流通过入口边界进入（Fuel Stream / Oxidizer Stream / Secondary Stream 中作为经验燃料流）或在部分预混模型中使用时需要分子量；若经验流仅以离散相源项进入非预混模型，则不需要输入分子量（#L72789-#L72796）。

## 硬限制（不满足则报错或不可用）

1. 仅**完全平衡化学（Equilibrium）**支持经验燃料流；不能与 Rich Flammability Limit（RFL）同时使用（#L72777-#L72786、#L72805-#L72809）。
2. 不能与稳态扩散小火焰（Steady Diffusion Flamelet）或非稳态扩散小火焰（Unsteady Diffusion Flamelet）联用（#L72777-#L72786）。
3. 经验燃料流可用燃料/氧化剂入口边界或部分预混模型；此时分子量必须有效，且入口需按经验流指定的元素与热力学量转为未燃流密度/焓（#L72789-#L72796）。

## 与其他选项的关系

- 次要流与经验燃料是独立开关：次要流用于两股不同化学组成流，经验流用于描述未知组成；二者同时选中时对应 Empirical Secondary Stream（#L72735-#L72795）。
- 富燃可燃极限 RFL 不适用于经验燃料（#L72805-#L72812）。

## 相关

- [[Fluent非预混-次要流启用条件与开销]]
- [[Fluent非预混-富燃可燃极限RFL规则]]
- [[Fluent非预混-SpeciesModel边界流键值速查]]
- [[Fluent煤非预混燃烧-单双混合物分数对照]]
