---
type: concept
title: Fluent组分相关密度与混合律-RGP物种压缩体积加权
question: 多组分混合物密度有哪几种方法，含真实气体 RGP 物种时为什么要选 compressible-volume-weighted，各混合公式是什么？
description: 依据 §8.3.8，速查 volume-weighted-mixing-law、compressible-volume-weighted、ideal-gas、incompressible-ideal-gas、user-defined(-mixing-law) 的适用与 eq8.18–8.20。
aliases: [混合密度, volume-weighted-mixing-law, compressible-volume-weighted, 组分相关密度]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.3.8
    lines: "#L50286-#L50361"
related: ["[[Fluent理想气体密度-可压缩与不可压缩公式及操作压力]]", "[[Fluent混合物材料-组分物性副本不自动传播]]", "[[FluentRGP表-导入启用与饱和性质引用]]", "[[Fluent密度模型选型-按流态与密度关系]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent组分相关密度与混合律-RGP物种压缩体积加权

物种输运时须同时设 mixture 材料与其 fluid 物种（§8.3.8，`#L50286-#L50361`）。mixture 的 Density 方法按场景选择：

| 场景 | mixture Density 方法 | 要点 |
|---|---|---|
| 非理想气体混合物 | **volume-weighted-mixing-law** | 各物种可给 constant、compressible-liquid 或（适用时）温变密度；用于不可压物种（`#L50300-#L50301`、`#L50339`） |
| 可压缩多组分、物种可含真实流体（RGP 表）和/或理想气体 | **compressible-volume-weighted** | 混合物含至少一个 RGP 物种时推荐；公式与 volume-weighted-mixing-law 相同，差别在求解器用的热力学物性算法——本方法面向可压缩物种（含真实气体），前者面向不可压物种；全部物种是理想气体时应改用 ideal-gas；用前需已用 RGP 表创建物种材料（`#L50302-#L50312`） |
| 可压缩流 | ideal-gas | 使用混合组分分子量项（eq 8.19） |
| 不可压但用理想气体表达 | incompressible-ideal-gas | eq 8.20 |
| UDF 自定义 | user-defined 或 user-defined-mixing-law | **仅 user-defined-mixing-law 可为各物种分别指定物性**（且只有 constant、polynomial、user-defined 方法可用）（`#L50318-#L50322`） |

## 混合公式

- 非理想气体：$\rho=\dfrac{1}{\sum_i Y_i/\rho_i}$（8.18），$Y_i$ 为质量分数、$\rho_i$ 为物种密度。
- 可压缩理想气体混合物：$\rho=\dfrac{p_{op}+p}{RT\sum_i Y_i/M_{w,i}}$（8.19）。
- 不可压缩理想气体混合物：$\rho=\dfrac{p_{op}}{RT\sum_i Y_i/M_{w,i}}$（8.20）。

## 操作顺序

1. 选 mixture 的 Density 方法；2. 设 mixture 其余物性；3. Change/Create；4. 若选 volume-weighted-mixing-law，为各流体物种定义密度（常密度/可压缩液体/温变）；5. 若选 compressible-volume-weighted，**复核每个物种材料设置**；6. 若选 user-defined-mixing-law，为各物种定义密度。

## 边界提示

- 混合物的 RGP 表来源见 [[FluentRGP表-导入启用与饱和性质引用]]；混合物组分物性副本语义见 [[Fluent混合物材料-组分物性副本不自动传播]]。
- 出处：[[Ansys Fluent User's Guide]] §8.3.8。
