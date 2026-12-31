---
type: concept
title: Fluent可压缩流-建模输入与边界条件口径
question: Fluent 可压缩流动（亚声速/跨声速/超声速）如何判定，理想气体可压缩密度与总压总温关系是什么，必须打开哪些模型、入口出口边界给总压还是静压？
description: 依据 Fluent 2024 R2 §9.4，可压缩流密度用式 9.20（含操作压力 p_op 与相对静压 p）；能量方程必开且压力基需开黏性加热；全部压力输入为相对操作压力的表压，入口温度给总温（stagnation），出口给静压，超声速出口压力被忽略。
aliases: [可压缩流, compressible flow, 总压总温, 黏性加热, 理想气体可压缩]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §9.4
    lines: "#L54013-#L54234"
related: ["[[Fluent可压缩流-浮压启用与求解策略]]", "[[Fluent无黏流-适用场景与设置策略]]", "[[Ansys Fluent User's Guide]]", "[[Fluent周期流-压力基与密度基输入及限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent可压缩流-建模输入与边界条件口径

## 单点断言

Fluent 可压缩流动建模的三条硬口径：**能量方程必须开启**；密度按可压缩气体状态方程 $\rho=(p_{op}+p)/((R/M_w)T)$ 计算（式 9.20），其中 $p_{op}$ 为 Operating Pressure，$p$ 为相对操作压力的局部静压；**所有压力边界输入都是相对操作压力的表压（gauge）**，入口温度输入为总温（stagnation）（§9.4，`#L54013-#L54234`）。

## 何时需要考虑可压缩性（§9.4.1）

高速和/或大压力变化（压差相对静压 Δp/p 大）时不能按不可压缩处理，典型有高速气体流动、燃烧、激波。马赫数 $M=u/c$，声速 $c=\sqrt{\gamma RT}$，$\gamma=c_p/c_v$（式 9.16–9.17）（`#L54013-#L54234`）。

| 马赫数范围 | 流态 | 处理要点 |
|:---|:---|:---|
| M < 1 | 亚声速（subsonic） | 密度与温度随速度变化 |
| M 远小于 1（约 0.3 以下） | — | 可作为不可压缩流动处理 |
| M 接近 1 | 跨声速（transonic） | 可压缩性影响重要 |
| M > 1 | 超声速（supersonic） | 可能出现激波与膨胀扇 |

Fluent 支持亚声速、跨声速、超声速流动。

## 总压、总温与可压缩状态方程

等熵条件下（§9.4.2）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{p_0}{p}=\exp\!\left(\dfrac{1}{R}\int_{T}^{T_0}\dfrac{c_p}{T}\,dT\right)$ | （9-5） |
| **文字式** | $\dfrac{\text{总压}}{\text{静压}}=\exp\!\left(\dfrac{1}{\text{气体常数}}\int_{\text{静温}}^{\text{总温}}\dfrac{\text{定压比热}}{\text{温度}}\,dT\right)$ |  |

原文式 9.18（`#L54013-#L54234`）。常 $c_p$ 时简化为：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{p_0}{p}=\left(1+\dfrac{\gamma-1}{2}M^2\right)^{\frac{\gamma}{\gamma-1}},\qquad \dfrac{T_0}{T}=1+\dfrac{\gamma-1}{2}M^2$ | （9-6） |
| **文字式** | $\dfrac{\text{总压}}{\text{静压}}=\left(1+\dfrac{\text{比热比}-1}{2}\times\text{马赫数}^2\right)^{\frac{\text{比热比}}{\text{比热比}-1}},\qquad \dfrac{\text{总温}}{\text{静温}}=1+\dfrac{\text{比热比}-1}{2}\times\text{马赫数}^2$ |  |

原文式 9.19（`#L54013-#L54234`）。

可压缩理想气体定律：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\rho=\dfrac{p_{op}+p}{\left(R/M_w\right)T}$ | （9-7） |
| **文字式** | $\text{密度}=\dfrac{\text{操作压力}+\text{相对静压}}{\left(\text{通用气体常数}/\text{分子量}\right)\times\text{温度}}$ |  |

原文式 9.20（`#L54013-#L54234`）：$p_{op}$ 来自 Operating Conditions；$p$ 为相对操作压力的局部静压；$T$ 由能量方程求得。极高压力下应考虑真实气体模型。

## 必须打开的模型与材料设置（§9.4.3）

- 标准连续与动量方程无需特殊物理模型，仅密度按可压缩处理。
- **能量方程必须开启**。
- 压力基求解器须在 Viscous Model 对话框启用 **Viscous Heating（黏性耗散）**，在高速流动中很重要；密度基求解器始终包含黏性耗散。
- Materials → Fluid：Density 选 **ideal-gas**（或真实气体模型），并定义 $c_p$、分子量、导热系数等。

## 边界条件输入口径（§9.4.3.1）

| 边界 | 入口/出口须给定 |
|:---|:---|
| Pressure inlet | 总温 + 总压（gauge）；超声速入口还需静压 |
| Mass-flow inlet | 质量流量 + 总温 |
| Pressure outlet | 出口静压（gauge）；若出口为超声速则被忽略，压力由相邻单元外推 |
| Mass-flow outlet | 出口质量流量 |

两条口径（`#L54013-#L54234`）：压力输入均以 Operating Pressure 为参考的表压；入口温度输入为总温（stagnation temperature），不是静温。

## 相关

- 浮压、求解策略与后处理见 [[Fluent可压缩流-浮压启用与求解策略]]。
