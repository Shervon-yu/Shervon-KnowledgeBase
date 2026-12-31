---
type: concept
title: Fluent蒸发冷凝模型参数速查
question: Fluent 蒸发-冷凝（Lee 模型与热相变模型）的参数与默认值是什么，适用于哪些多相模型？
description: 蒸发-冷凝机制：VOF/Mixture 的 Lee 频率默认值、饱和温度选项、Eulerian 的 Lee/Thermal Phase Change 区别及默认系数与组合限制。
aliases: ["Lee模型参数", "蒸发冷凝", "Thermal Phase Change"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.10.2.5
    lines: "#L85967-#L86021"
related: ["[[Fluent相间传质机制选型与适用限制]]", "[[Fluent空化模型参数与默认值速查]]", "[[Fluent多相流相间传质模型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent蒸发冷凝模型参数速查

> 覆盖：《Ansys Fluent User's Guide》（#L85967-#L86021）。页型：P-04 查表页。

## 查询对象与口径
查询键为蒸发/冷凝模型、频率常数、饱和温度来源与适用多相模型。

## 键值表


### 蒸发-冷凝机制（§26.2.10.2.5，`#L85967-#L86021`）

- 模型：VOF/Mixture 用 **Lee**；Eulerian 可选 Lee 或 **Thermal Phase Change**（`#L85969`）。
- 饱和温度选项：常数/多项式/分段线性/分段多项式/UDF，另 rgp-table-sat、tabular-pt-sat（按绝对压力插值饱和温度）、tabular-ptl-sat（仅替代能量源，并插值潜热）；表数据 SI；用表格/多项式等给饱和温度时压力依赖须以绝对压力表达（`#L85985-#L86005`）。
- Lee：From Phase Frequency 与 To Phase Frequency 对应 Theory Guide 式 14.617 的系数，默认 **0.1**；气泡直径与适应系数通常未知，具体问题可能差别很大，须按实验数据调参（`#L86007`）。
- Mixture 还可选半机理沸腾模型模拟低压过冷核态沸腾（`#L86009`）。
- Thermal Phase Change：From Phase Scaling Factor $C_l$（式 14.618）、To Phase Scaling Factor $C_v$（式 14.619）；用两阻力传热选项时它们是各相换热系数的乘子，默认 **1** 通常合适；用其他传热选项时对应式 14.617 系数，应按实验调参（`#L86011-#L86017`）。同一相对只能定义一个 Thermal Phase Change 机制，且不能与其他传质机制组合（`#L86021`）。

## 相关
- [[Fluent相间传质机制选型与适用限制]]
- [[Fluent空化模型参数与默认值速查]]
- [[Fluent多相流相间传质模型]]
- [[Ansys Fluent User's Guide]]
