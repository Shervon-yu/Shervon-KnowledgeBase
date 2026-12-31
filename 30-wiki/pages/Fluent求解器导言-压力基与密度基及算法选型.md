---
type: concept
title: Fluent求解器导言-压力基与密度基及算法选型
question: Fluent 的压力基与密度基两类求解器、各自的 segregated/coupled 与 implicit/explicit 算法在精度、内存与模型可用性上如何取舍，选型应考虑哪三件事？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.1，压力基与密度基在连续性/动量/能量/组分方程的求解方式上不同：密度基在高速可压缩（激波分辨）可能有精度优势；密度基隐式稳态收敛快得多但更耗内存；压力基 coupled 比 segregated 显著加快收敛但更耗内存；
aliases: [Choosing the Solver, pressure-based solver, density-based solver, segregated, coupled, 求解器选择, 压力基, 密度基]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.1
    lines: "#L103410-#L103531"
related: ["[[Fluent非迭代时间推进NITA的设置与兼容性]]", "[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent伪时间方法-局部与全局时间步及松弛]]", "[[Fluent压力基设置-方程求解顺序与动量修正形式]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent求解器导言-压力基与密度基及算法选型

## 选择任务与约束

Fluent 提供两类求解器技术：**pressure-based** 与 **density-based**。两者都适用于广泛流况，但某些场合一种更快或更能分辨特定流特征；差别在于连续性、动量及（适用时的）能量与组分方程的求解方式（§36.1，`#L103410-#L103424`）。选型须同时考虑三件事：**模型在给定求解器下的可用性、该流况下的求解器性能、网格规模与本机内存**（`#L103478-#L103484`）。

## 候选 × 准则对照

| 候选 | 原理/定位 | 优势 | 代价/限制 | 出处 |
|---|---|---|---|---|
| pressure-based（压力基） | 传统用于不可压缩与弱可压缩；现也适用广泛流况 | 拥有多相、燃烧、辐射、壳导热等密度基没有的模型 | — | `#L103414-#L103420` |
| density-based（密度基） | 原为高速可压缩流设计；现也适用广泛流况 | 高速可压缩（激波分辨率）可能比压力基精度更好 | 附加标量（湍流、辐射等）按顺序求解 | `#L103416-#L103422` |
| density-based implicit（隐式） | 耦合方程线性化较稳定 | 因稳定性更广，收敛稳态解比显式快得多 | 比显式需更多内存 | `#L103422-#L103428` |
| density-based explicit（显式） | 耦合方程线性化另一种形式 | 内存占用较少；附加标量仍顺序求解 | 稳态收敛更慢 | `#L103422-#L103428` |
| pressure-based segregated（分离） | 各控制方程顺序、彼此分离求解 | 内存更省 | 收敛速度一般较 coupled 慢 | `#L103430-#L103440` |
| pressure-based coupled（耦合） | 动量方程与压力基连续性方程耦合求解 | 一般显著提升收敛速度 | 内存需求大于 segregated | `#L103436-#L103440` |

**压力基可用、密度基不可用的模型（原文 Important 列表可辨部分）**：Cavitation model；Volume-of-fluid (VOF) model；Multiphase mixture model；Eulerian multiphase model；Non-premixed combustion model；Premixed combustion model；Partially premixed combustion model；Composition PDF transport model；Soot model；Rosseland radiation model；Melting/solidification model；Shell conduction model；Floating operating pressure；Fixed variable option 等（`#L103486-#L103510` 起；列表原文续至后文）。密度基专属可用模型见原文"for density-based solver only"清单（本页未逐条转写，见源文 `#L103510` 之后）。

## 推荐分支

- 主流多相/VOF/燃烧/壳导热/浮压/固定变量等需求 → 选 **pressure-based**（模型可用性优先）。
- 高速可压缩流追求激波精度 → 考虑 **density-based**；稳态可用时优先 **implicit**（若内存足够），内存紧张再考虑 explicit。
- 压力基下需要更快收敛且内存允许 → **coupled**；内存受限 → segregated（NITA 等专项设置见 [[Fluent非迭代时间推进NITA的设置与兼容性]]）。
- 密度基 Courant 数/通量格式见 [[Fluent密度基求解器-CFL库朗数与通量格式]]；压力-速度耦合与欠松弛见 [[Fluent压力速度耦合算法与欠松弛]]；伪时间选型见 [[Fluent伪时间方法-局部与全局时间步及松弛]]。

## 验证与检查

原文未给出量化阈值（如"内存多多少"），只给定性取舍；原文"Two formulations... for additional scalars solve sequentially"说明显隐式差异；选型后按 §36.21 收敛策略验证（见 [[Fluent收敛与稳定性-残差判读与逐方程开关]]）。

## 相关

- [[Fluent非迭代时间推进NITA的设置与兼容性]]
- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[Fluent压力速度耦合算法与欠松弛]]
- [[Fluent伪时间方法-局部与全局时间步及松弛]]
- [[Fluent收敛与稳定性-残差判读与逐方程开关]]
