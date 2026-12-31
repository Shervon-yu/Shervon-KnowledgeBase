---
type: concept
title: Fluent质量扩散系数-方法选型与输入流程
question: Fluent 物种输运的质量扩散系数有哪些输入方法，稀薄/多组分/动能理论/用户自定义各怎么用，湍流 Schmidt 数与热扩散如何配套？
description: 依据 §8.9，对比 constant-dilute-appx、dilute-approx、unity-lewis-number、kinetic-theory、multicomponent、user-defined 的适用与限制，并给出 Sc_t 默认 0.7、各向异性多孔扩散与热扩散输入。
aliases: [质量扩散系数, mass diffusivity, multicomponent, unity lewis number, turbulent Schmidt number]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.9
    lines: "#L51406-#L51613"
related: ["[[Fluent组分扩散能量源-求解器差异与关闭条件]]", "[[Fluent动能理论物性-所需LJ参数与自由度速查]]", "[[Fluent混合物材料-组分物性副本不自动传播]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent质量扩散系数-方法选型与输入流程

物种输运的扩散可用 **Fickian 扩散（默认）** 或 **Full Multicomponent Diffusion**（推荐扩散主导的层流如 CVD；在 Species Model 对话框勾选，计算昂贵；湍流不推荐）（§8.9，`#L51406-#L51433`、`#L51548-#L51561`）。扩散系数单位 m²/s（英制 ft²/s）。

| Mass Diffusivity 下拉（mixture 材料） | 含义 | 输入与限制（§8.9.1） |
|---|---|---|
| constant-dilute-appx | 所有物种共用同一常数 D_i,m | 输一个值；自动用 Fickian；**不可用于 Full Multicomponent Diffusion**（`#L51440-#L51441`、`#L51484-#L51491`） |
| dilute-approx | 逐物种给 D_i,m 常数或温度多项式（8.70） | 启用传热才可选 polynomial；自动 Fickian；不可用于 Full Multicomponent（`#L51442-#L51443`、`#L51492-#L51515`） |
| unity-lewis-number | 无额外输入，假定所有物种 Lewis 数=1 | Lewis 数=热扩散率/质扩散率（Pr/Sc 之比）；适用于高度湍流、层流扩散贡献小的场合；不可用于 Full Multicomponent（`#L51444-#L51449`） |
| kinetic-theory | 由动能理论算二元扩散 D_ij（**仅 ideal gas law 时可用**） | 为每个物种（fluid 材料）定义 Lennard-Jones σ_i 与 (ε/k_B)_i；见 [[Fluent动能理论物性-所需LJ参数与自由度速查]]（`#L51450-#L51452`、`#L51536-#L51547`） |
| multicomponent | 逐对给二元扩散 D_ij（常数或温度多项式 8.71，传热开启才可多项式） | 非稀薄混合物用；求解器按 eq7.3 计算，启用 Full Multicomponent 时按 eq7.8（`#L51453-#L51457`、`#L51516-#L51535`） |
| user-defined | 单一 UDF 适用全部质量扩散系数 | DEFINE_DIFFUSIVITY（`#L51458-#L51460`） |

## 配套设置

1. 需 Full Multicomponent 时先在 Species Model 对话框启用；需热扩散（Soret/Dufour）时启用 Thermal Diffusion。2. 打开 mixture 材料 Create/Edit，在 Mass Diffusivity 选方法并按上表输入。3. 湍流：可在 Viscous Model 的 Model Constants 改 **Turbulent Schmidt Number**，默认 **0.7**，对所有湍流流动量/质量湍流扩散比量级为 1，通常无需改（§8.9.2，`#L51548-#L51561`）。4. 多孔介质各向异性物种扩散：Fluid 对话框启用 **Porous Zone** → Porous Zone 标签勾 **Anisotropic Species Diffusion** → 输矩阵分量；默认单位矩阵（各向同性）；可乘迂曲度修正（§8.9.3，`#L51562-#L51583`）。5. 开启 Thermal Diffusion 后，在 mixture 的 Thermal Diffusion Coefficient 下拉选 kinetic-theory（由 eq7.17 算，无需输入）、specified（逐物种在 Thermal Diffusion Coefficients 对话框输 D_T,i 常数或温度多项式）或 user-defined（§8.9.4，`#L51584-#L51613`）。

## 边界提示

- 稀薄混合物：全部物种质量分数远小于一个主组分 → constant-dilute-appx 或 dilute-approx；非稀薄混合物 → 给二元 D_ij。
- 区分：本页是**物种输运质量扩散系数**；用户自定义标量（UDS）的扩散率（逐标量常数/多项式/各向异性/UDF）见 [[FluentUDS扩散率-各向同性与各向异性选项速查]]。
- 出处：[[Ansys Fluent User's Guide]] §8.9。
