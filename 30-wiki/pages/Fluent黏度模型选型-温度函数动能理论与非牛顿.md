---
type: concept
title: Fluent黏度模型选型-温度函数动能理论与非牛顿
question: Fluent 流体黏度有哪些定义方式，各自适用什么流体，混合物与动能理论途径如何配套？
description: 依据 §8.4，对比常黏度、Sutherland、幂律、分段多项式、动能理论、Gupta 拟合与非牛顿等黏度方法，并给出复合黏度混合律及默认空气黏度值。
aliases: [黏度模型, Viscosity, 动力黏度, 黏度选择]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.4
    lines: "#L50362-#L50759"
related: ["[[FluentSutherland与幂律黏度-系数与默认空气值]]", "[[Fluent非牛顿黏度-四模型公式与适用限制]]", "[[Fluent材料库与材料类型速查]]", "[[Fluent动能理论物性-所需LJ参数与自由度速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent黏度模型选型-温度函数动能理论与非牛顿

Fluent 输入的是**动力黏度 μ**（SI：kg/(m·s)；英制：lb_m/(ft·s)），不要求运动黏度 ν（§8.4，`#L50362-#L50403`）。默认空气常黏度 **1.7894×10⁻⁵ kg/(m·s)**（§8.4.1，`#L50398-#L50403`）。

| 方法（Viscosity 下拉） | 适用场景 | 要点/去处 |
|---|---|---|
| constant | 黏度不随温度变化 | 直接输值 |
| polynomial / piecewise-linear / piecewise-polynomial | 有传热、μ(T) 可用温度函数拟合 | 函数形式与输入见 §8.2 |
| sutherland | 稀薄气体（空气中等温压） | 两系数/三系数，见 [[FluentSutherland与幂律黏度-系数与默认空气值]] |
| power-law | 稀薄气体近似，中等温度下精度略低于 Sutherland | **非牛顿幂律**是另一选项 `non-newtonian-power-law`，勿混 |
| kinetic-theory | 已用 ideal-gas 密度时由动能理论算 μ | μ=2.67×10⁻⁶·√(M_w T)/(σ² Ω_μ)，σ 单位 Å、T 为 K；需给每个物种 Lennard-Jones σ 与 ε/k_B，见 [[Fluent动能理论物性-所需LJ参数与自由度速查]] |
| Gupta curve fits | 高超声速、默认单温度模型，空气混合物至 30 000 K | 见手册 Modeling Transport Properties Using Gupta Curve Fits |
| 非牛顿（power-law/Carreau/Cross/Herschel-Bulkley） | 剪切速率相关流体 | 见 [[Fluent非牛顿黏度-四模型公式与适用限制]] |
| user-defined | 自定义 | DEFINE_PROPERTY |
| 混合物：mass-weighted-mixing-law / ideal-gas-mixing-law / user-defined(-mixing-law) | 多组分 | 理想气体用 kinetic theory 型混合（eq 8.30–8.31）；非理想气体用质量分数平均 μ=Σ Y_i μ_i（8.32）；user-defined-mixing-law 可为各物种设物性（`#L50568-#L50601`） |

## 边界提示

- 传热问题可定义 μ(T)（五种函数）；非牛顿不适用于湍流（`#L50716-#L50729`）。
- 导热系数与比热的配套方法见 [[Fluent导热系数模型选型-流体与固体各向异性]]、[[Fluent比热容-定义方式与混合物混合律]]。
- 出处：[[Ansys Fluent User's Guide]] §8.4。
