---
type: concept
title: FluentSutherland与幂律黏度-系数与默认空气值
question: Sutherland 定律与黏度幂律的两系数、三系数公式及空气默认系数是什么，输入时有什么单位要求？
description: 依据 §8.4.2.1–§8.4.2.2，列出 Sutherland（eq8.24/8.25）与幂律（eq8.26/8.27）公式、空气系数、两系数法必须用 SI 单位及对话框输入项。
aliases: [Sutherland黏度, 黏度幂律, Sutherland Law, power-law viscosity]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.4.2.1
    lines: "#L50434-#L50485"
  - book: Ansys Fluent User's Guide
    section: §8.4.2.2
    lines: "#L50486-#L50539"
related: ["[[Fluent黏度模型选型-温度函数动能理论与非牛顿]]", "[[Fluent分段线性与多项式物性-点数范围与越界取值]]", "[[Fluent动能理论物性-所需LJ参数与自由度速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSutherland与幂律黏度-系数与默认空气值

## Sutherland 定律（§8.4.2.1，`#L50434-#L50485`）

- 两系数法：$\mu=\dfrac{C_1 T^{3/2}}{T+C_2}$（8.24），μ 单位 kg/(m·s)，T 为静温 K。空气中等温压：**C₁=1.458×10⁻⁶ kg/(m·s·K^1/2)，C₂=110.4 K**。
- 三系数法：$\mu=\mu_0\left(\dfrac{T}{T_0}\right)^{3/2}\dfrac{T_0+S}{T+S}$（8.25）。空气：**μ₀=1.716×10⁻⁵ kg/(m·s)，T₀=273.11 K，S=110.56 K**（有效温度/Sutherland 常数）。
- 输入：Viscosity 下拉选 sutherland → Sutherland Law 对话框选 Two Coefficient Method 或 Three Coefficient Method；两系数法**必须用 SI 单位**；填 C1、C2 或 μ₀、T₀、S；可选 Primary Independent Variable 与 Min/Max 预览。

## 幂律黏度（§8.4.2.2，`#L50486-#L50539`）

- 两系数法：$\mu=B T^{\,n}$（8.26）；空气 **B=4.093×10⁻⁷，n=2/3**。
- 三系数法：$\mu=\mu_0\left(\dfrac{T}{T_0}\right)^n$（8.27）；空气 **μ₀=1.716×10⁻⁵ kg/(m·s)，T₀=273 K，n=2/3**。
- 适用：稀薄气体、中等温度；精度略低于 Sutherland。输入：Viscosity 下拉选 power-law → Power Law 对话框选两/三系数法；两系数法**必须用 SI 单位**；填 B 与 Temperature Exponent 或 μ₀、T₀、n。

## 边界提示

- 此处 power-law 是**气体黏度-温度幂律**，与 §8.4.6.2 非牛顿幂律（剪切速率相关）不同；后者见 [[Fluent非牛顿黏度-四模型公式与适用限制]]。
- 出处：[[Ansys Fluent User's Guide]] §8.4.2.1–§8.4.2.2。
