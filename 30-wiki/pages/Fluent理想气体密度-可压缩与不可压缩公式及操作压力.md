---
type: concept
title: Fluent理想气体密度-可压缩与不可压缩公式及操作压力
question: 可压缩理想气体与不可压缩理想气体的密度公式有何区别，为什么操作压力对密度至关重要？
description: 依据 §8.3.6–§8.3.7 与 §8.14，对比可压缩 ideal-gas 与 incompressible-ideal-gas 的密度公式（是否含局部表压），并说明操作压力、分子量与物种分子量输入。
aliases: [理想气体密度, incompressible-ideal-gas, ideal-gas, 密度公式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.3.6
    lines: "#L50218-#L50253"
  - book: Ansys Fluent User's Guide
    section: §8.3.7
    lines: "#L50254-#L50285"
related: ["[[Fluent密度模型选型-按流态与密度关系]]", "[[Fluent操作压力-按密度关系与马赫数选取]]", "[[Fluent操作密度与修正压力定义]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent理想气体密度-可压缩与不可压缩公式及操作压力

## 两种公式的区别

| 方法（Density 下拉） | 公式 | 含义 |
|---|---|---|
| incompressible-ideal-gas | $\rho=\dfrac{p_{op}}{\dfrac{R}{M_w}T}$（8.16） | 密度只依赖**操作压力**与温度，不含局部相对/表压场（`#L50218-#L50235`） |
| ideal-gas（可压缩） | $\rho=\dfrac{p_{op}+p}{\dfrac{R}{M_w}T}$（8.17） | $p$ 为求解器预测的局部相对（表）压，$p_{op}+p$ 为绝对静压（`#L50254-#L50267`） |

式中 $R$ 为通用气体常数，$M_w$ 为气体分子量，$p_{op}$ 为操作压力。多组分混合物形式见 [[Fluent组分相关密度与混合律-RGP物种压缩体积加权]]。

## 输入步骤（§8.3.6.1 / §8.3.7.1）

1. 在 Create/Edit Materials 的 Density 下拉为**每个**要用的材料选 incompressible-ideal-gas 或 ideal-gas。
2. Setup → Cell Zone Conditions → Operating Conditions… 设 **Operating Pressure**；默认 **101325 Pa**。用理想气体算密度时操作压力输入非常重要（见 [[Fluent操作压力-按密度关系与马赫数选取]]）。
3. 输分子量：均相/单组分流体在 Create/Edit Materials 的 Molecular Weight 输入；多组分按各流体物种分别输入。
4. 点 Change/Create。

## 边界提示

- incompressible-ideal-gas 用在压力变化足够小、整体不可压但需 ρ–T 关系的场合（如自然对流）（`#L50056-#L50059`）。
- 出处：[[Ansys Fluent User's Guide]] §8.3.6–§8.3.7。
