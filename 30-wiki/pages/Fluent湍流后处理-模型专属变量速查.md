---
type: concept
title: Fluent湍流后处理-模型专属变量速查
question: Fluent 的 Turbulence 后处理列表里，SA、k-epsilon、k-omega、转捩、RSM、LES 与 ELES 各自有哪些专属变量，DES/SDES/SBES 额外输出什么？
description: §15.20 模型专属变量：SA 有 Modified Turbulent Viscosity 与 Wall Yplus；k-ε/k-ω 有 k、Epsilon、Wall Ystar、Re_y；Transition SST 有 Intermittency；RSM 有六个 Reynolds Stress；LES 有 Subgrid 变量；DES 增加耗散乘子与 Shielding Function。
aliases: [Turbulence Variables, Subgrid Turbulent Viscosity, Subgrid Kinetic Energy, Wall Ystar, Reynolds Stress postprocessing, Intermittency, DES TKE Dissipation Multiplier, Shielding Function]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.20
    lines: "#L63455-#L63962"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流时均统计-Sampled-Time与仅内部单元口径]]", "[[Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[FluentLES统计稳态模拟流程-初始化到统计采样]]", "[[FluentLES亚格子模型与近壁处理速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流后处理-模型专属变量速查

> 覆盖：《Ansys Fluent User's Guide》§15.20.1–§15.20.3（#L63455-#L63962）

## 定义

Fluent 在 Contours/Report 等的 **Turbulence...** 类别中按所用模型提供不同变量；部分变量只在启用相应选项或组合（DES/DDES/SDES/SBES、动态亚格子）时出现（§15.20 `#L63455`–`#L63962`）。本页按模型键给出可查变量。

## P-04 变量速查表

| 模型 / 选项 | 专属变量（键名） | 出现条件 / 备注 | 出处 |
|:---|:---|:---|:---|
| SA | Modified Turbulent Viscosity、Turbulent Viscosity、Effective Viscosity、Turbulent Viscosity Ratio、Effective Thermal Conductivity、Effective Prandtl Number、Wall Yplus；Curvature Correction Function f_r | f_r 仅在启用 Curvature Correction 时出现 | `#L63459`–`#L63469` |
| SA + DES | 额外 DES TKE Dissipation Multiplier f_d（式 4.279 系列）、Q Criterion Normalized/Raw、Lambda2 Criterion（Velocity 类别） | 启用 DES 后出现 | `#L63471`–`#L63475` |
| k-ε（Standard/RNG/Realizable） | k、Turbulent Intensity、Epsilon、Production of k、Turbulent Viscosity、Effective Viscosity、Turbulent Viscosity Ratio、Effective Thermal Conductivity、Effective Prandtl Number、Wall Ystar、Wall Yplus、Curvature Correction Function f_r | Re_y（Turbulent Reynolds Number）仅 Enhanced Wall Treatment 出现；f_r 仅曲率修正 | `#L63477`–`#L63489` |
| Realizable k-ε + DES | 额外 DES TKE Dissipation Multiplier（Eq.4.279）及 Q/Lambda2 准则 | 启用 DES | `#L63491`–`#L63495` |
| k-ω 系列（含 BSL/SST） | k、Turbulent Intensity、Epsilon、Intermittency（如适用）、Omega、Production of k、涡粘度类、Wall Ystar/Yplus、f_r 等 | Re_y 为 EWT 相关；SAS 增加 Q 准则 | `#L63497`–`#L63505` |
| k-ω + DES（BSL/SST） | DES TKE Dissipation Multiplier（FDES/FIDDES，Eq.4.283/4.287；LES 区增大 k 的耗散使涡粘度下降）、Q 准则 | 取决于启用 DDES/IDDES 等屏蔽函数 | `#L63507`–`#L63515` |
| SDES / SBES | Shielding Function；Q Criterion Normalized/Raw、Lambda2 Criterion | 与底层模型组合时出现 | `#L63517`–`#L63521` |
| Transition k-kl-ω | k、Laminar Kinetic Energy、Total Fluctuation Energy、Turbulent Intensity、Epsilon、Omega、Production of k、Production of laminar k、Turbulent Viscosity（large-scale / small-scale）、Effective Viscosity 等、Wall Ystar/Yplus、Re_y、f_r | 转捩专用两方程变量 | `#L63523`–`#L63533` |
| Transition SST（γ-Re_θ） | Intermittency、Intermittency Effective、Momentum Thickness Re、Geometric Roughness Height、Omega、k 类、Epsilon、Production of k、f_r、Wall Ystar/Yplus、Re_y | 组合 SAS/DES/SDES/SBES 时再叠加对应 Q/Shielding/FDES 变量 | `#L63535`–`#L63543` |
| RSM（ε 基 / ω 基） | k、Turbulent Intensity、Reynolds Stress 的 UU、VV、WW、UV、VW、UW 分量、Production of k、Epsilon、Turbulent Viscosity 类、Re_y、f_r；Omega 仅 ω 基 RSM 有 | SAS 组合叠加 Q 准则；Stress-Omega/BSL 有相应变量 | `#L63545`–`#L63555` |
| LES | Turbulence Kinetic Energy、Turbulence Intensity、Subgrid Kinetic Energy、Production of k、Subgrid Turbulent Viscosity、Subgrid Effective Viscosity、Subgrid Turbulent Viscosity Ratio、Subgrid Filter Length、Subgrid Test-Filter Length、Subgrid Dissipation Rate、Subgrid Dynamic Viscosity Const、Subgrid Dynamic Prandtl Number、Subgrid Dynamic Sc of Species、Subtest Kinetic Energy 等；Wall Ystar/Yplus、f_r | 动态量仅 Dynamic LES 亚格子模型（Dynamic Smagorinsky 或 Smagorinsky-Lilly+Dynamic Stress/Kinetic-Energy Transport）出现 | `#L63557`–`#L63583` |
| ELES（嵌入式 LES） | 显示为 LES Subgrid Turbulent Viscosity 的局部代数亚格子涡粘度；Turbulent Viscosity / Turbulent Viscosity Ratio 指冻结/被动的全局模型；Subgrid Test-Filter Length 等动态量取决于 Dynamic LES 亚格子 | ELES 区内局部亚格子模型贡献进入动量方程 | `#L63585`–`#L63601` |

## 自定义量与统计口径

- **15.20.1 自定义场函数**：可经 User-Defined → Field Functions → Custom 新建，例如 $G_k/(\rho\varepsilon)$、$\eta\equiv S k/\varepsilon$、由 Boussinesq 式反算雷诺应力等（`#L63603`–`#L63623`）。
- **15.20.2 时均统计**：Data Sampling 的 Resolved UV/UW/VW Reynolds Stress、Resolved UT/VT/WT Heat Flux、RMSE/Mean Mass Fraction、Unsteady Wall Statistics 等只在瞬态统计采样中出现；Sampled Time 与数据集数、仅内部单元口径详见 [[Fluent湍流时均统计-Sampled-Time与仅内部单元口径]]（`#L63889`–`#L63943`）。
- **15.20.3 诊断用法**：显示湍流粘度比判断湍流是否充分发挥；详见 [[Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级]]（`#L63945`–`#L63962`）。
- **未列出的通用变量**（如 Wall Yplus 的具体壁面函数定义）取决于近壁处理；`Wall Ystar` 主要用于壁面函数/EWT 的诊断，二者含义不同。

## 相关

- [[Ansys Fluent User's Guide]]：§15.20 原文。
- [[Fluent湍流时均统计-Sampled-Time与仅内部单元口径]]：时均统计口径。
- [[Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级]]：诊断经验。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：哪些选项会解锁这些变量。
- [[FluentLES统计稳态模拟流程-初始化到统计采样]]：LES 统计量采样流程。
- [[FluentLES亚格子模型与近壁处理速查]]：LES 亚格子模型。
