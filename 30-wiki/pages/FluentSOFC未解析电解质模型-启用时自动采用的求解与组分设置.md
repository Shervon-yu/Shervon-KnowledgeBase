---
type: concept
title: FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置
question: 首次启用 SOFC with Unresolved Electrolyte 模型时，Fluent 会自动切换哪些求解器、模型、组分输运选项与材料设置？
description: 依据 §32.3.4：首次启用自动采用压力基稳态、绝对速度、能量方程、层流、组分输运+体积反应（关闭入口扩散，启用扩散能量源、全多组分扩散、热扩散）、全方程 F-cycle AMG、Metis+Laplace；并自动创建 mixture 与固体材料，残差判据统一设为 1e-08。
aliases: [SOFC enabled default solver settings, SOFC自动求解设置, SOFC auto material]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.3
    lines: "#L100993-#L101445"
  - book: Ansys Fluent User's Guide
    section: §32.3.4
    lines: "#L101055-#L101149"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]", "[[FluentSOFC未解析电解质模型-模型参数选项速查]]", "[[FluentSOFC未解析电解质模型-电流密度与UDM解读规则]]", "[[FluentSOFC未解析电解质模型-迂曲度与有效扩散系数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置

> 覆盖：《Ansys Fluent User's Guide》§32.3.4（#L101055-#L101149）

## 单点断言

**首次启用** SOFC With Unresolved Electrolyte 模型时，Fluent 自动把求解设置改为压力基稳态、绝对速度、能量方程、层流、组分输运+体积反应（关闭 Inlet Diffusion，开启 Diffusion Energy Source、Full Multicomponent Diffusion、Thermal Diffusion）、全方程 F-cycle AMG 与 Metis 分区+Laplace 平滑；若 case 尚未定义相关材料，还会自动创建含 h2o、o2、h2、n2 的 mixture 材料及四种固体材料；启用后应在 Residual Monitors 把所有方程的收敛判据设为 **1e-08**，再初始化（`#L101057-#L101147`）。

## 自动采用的求解与模型设置

| 类别 | 自动设置 | 出处 |
|:--|:--|:--|
| 求解器 | Pressure-Based、Steady、Absolute velocity formulation | `#L101063-#L101065` |
| 能量 | Energy equation 开启 | `#L101067` |
| 黏性模型 | Laminar | `#L101069` |
| 组分 | Species Transport + Volumetric reactions | `#L101071` |
| 组分输运选项 | Inlet Diffusion disabled（关闭）；Diffusion Energy Source、Full Multicomponent Diffusion、Thermal Diffusion enabled（开启） | `#L101073` |
| 多重网格 | 所有方程 F-cycle AMG | `#L101075` |
| 并行分区 | Metis + Laplace smoothing | `#L101077` |

## 自动创建的材料

- **若 case 尚未定义相关材料**，Fluent 在首次启用时自动创建（可编辑或新建）：
  - mixture 材料由 `h2o`、`o2`、`h2`、`n2` 组成；Thermal Conductivity 与 Viscosity 用 `ideal-gas-mixing-law`，Mass Diffusivity 用 `diffusivity::sofc` UDF，UDS Diffusivity 用 `E_Conductivity::sofc` UDF（`#L101081-#L101093`）。
  - 固体材料 `anode-collector-default`、`anode-default`、`cathode-collector-default`、`collector-default`（`#L101095`）。
- 若要考虑 **H2/CO 电化学**，mixture 还必须含 **CO 与 CO2**（`#L101129`）。

## 启用后的初始化前设置与边界

- 在 Residual Monitors 中对**所有方程**把 Convergence Criterion 设为 `1e-08`（`#L101141`）。
- 初始化全用默认值（`#L101147`）。
- 上述是**首次启用自动采用**的初值设置，不是锁定项；用户可在求解设置/材料面板修改或新建材料。自动创建材料的前提是 case 尚未定义相关材料。
- 壳传导（shell conduction）支持计入电解质内横向导热，但不支持电解质内横向电流传导，详见 [[FluentSOFC未解析电解质模型-壳传导仅支持传热不支持横向电流]]。
- 本页不展开各组分的原创建或边界条件；启用后仍须按算例设定组分、边界、Operating Conditions 与模型参数。

## 相关

- [[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]：启用本模型前的 3D double-precision 与加载要求。
- [[FluentSOFC未解析电解质模型-模型参数选项速查]]：启用后的模型选项与参数。
- [[FluentSOFC未解析电解质模型-电流密度与UDM解读规则]]：启用后后处理可用的 UDM/ UDS。
- [[Ansys Fluent User's Guide]]：原书 §32.3.4。
