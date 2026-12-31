---
type: concept
title: Fluent模型列表-模型启用与互斥条件速查
question: Fluent 2024 R2 的 Models 列表与 Energy 对话框里，哪些模型在何种条件下出现、可用或互斥？
description: 依据 §51.4 引导段与 Energy 对话框，速查 Models 双击/Edit 入口、Species 下 Spark Ignition/Autoignition/Inert/NOx/Soot 的出现与互斥条件，以及 Two-Temperature 仅密度基。
aliases: [Models Task Page, Energy Dialog Box, Fluent模型列表, Species 模型条件, Two-Temperature Model]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.4 Models Task Page
    lines: "#L134468-#L141595"
  - book: Ansys Fluent User's Guide
    section: §51.4.2 Energy Dialog Box
    lines: "#L135250-#L135279"
related:
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent湍流模型对话框-默认值与适用条件速查]]"
  - "[[Fluent辐射模型对话框-默认值与出现条件速查]]"
  - "[[Fluent组分模型对话框-默认值与条件速查]]"
  - "[[Fluent离散相模型对话框-默认值与条件速查]]"
  - "[[Fluent通用设置-求解器网格显示与单位默认值速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent模型列表-模型启用与互斥条件速查

> 覆盖《Ansys Fluent User's Guide》§51.4（`#L134468-#L141595`）中的 Models 任务页总表与 Energy 对话框（`#L135250-#L135279`）。§51.4 有 7,128 行、包含数十个模型子对话框；本页只整理模型入口和出现/互斥条件，各主要模型对话框的控件默认值分见 Multiphase、Viscous、Radiation、Species、DPM 五张专页。

## 查询对象与口径

- Models 列表中双击模型或选中后点 Edit…，打开对应模型对话框（`#L134486`）。
- 某一模型是否出现取决于已启用的流向、时间、求解器与其他模型；本表汇总原文写明的出现/可用/互斥条件。

## 键值表：Models 列表入口

| 模型入口（键） | 对应对话框/章节 | 出处 |
|:---|:---|:---|
| Multiphase | Multiphase Model Dialog Box（§51.4.1） | `#L134490` |
| Energy | Energy Dialog Box（§51.4.2） | `#L134494` |
| Viscous | Viscous Model Dialog Box（§51.4.3） | `#L134498` |
| Radiation | Radiation Model Dialog Box（§51.4.4） | `#L134502` |
| Heat Exchanger | Heat Exchanger Model Dialog Box（§51.4.8） | `#L134506` |
| Species | Species Model Dialog Box（§51.4.18） | `#L134510` |
| Spark Ignition | Spark Ignition Dialog Box（§51.4.28） | `#L134514` |
| Autoignition | Autoignition Model Dialog Box（§51.4.30） | `#L134516` |
| Inert | Inert Dialog Box（§51.4.31） | `#L134518` |
| NOx | NOx Model Dialog Box（§51.4.32） | `#L134520` |
| Soot | Soot Model Dialog Box（§51.4.33） | `#L134522` |
| Decoupled Detailed Chemistry | Decoupled Detailed Chemistry Dialog Box（§51.4.37） | `#L134524` |
| Reacting Channel Model | Reacting Channel Model Dialog Box（§51.4.38） | `#L134528` |
| Discrete Phase | Discrete Phase Model Dialog Box（§51.4.40） | `#L134532` |
| Solidification & Melting | Solidification and Melting Dialog Box（§51.4.46） | `#L134536` |
| Acoustics | Acoustics Model Dialog Box（§51.4.47） | `#L134540` |
| Structure | Structural Model Dialog Box（§51.4.53） | `#L134544` |
| Eulerian Wall Film | Eulerian Wall Film Dialog Box（§51.4.54） | `#L134548` |
| Electric Potential | Potential/Electrochemistry Dialog Box（§51.4.57） | `#L134552` |

## 键值表：出现与互斥条件

| 键（模型/选项） | 出现、可用或互斥条件 | 出处 |
|:---|:---|:---|
| Spark Ignition | **仅瞬态**（transient）算例 | `#L134514` |
| Autoignition | **仅瞬态**（transient）算例 | `#L134516` |
| Inert | 仅当 Species 选 non-premixed 或 partially premixed，或已加载 PDF 文件时 | `#L134518` |
| NOx | 与 premixed combustion **不兼容** | `#L134520` |
| Soot | 所列 Soot 模型均与 premixed combustion **不兼容** | `#L134522` |
| Energy → Two-Temperature Model | **仅 density-based solver** 可用 | `#L135278` |
| Energy Equation | Energy 对话框的主开关；开启能量方程后才能使用依赖能量的模型选项 | `#L135250-#L135279` |

## 未定项与边界

- 本页只收录 Models 列表和 Energy 对话框；§51.4 其余子对话框（热交换器、火焰面、NOx/Soot 参数、声学、结构、电池等）的具体控件不在本页展开，避免把多张不相关表混成单页。
- “Soot 所有模型均不兼容 premixed”按原文 `#L134522` 照录；若后续版本改变兼容性，以版本原文为准。

## 相关

- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent湍流模型对话框-默认值与适用条件速查]]
- [[Fluent辐射模型对话框-默认值与出现条件速查]]
- [[Fluent组分模型对话框-默认值与条件速查]]
- [[Fluent离散相模型对话框-默认值与条件速查]]
- [[Fluent通用设置-求解器网格显示与单位默认值速查]]
- [[Ansys Fluent User's Guide]]
