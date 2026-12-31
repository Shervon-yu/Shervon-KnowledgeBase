---
type: concept
title: Fluent动能理论物性-所需LJ参数与自由度速查
question: 用动能理论定义黏度、导热、比热与质量扩散时，各需要输入哪些 Lennard-Jones 参数和物质量，单位和缺省规则是什么？
description: 依据 §8.13，速查 ideal-gas 前提下 kinetic-theory 可用于黏度、导热、比热、质量扩散的各自必填参数：σ（Å）、ε/k_B（温度）、自由度 f；导热无需输入；并给出设置步骤。
aliases: [动能理论参数, Kinetic Theory, Lennard-Jones参数, 特征长度, 能量参数, 自由度]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.13
    lines: "#L51640-#L51685"
related: ["[[Fluent黏度模型选型-温度函数动能理论与非牛顿]]", "[[Fluent比热容-定义方式与混合物混合律]]", "[[Fluent质量扩散系数-方法选型与输入流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动能理论物性-所需LJ参数与自由度速查

**前提：仅当启用 ideal gas law 时**，可用 kinetic theory 定义：黏度（流体）、导热（流体）、比热 Cp（流体）、质量扩散系数（多物种混合物）；传热/传质由各流体材料的动能理论参数计算（§8.13，`#L51640-#L51665`）。本节为 [[Fluent黏度模型选型-温度函数动能理论与非牛顿]] 等页所述的动能理论参数集中口径。

| 要计算的物性 | 所需输入（每个 constituent species / fluid 材料） | 说明 |
|---|---|---|
| 黏度（§8.4.3, eq8.28–8.29） | **L-J Characteristic Length σ**（Lennard-Jones σ，单位 **Å**）；**L-J Energy Parameter ε/k_B**（单位：**绝对温度**） | μ=2.67×10⁻⁶·√(M_w T)/(σ²Ω_μ)，Ω_μ=Ω_μ(T*)；T*=T/(ε/k_B)（`#L50540-#L50563`、`#L51808`） |
| 导热（§8.5.3, eq8.48） | **无需输入** | 由式 8.48 用 μ 与 c_p 计算（`#L50830-#L50839`、`#L51810-#L51811`） |
| 比热 Cp（§8.7.3, eq8.67） | **Degrees of Freedom（自由度 f，无量纲）** | c_p,i=½(R/M_w,i)(f_i+2)；Cp 下拉选 kinetic-theory（`#L51268-#L51275`、`#L51812-#L51813`） |
| 质量扩散（多组分，§8.9.1.3） | 每个物种 i 的 **σ_i 与 (ε/k_B)_i** | 用于混合物质量扩散率（Theory Guide eq7.10）（`#L51814-#L51816`） |

## 设置步骤（§8.13.1，`#L51666-#L51685`）

1. 在流体材料的 Viscosity、Thermal Conductivity 或 Cp，或在 mixture 材料的 Mass Diffusivity 下拉中选 **kinetic-theory**。
2. 若所选材料为流体材料，为该材料（各 constituent species）设置动能理论参数：L-J Characteristic Length（Å）、L-J Energy Parameter（绝对温度单位）、Degrees of Freedom（仅用动能理论算 Cp 时需填）。
3. 全部参数取值可查文献（如原文引用文献 [65]）。

## 边界提示

- 无 σ、ε/k_B 或自由度时对应物性无法由动能理论计算；导热虽无额外输入，仍依赖已指定的 μ 与 c_p。
- 出处：[[Ansys Fluent User's Guide]] §8.13。
