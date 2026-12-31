---
type: concept
title: Fluent导热系数模型选型-流体与固体各向异性
question: Fluent 导热系数有哪些定义方式，流体混合物如何取混合律，固体各向异性有哪些选项及何限制？
description: 依据 §8.5，对比常数、温变、动能理论、Gupta、混合物混合律与固体各向异性导热，给出动能理论公式 eq8.48、混合律 eq8.49–8.51 与压力基限制。
aliases: [导热系数, Thermal Conductivity, 各向异性导热]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.5
    lines: "#L50760-#L51051"
related: ["[[Fluent固体各向异性导热-六种张量选项与求解器限制]]", "[[Fluent混合物材料-组分物性副本不自动传播]]", "[[Fluent导热与对流传热求解设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent导热系数模型选型-流体与固体各向异性

有传热（能量方程与黏性流）时必须定义导热系数，单位 W/(m·K)（英制 BTU/(hr·ft·°R)），入口 Setup → Materials → Create/Edit…（§8.5，`#L50760-#L50803`）。默认空气 **0.0242 W/(m·K)**（`#L50804-#L50811`）。

| 对象/场景 | 可选方法 | 要点 |
|---|---|---|
| 流体常值/温变 | constant；polynomial / piecewise-linear / piecewise-polynomial | 温变函数见 §8.2 |
| 流体动能理论 | kinetic-theory | 需已用 ideal-gas；$k=\tfrac{15}{4}\tfrac{R}{M_w}\mu\left[\tfrac{4}{15}\tfrac{c_p M_w}{R}+\tfrac13\right]$（8.48），μ 与 c_p 用材料指定或计算值（§8.5.3，`#L50830-#L50839`） |
| 高超声速空气至 30 000 K | Gupta curve fits | 默认单温度模型；见手册 Modeling Transport Properties Using Gupta Curve Fits（`#L50840-#L50843`） |
| 多组分混合物 | mass-weighted-mixing-law（非理想气体）；ideal-gas-mixing-law（理想气体） | 理想气体：$k=\sum_i \dfrac{X_i k_i}{\sum_j X_j \phi_{ij}}$（8.49），φ_ij 同 μ 式（8.50）；非理想：$k=\sum_i Y_i k_i$（8.51）。**用 ideal-gas-mixing-law 时黏度必须也用 ideal-gas-mixing-law 或 mass-weighted-mixing-law**（只有这两种可给组分黏度供 eq8.49 使用）（§8.5.5，`#L50844-#L50881`） |
| 固体常值/温变 | constant；温变三函数 | 温变形式与流体相同 |
| 固体各向异性 | anisotropic、biaxial（仅壳）、orthotropic、cyl-orthotropic、principal-axes-values、user-defined-anisotropic-k | 见 [[Fluent固体各向异性导热-六种张量选项与求解器限制]]（§8.5.6） |

## 边界提示

- 液体默认密度/黏度/导热/比热列表见各小节；混合物中 user-defined-mixing-law 与 user-defined 的差别同密度：前者可为各物种设物性（`#L50860`）。
- 固体各向异性选项**仅压力基求解器可用**，密度基不可用（`#L50893-#L50895`）。
- 出处：[[Ansys Fluent User's Guide]] §8.5。
