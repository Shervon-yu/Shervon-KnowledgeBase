---
type: concept
title: Fluent求解方法任务页-格式默认值与出现条件速查
question: Fluent 2024 R2 的 Solution Methods 任务页与 Relaxation Options 中，压力-速度耦合、通量类型、梯度/空间离散、VOF 格式与 HOTR 有哪些默认值、选项和出现条件？
description: 依据 §51.12（含§51.11并入），速查 SIMPLE/SIMPLEC/PISO/Coupled 的默认修正、Auto Select 默认开、各方程离散格式条件、VOF 显隐式可选格式、Transient Formulation、HOTR 默认 Standard 与松弛因子 0.25/0.75。
aliases: [Solution Methods Task Page, Solution Task Page, Relaxation Options Dialog Box, HOTR, Pressure-Velocity Coupling Scheme]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.11 Solution Task Page
    lines: "#L151480-#L151491"
  - book: Ansys Fluent User's Guide
    section: §51.12 Solution Methods Task Page
    lines: "#L151492-#L151704"
  - book: Ansys Fluent User's Guide
    section: §51.12.1 Relaxation Options Dialog Box
    lines: "#L151683-#L151704"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent求解控制任务页-方程开关与欠松弛默认值速查]]"
  - "[[Fluent湍流模型对话框-默认值与适用条件速查]]"
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent通用设置-求解器网格显示与单位默认值速查]]"
  - "[[Fluent压力速度耦合算法与欠松弛]]"
  - "[[Fluent空间离散格式的选择]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent求解方法任务页-格式默认值与出现条件速查

> 覆盖《Ansys Fluent User's Guide》§51.12（`#L151492-#L151704`）并含 §51.11 Solution 任务页导航（`#L151480-#L151491`）。只列该任务页控件的默认值、可选项与出现条件；算法原理与选型理由分别见 [[Fluent压力速度耦合算法与欠松弛]]、[[Fluent空间离散格式的选择]]。

## 查询对象与口径

- §51.11 Solution 任务页只是 Solving 相关设置入口的导航，具体控件在 Solution Methods、Solution Controls 等子页（`#L151480-#L151491`）。
- 本节每个下拉的“默认值”只在原文明确写 default 时标出；其余列“可选值/条件”，不把首个选项当默认。

## 键值表：求解器、格式与耦合

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Density-Based → Formulation | Implicit；Explicit | 仅 density-based 求解器出现 | `#L151531-#L151535` |
| Density-Based → Flux Type | Roe-FDS；AUSM；Low Diffusion Roe-FDS | 仅 density-based | `#L151537-#L151539` |
| Pressure-Velocity Coupling Scheme | SIMPLE；SIMPLEC；PISO；Coupled | pressure-based；NITA 开启后单相还可用 Fractional Step、Eulerian 多相可用 Phase Coupled SIMPLE | `#L151543-#L151547` |
| Skewness Correction | **SIMPLEC 默认 0；PISO 默认 1** | 值 >0 才启用 skewness correction | `#L151551` |
| Neighbor Correction | **默认 1** | 值 >0 启用 PISO neighbor correction；推荐瞬态 | `#L151555` |
| Skewness-Neighbor Coupling | 开关/选项 | 比仅 skewness 或仅 neighbor correction 更省，但稳健性较差 | `#L151559` |
| Coupled with Volume Fraction | 选项 | 仅 Pressure-Velocity Coupling 选 Coupled 后出现 | `#L151563` |
| Pressure-Based Flux Type | Rhie-Chow: distance based；Rhie-Chow: momentum based | pressure-based 通量类型 | `#L151569-#L151571` |
| Auto Select | **默认启用** | 自动选择 Flux Type | `#L151573-#L151577` |
| Gradient | Green-Gauss Cell-Based；Green-Gauss Node-Based；Least Squares Cell-Based | 梯度离散选项 | `#L151581-#L151585` |
| Pressure | Standard；PRESTO!；Linear；Second Order；Body Force Weighted；Modified Body Force Weighted | 仅 pressure-based 出现 | `#L151589-#L151591` |
| Flow（density-based） | First Order Upwind；Second Order Upwind；Third-Order MUSCL 等 | density-based 的 flow 方程离散 | `#L151597-#L151599` |
| Momentum/Energy 等方程离散 | First Order Upwind；Second Order Upwind；QUICK；Third-Order MUSCL 等 | 各方程可选格式按原文列表 | `#L151593-#L151601` |

## 键值表：LES、VOF、瞬态与高级数值选项

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Momentum（LES/DES/SAS/SDES/SBES） | Bounded Central Differencing；Central Differencing | 仅上述尺度解析模型启用时；选 Bounded Central Differencing 后出现 BCD Scheme Boundedness（常数或表达式） | `#L151603-#L151611` |
| Volume Fraction（VOF）→ Explicit 方法 | Geo-Reconstruct；Compressive；CICSAM；Modified HRIC；QUICK | 仅 VOF 启用；Explicit 时可选这些 | `#L151613-#L151615` |
| Volume Fraction（VOF）→ Implicit 方法 | First Order Upwind；Second Order Upwind；Compressive；Modified HRIC；BGM（仅 steady state）；QUICK | 仅 VOF 启用 | `#L151613-#L151615` |
| Pseudo Time Method | Local Time Step；Global Time Step | 伪瞬态方法选项 | `#L151617-#L151619` |
| Transient Formulation | Explicit（仅 Density Based Explicit）；First Order Implicit；Second Order Implicit；Bounded Second Order Implicit | 仅 Transient 时出现 | `#L151621-#L151623` |
| Non-Iterative Time Advancement (NITA) | 开关 | 开启后 Pressure-Velocity Coupling 增加对应选项 | `#L151625-#L151627` |
| Accelerated Time Marching | 开关 | 仅 LES + constant density + unreacting | `#L151631-#L151633` |
| Frozen Flux Formulation | 开关 | 仅 Transient 可用 | `#L151635-#L151637` |
| Warped-Face Gradient Correction | **默认 fast / computationally efficient 模式** | 可改更高精度模式 | `#L151639-#L151647` |
| High-Speed Numerics | 开关 | 高速数值选项 | `#L151651-#L151653` |
| High Order Term Relaxation (HOTR) | 开关/选项 | 对高阶项做松弛 | `#L151657-#L151659` |
| Turbomachinery-Specific Numerics | 选项/按钮 | 仅 Turbo Models + steady + pressure-based + Pseudo Time Method=Global Time Step | `#L151665-#L151667` |

## 键值表：Relaxation Options (HOTR)

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Type | **默认 Standard（对 convection+diffusion）**；Convection Only 只对 convection | Convection Only 仅在 pressure-based 有 Type list | `#L151683-#L151697` |
| Variables | All Variables；Flow Variables Only | 松弛作用变量范围 | `#L151699-#L151701` |
| Relaxation Factor | **默认 0.25（稳态）；0.75（瞬态）** | HOTR 的松弛因子 | `#L151701` |

## 未定项与边界

- 本节大量下拉（各方程离散格式、Gradient、Pressure）原文只列选项，不宣布默认值；本页不把首选值写成默认值。需要默认值/算法选择理由时，与既有专题页 [[Fluent空间离散格式的选择]]、[[Fluent压力速度耦合算法与欠松弛]] 互链，不重复其内容。
- Non-Iterative Time Advancement、High-Speed Numerics、Frozen Flux 等开关的默认勾选状态原文此段未逐一写明，本页不猜。

## 相关

- [[Fluent求解控制任务页-方程开关与欠松弛默认值速查]]
- [[Fluent湍流模型对话框-默认值与适用条件速查]]
- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent通用设置-求解器网格显示与单位默认值速查]]
- [[Fluent压力速度耦合算法与欠松弛]]
- [[Fluent空间离散格式的选择]]
- [[Ansys Fluent User's Guide]]
