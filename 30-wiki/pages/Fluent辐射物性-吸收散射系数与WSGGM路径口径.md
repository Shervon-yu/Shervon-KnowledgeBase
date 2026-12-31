---
type: concept
title: Fluent辐射物性-吸收散射系数与WSGGM路径口径
question: 各辐射模型需要定义哪些材料辐射物性，吸收系数如何用 WSGGM 按组分与路径长度计算，散射相函数与折射率如何选？
description: 依据 §8.8，汇总 P-1、Rosseland、DTRM、DO、MC 所需吸收/散射系数与折射率，WSGGM 三种路径长度口径、灰带与非灰设置、散射相函数选项及后处理变量。
aliases: [辐射物性, 吸收系数, 散射系数, 折射率, WSGGM, gray-band]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.8
    lines: "#L51294-#L51405"
related: ["[[Fluent辐射物性-各模型需定义的系数与折射率]]", "[[Fluent辐射后处理-变量类别与符号约定]]", "[[Fluent非灰辐射-波段数默认值与等效截止波长]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent辐射物性-吸收散射系数与WSGGM路径口径

启用辐射模型后（surface-to-surface 无需额外物性），在 Create/Edit Materials 设定材料辐射物性（§8.8，`#L51294-#L51317`）。各模型所需系数与既有速查 [[Fluent辐射物性-各模型需定义的系数与折射率]] 对应；本页记录 §8.8 的输入规则。

## 各模型所需物性

| 模型 | 吸收系数 a | 散射系数 σ_s | 折射率 n |
|---|---|---|---|
| P-1 | 需要 | 需要 | — |
| Rosseland | 需要 | 需要 | — |
| DTRM | 仅需吸收系数 | — | — |
| DO | 需要 | 需要 | 半透明介质需给（可含固体材料） |
| MC | 需要 | 需要 | 半透明介质需给（可含固体材料） |

（`#L51294-#L51311`；S2S 不需额外物性）

## 吸收系数（§8.8.1，`#L51318-#L51363`）

- 可给常数、温度函数、组分相关函数或 UDF；单位 **1/length**；吸收/发射项为 RTE 中 a 的函数；纯吸收时服从 Lambert 定律 $I=I_0\exp(-ax)$（8.69）。
- **WSGGM 组分相关吸收系数**（燃烧常用）：先启用 species 并确保混合含 H₂O 与 CO₂；Absorption Coefficient 下拉选 **wsggm-domain-based**（路径长度取 Fluent 按 eq5.146 计算的域平均尺度 mean beam length，无额外输入）、**wsggm-user-specified**（在 WSGGM User Specified 对话框输 Path Length）或 **user-defined-wsggm**（先按 domain-based 计算，再由 DEFINE_WSGGM_ABS_COEFF UDF 定制，可用于定制烟黑吸收系数）（`#L51334-#L51349`）。
- **非灰辐射**（灰带模型，DO/P-1/MC）：Absorption Coefficient 下拉选 **gray-band**，在 Gray-Band Absorption Coefficient 对话框为每一带输常数吸收系数（模态须立即完成）（`#L51350-#L51357`）。
- 颗粒影响：P-1/DO 在 DPM 对话框打开 Particle Radiation Interaction 才计入颗粒吸收；烟黑影响：Soot Model 对话框打开 Soot-Radiation Interaction，且须使用 WSGGM（任意辐射模型），可用 user-defined-wsggm 定制（`#L51358-#L51363`）。

## 散射系数与相函数（§8.8.2，`#L51364-#L51395`）

- 散射系数默认 **0**、各向同性；可给常数、温度函数或 UDF；单位 1/length；燃烧系统含颗粒时可增大。
- Scattering Phase Function 下拉：**isotropic**（默认，无额外输入）、**linear-anisotropic**（输入相函数系数）、**delta-eddington**（仅 DO；在 Delta-Eddington Scattering Function 对话框输 Forward Scattering Factor 与 Asymmetry Factor）、**user-defined**（仅 DO，UDF 含 φ* 与相关项）。

## 折射率与后处理（§8.8.3–§8.8.4）

- 折射率 n = 介质光速/真空光速，**默认 1**，可给常数；非灰 DO/P-1/MC 可选 **refractive-band**，在 Gray-Band Refractive Index 对话框逐带输常数（`#L51396-#L51401`）。
- 后处理：Radiation… 类别下可选 Absorption Coefficient、Scattering Coefficient、Refractive Index 显示局部值（`#L51402-#L51405`）；变量类别见 [[Fluent辐射后处理-变量类别与符号约定]]。
- 出处：[[Ansys Fluent User's Guide]] §8.8。
