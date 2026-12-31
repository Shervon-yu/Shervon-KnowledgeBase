---
type: concept
title: Fluent湍流公共选项-默认值与可用模型速查
question: Fluent 湍流模型对话框里的浮力、生产限制器、旋流修正、低 Re 修正、湍流阻尼、壁面反射项等公共选项，各自的默认值和可用模型范围是什么？
description: 用户指南 §15.16 公共选项速查：Buoyancy 默认 Only Turbulence Production；Production Limiter 对所有 k 方程模型默认开启、C_lim=10；Kato-Launder 仅 Transition SST 默认开启；RNG 旋流常数 0.07；Low-Re 修正默认关闭；湍流阻尼因子 10。
aliases: [Production Limiter, Kato-Launder, curvature correction, RNG swirl, low-Re corrections, turbulence damping, wall reflection, 公共湍流选项, 默认值速查]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.16
    lines: "#L62795-#L63220"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]", "[[FluentGEKO模型-系数调优顺序与分工]]", "[[FluentSDES与SBES启用条件与Update-Interval限制]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]", "[[Fluentk-epsilon模型设置选项速查]]", "[[FluentSAS启用流程与可用底层模型]]", "[[Fluent模型常量-压力应变常数符号对照]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流公共选项-默认值与可用模型速查

> 覆盖：《Ansys Fluent User's Guide》§15.16（#L62795-#L63220）

## 定义

本页把 §15.16 的公共湍流选项压缩为“键—默认/取值—可用模型”速查表，便于在 Viscous Model 对话框逐项核对；各项的物理含义与使用告诫见“适用范围与边界”和相应专题页。

## P-04 速查表

| 选项（键） | 默认 / 取值 | 可用模型 / 条件 | 出处 |
|:---|:---|:---|:---|
| Buoyancy Effects | **Only Turbulence Production** 为默认；可选 Off / Only Turbulence Production / Full | Standard、RNG、Realizable k-ε；Standard/BSL/SST k-ω（含 SRS/Intermittency 组合）；GEKO；Transition SST；RSM。需 Operating Conditions 中重力非零且非等温 | `#L62807`–`#L62837` |
| Curvature Correction | 需手动启用；系数 **CCURV** 可为常数、表达式或 UDF | SA；Standard/RNG/Realizable k-ε；Standard/BSL/SST/Transition SST；SAS；DES-BSL/SST/SA/rke；SDES；SBES。RNG 与 Realizable 已有旋转/旋流项，谨慎使用 | `#L62845`–`#L62855` |
| Corner Flow Correction | 系数 **CCORNER** 常数/表达式/UDF | SA（含 SA-DES）；Standard k-ω（含 SAS）；BSL/SST/GEKO/Transition SST 及其 SAS/DES/SBES 组合 | `#L62857`–`#L62867` |
| Compressibility Effects | **默认关闭**；仅在需要高 Mach 自由剪切流时开启 | 多数 ε/ω/RSM 模型，需压力基/密度基可压缩理想气体或真实气体条件 | `#L62869`–`#L62879` |
| Production Limiter | **默认对所有基于 k 方程的湍流模型启用**；系数 C_lim（Production Limiter Clip Factor）默认 **10**，可在启用后于 Model Constants 修改 | Standard/RNG/Realizable k-ε；Standard/BSL/SST/Transition SST；SAS；DES-BSL/SST/rke；SDES；SBES | `#L62881`–`#L62907` |
| Production Kato-Launder | **仅 Transition SST 默认启用** | Standard/RNG k-ε；Standard/BSL/SST/Transition SST；SAS；DES-BSL/SST；SDES；SBES | `#L62881`–`#L62907` |
| RNG Differential Viscosity Model | 可选 | RNG k-ε 的 RNG Options | `#L62909`–`#L62915` |
| RNG Swirl Modification | 默认对所有 3D 流动和带旋流的轴对称流动生效；默认旋流常数 **α_s=0.07** | RNG k-ε；强旋流可需更大值；修改前需启用 **Swirl Dominated Flow** | `#L62917`–`#L62927` |
| Low-Re Corrections | **默认不启用**；阻尼系数=1 | 任意 k-ω 模型或 Stress-Omega RSM | `#L62929`–`#L62935` |
| Shear Flow Corrections | **默认启用**（对 standard k-ω 与 Stress-Omega RSM）；禁用时 f_β*=f_β=1 | standard k-ω；Stress-Omega RSM | `#L62937`–`#L62943` |
| Turbulence Damping | Damping Factor 默认 **10**；仅在需要时开启 | VOF、Mixture 多相或 Eulerian 的 Multi-Fluid VOF；推荐仅用于 sharp 与 sharp/dispersed 界面类型 | `#L62945`–`#L62957` |
| Enhanced Wall Treatment 的 Pressure Gradient Effects / Thermal Effects | 选 EWT 后可启用 | 仅线性压力应变 RSM 等支持 EWT 的模型；热效应对理想气体有额外系数 | `#L62959`–`#L62969` |
| Wall Reflection Effects | 对默认线性压力应变 RSM **默认包含**；二次压力应变、Stress-Omega、Stress-BSL 不包含 | 可通过 Reynolds-Stress Options 关闭；经验常数只按简单单壁面流动标定，多壁面/强曲率未必提高精度 | `#L63065`–`#L63071` |
| Wall BC from k Equation | 对 ε 基 RSM 默认启用（由 k 方程求和给出壁面 BC） | 关闭后改用备选壁面 BC（式 4.261）；Stress-Omega/BSL 不提供本项 | `#L63073`–`#L63081` |
| Quadratic Pressure-Strain Model | 可选启用 | 启用后不可用 Wall Reflection Effects 与 Enhanced Wall Treatment | `#L63083`–`#L63089` |
| Turbulent Viscosity UDF | 可用 DEFINE 宏覆盖 μ_t | SA、k-ε、k-ω、DES、LES；SBES BSL/SST 仅允许覆盖 RANS 区 μ_t，不允许 LES 亚格子 μ_t | `#L63135`–`#L63145` |
| Prandtl/Schmidt 数 UDF | 不能与 Dynamic Energy Flux / Dynamic Scalar Flux 同时用于对应通量 | σ_k、σ_ε/σ_ω：仅 standard/Realizable k-ε 与 standard k-ω；Wall Pr_t：所有模型；Energy Pr_t 与 Species Sc_t：除 RNG k-ε 外所有模型 | `#L63147`–`#L63159` |

## 关键告诫与边界

- **浮力**需重力非零且非等温；默认只把浮力放入湍动能/雷诺应力方程（`#L62807`–`#L62837`）。
- **生产限制器**是为抑制驻点附近 k 生成过度而设；Production Limiter 默认启用、C_lim=10，Kato-Launder 仅 Transition SST 默认启用（`#L62881`–`#L62907`）。
- **低 Re 修正**不等于“必须低 Re 网格”；它只适用于 k-ω/Stress-Omega；标准 k-ω 默认启用的是 Shear Flow Corrections（`#L62929`–`#L62943`）。
- **Turbulence Damping** 仅针对 VOF/Mixture/Eulerian Multi-Fluid VOF 的界面处理，默认因子 10（`#L62945`–`#L62957`）。
- **壁面反射项**默认只属于线性压力应变 RSM；对多个壁面或强曲率管道，指南提示可能不会提高精度，可禁用（`#L63065`–`#L63071`）。
- SDES/SBES 的启用与 Update Interval 见 [[FluentSDES与SBES启用条件与Update-Interval限制]]；DES 默认常数见 [[FluentDES底层RANS模型与默认Cdes常数速查]]；LES 亚格子见 [[FluentLES亚格子模型与近壁处理速查]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.16 原文。
- [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]：公共选项在整体流程中的位置。
- [[FluentGEKO模型-系数调优顺序与分工]]：GEKO 系数调优。
- [[FluentSDES与SBES启用条件与Update-Interval限制]]：同节 SRS 选项展开。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：EWT/壁面函数选型。
- [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]：RSM 子模型与公共选项的衔接。
