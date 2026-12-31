---
type: concept
title: Fluent密度模型选型-按流态与密度关系
question: 可压缩流、不可压缩流、自然对流与高压液体各应选哪种密度关系，多流域混合时有哪条互斥规则？
description: 依据 §8.3.1–§8.3.3 与 §8.3.5，给出按流态选择 ideal gas、incompressible ideal gas、Boussinesq、温变函数、常密度或可压缩液体的判据及多流域互斥规则。
aliases: [密度模型, Density方法选择, Boussinesq密度, 可压缩液体密度]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.3
    lines: "#L50012-#L50361"
related: ["[[Fluent理想气体密度-可压缩与不可压缩公式及操作压力]]", "[[Fluent可压缩液体Tait方程-参数与可用求解器]]", "[[Fluent组分相关密度与混合律-RGP物种压缩体积加权]]", "[[Fluent操作压力-按密度关系与马赫数选取]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent密度模型选型-按流态与密度关系

密度在 Create/Edit Materials 的 Density 下拉中定义（入口 Setup → Materials）。选择依据流态（§8.3.1，`#L50050-#L50079`）：

| 流态/需求 | 可选密度关系 | 依据与说明 |
|---|---|---|
| 可压缩流 | ideal-gas（可压缩理想气体，含局部表压） | `#L50052-#L50055`；公式见 [[Fluent理想气体密度-可压缩与不可压缩公式及操作压力]] |
| 不可压、密度不随温度变 | constant | 默认空气密度 1.225 kg/m³（`#L50080-#L50085`） |
| 不可压但需密度随温度变（如自然对流） | incompressible-ideal-gas | 压力变化足够小、整体不可压，用理想气体表达 ρ–T（`#L50056-#L50059`） |
| 不可压、ρ 仅为温度函数 | polynomial / piecewise-linear / piecewise-polynomial | 函数 §8.3.5（`#L50200-#L50217`） |
| 自然对流、温差小 | boussinesq | 给常密度并设 Thermal Expansion Coefficient 等（`#L50086-#L50089`） |
| 高压液体可压缩性 | compressible-liquid（Tait 状态方程） | 见 [[Fluent可压缩液体Tait方程-参数与可用求解器]] |
| 组分输运混合、近临界/高压真实流体 | volume-weighted-mixing-law / compressible-volume-weighted / ideal-gas / incompressible-ideal-gas 等 | 见 [[Fluent组分相关密度与混合律-RGP物种压缩体积加权]] |

## 多区/多材料互斥规则（§8.3.1.1，`#L50068-#L50079`）

- 压力基求解器且**未用**任何通用多相模型时，**可压缩理想气体 law 不能与其他密度方法混用**：一个材料用了 ideal-gas，所有材料都必须用；密度基求解器不受此限。
- 全局只有一个操作压力与一个操作温度：多个材料都用理想气体则共享同一 operating pressure；多个材料都用 Boussinesq 则共享同一 operating temperature。

## 边界提示

- 瞬态变密度压力基流可调整方程求解顺序以加快收敛（§8.3 引言 Note，`#L50047`）。
- 密度方法的下拉选项：constant、boussinesq、ideal-gas、incompressible-ideal-gas、compressible-liquid、温变函数、体积加权类混合律等，具体见后续子页；真实气体（立方 EOS/NIST/RGP）见 [[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]。
- 出处：[[Ansys Fluent User's Guide]] §8.3。
