---
type: concept
title: FluentBoussinesq近似公式与适用限制
question: Fluent Boussinesq 近似如何处理密度，浮力项公式是什么，什么时候不能用？
description: Boussinesq 模型除动量方程浮力项外密度取常数，浮力项按 (ρ−ρ0)g≈−ρ0β(T−T0)g 计算；成立条件为 β(T−T0)≪1；不可用于大温差、组分计算、燃烧或反应流；可加速自然对流收敛。
aliases: [Boussinesq approximation, Boussinesq模型, 浮力项近似]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.3.1.2
    lines: "#L43433-#L43439"
  - book: Ansys Fluent User's Guide
    section: §7.3.1.3
    lines: "#L43441-#L43443"
related: ["[[Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态]]", "[[Fluent浮升力驱动流动设置流程]]", "[[Fluent操作密度与修正压力定义]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentBoussinesq近似公式与适用限制

> 覆盖：《Ansys Fluent User's Guide》§7.3（#L43409-#L43574）中的 §7.3.1.2–§7.3.1.3（#L43433-#L43443）

## 定义

Boussinesq 模型：在所有求解方程中把密度当作常数值，唯独动量方程中的浮力项例外；对许多自然对流流动，它比把流体密度设为温度函数收敛更快（《Ansys Fluent User's Guide》§7.3.1.2 #L43435）。

该模型由近似 $\rho=\rho_0(1-\beta\Delta T)$ 消去浮力项中的 $\rho$ 得到（#L43439）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\left(\rho-\rho_{0}\right)g\approx-\rho_{0}\beta\left(T-T_{0}\right)g$ | （7-67） |
| **文字式** | $\left(\text{密度}_{\text{【kg/m³】}}-\text{常数密度}_{\text{【kg/m³】}}\right)\text{重力加速度}_{\text{【m/s²】}}\approx-\text{常数密度}_{\text{【kg/m³】}}\times\text{热膨胀系数}_{\text{【1/K】}}\times\left(\text{温度}_{\text{【K】}}-\text{操作温度}_{\text{【K】}}\right)\times\text{重力加速度}_{\text{【m/s²】}}$ |  |

符号：$\rho_0$ 为流动的常数密度，$T_0$ 为操作温度，$\beta$ 为热膨胀系数（#L43439）。式号沿用原文 Equation 7.67（#L43437）。

## 判据/计算

- 成立条件：$\beta(T-T_0)\ll 1$，即实际密度变化很小（#L43439）。
- 在 Operating Conditions 中输入操作温度 $T_0$，在 Create/Edit Materials 的 Density 下拉选 boussinesq 并输入常数密度，同时输入材料的热膨胀系数 $\beta$（§7.3.1.4 #L43491-#L43495）。

## 适用范围与边界

- 不适用于域内温差大的情况（§7.3.1.3 #L43443）。
- 不能与组分计算、燃烧或反应流一起使用（#L43443）。
- 所有流体材料都用 Boussinesq 时，操作密度 $\rho_0$ 不出现在体积力项中，无需另行指定（§7.3.1.5.1 #L43533）。
- 多流体材料可对每种材料分别决定是否启用 Boussinesq（§7.3.1.4 #L43497）。

## 相关

- [[Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态]]
- [[Fluent浮升力驱动流动设置流程]]
- [[Fluent操作密度与修正压力定义]]
- [[Ansys Fluent User's Guide]]
