---
type: concept
title: Fluent欧拉壁膜-求解选项与动量项启用条件速查
question: Fluent 欧拉壁膜的 Solve Momentum、Solve Energy、Solve Scalar、DPM Coupling、Phase Coupling 与 Treat Sharp Edge 各控制什么、在什么条件下可用，Momentum Options 各力项以及 Spreading、Surface Tension 的启用前提是什么？
description: 用户指南 §29.3：Solve Momentum、Solve Energy/Scalar、DPM/Phase Coupling 与 Treat Sharp Edge 的作用与可用条件；Momentum Options 各力项与 Spreading、Surface Tension 的启用前提。
aliases: [Solve Momentum, Analytical Solution, Momentum Equation, Spreading Term, Surface Tension EWF, Treat Sharp Edge, 欧拉壁膜模型选项]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.3
    lines: "#L94082-#L94281"
related:
  - "[[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]"
  - "[[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]"
  - "[[Fluent欧拉壁膜-单组分薄膜与材料类型限制]]"
  - "[[Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提]]"
  - "[[Fluent欧拉壁膜-求解控制参数与时间步速查]]"
  - "[[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]"
  - "[[Fluent拉格朗日壁膜-不兼容模型与网格限制]]"
  - "[[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-求解选项与动量项启用条件速查

> 覆盖：《Ansys Fluent User's Guide》§29.3（#L94082-#L94281）

## 定义

EWF 模型通过 `Setup → Models → Eulerian Wall Film Edit...` 打开对话框并勾选 Eulerian Wall Film 启用（《Ansys Fluent User's Guide》§29.3，#L94084-#L94092）。**Important**：若要修改网格，必须先禁用 EWF；保存修改后的网格后必须重新启用 EWF 并重新初始化算例（#L94096）。模型选项位于 Model Options and Setup 标签（#L94098）。

## 求解选项速查表

| 选项 | 控制内容 | 可用条件 / 启用后果 | 出处 |
|---|---|---|---|
| Solve Momentum | 是否求解壁膜速度；禁用时膜速度固定在当前值 | 启用后可在 Momentum Options 选 Analytical Solution 或 Momentum Equation | §29.3，#L94112-#L94114 |
| Solve Energy | 是否为液膜求解能量方程（Theory Guide 式 17.3） | — | §29.3，#L94116-#L94118 |
| Solve Scalar | 是否为液膜求解被动标量输运方程（式 17.38） | 启用后可在 Material Options 指定 Scalar Diffusivity | §29.3，#L94120-#L94122 |
| DPM Coupling | 使离散相颗粒与液膜模型交互 | 仅当 DPM 模型已启用时可用；设置位于 DPM Interaction 标签 | §29.3，#L94124-#L94126 |
| Phase Coupling | 计入膜材料（液体）与气相组分（蒸气）之间的相变，计算壁面二次相收集效率，并使能 EWF 与 VOF 多相模型的交互 | 仅当 VOF、Eulerian、或带 Slip Velocity 的 Mixture 多相模型，或 species 模型已启用时可用；设置位于 Phase Interaction 标签 | §29.3，#L94128-#L94130 |
| Treat Sharp Edge | 计入锐边效应，启用后须指定 Sharp Edge Angle | 当 edge angle 小于 Sharp Edge Angle 时，膜壁边缘按 boundary edge 处理：液膜从壁面脱离而不绕边贴附；若同时启用 DPM，则该膜壁边缘按 separation edge 处理 | §29.3，#L94132-#L94134 |

## Momentum Options 与力项

| 方法 / 项 | 含义 | 启用前提 | 出处 |
|---|---|---|---|
| Analytical Solution | 用外部流动剪切与重力解析计算膜速度，不求解动量方程 | Solve Momentum 启用 | §29.3，#L94136-#L94140 |
| Momentum Equation | 求解膜动量方程（Theory Guide 式 17.2） | Solve Momentum 启用 | §29.3，#L94140-#L94142 |
| Gravity Force | 式 17.2 右端第二项，沿重力平行壁面的分量加速液膜 | Momentum Equation 方法 | §29.3，#L94146-#L94150 |
| Surface Shear Force | 式 17.2 右端第三项，沿外部流动方向加速液膜 | Momentum Equation 方法 | §29.3，#L94152-#L94154 |
| Pressure Gradient | 式 17.2 右端第一项，逆外部压力梯度方向加速液膜；例：机翼前缘高压、翼面顶部低压时推动均匀液膜向顶部低压区移动 | Momentum Equation 方法 | §29.3，#L94156-#L94158 |
| Spreading Term | 式 17.2 的 $P_h$ 项，负责铺展，逆膜厚梯度方向加速液膜向较薄区域流动 | **仅当 Pressure Gradient 与 Gravity Term 都选中时可用** | §29.3，#L94160-#L94162 |
| Surface Tension | 式 17.2 的 $P_\sigma$ 项 | **仅当 Pressure Gradient 选中时可用** | §29.3，#L94164-#L94166 |

其他相关选项（DPM/Phase Interaction、相变、接触角、VOF 转捩、Material Options）见 [[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]、[[Fluent欧拉壁膜-单组分薄膜与材料类型限制]]、[[Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提]]。TUI `define/models/eulerian-wallfilm/model-options` 也可定义 EWF 设置与离散格式（#L94280）。

## 适用范围与边界

- Solve Momentum 禁用时膜速度固定为已有值；“不求解动量方程”只对应 Momentum Options 里的 Analytical Solution（由外流剪切与重力直接给出速度），两者不同（#L94112-#L94114、#L94140）。
- 各力项的选择依赖见上表；原文未给出各力项默认勾选状态，本页不补造默认值（#L94146-#L94166）。
- DPM Coupling 的注射命名/材料一致性是额外门槛，见 [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]；改网格前禁用并重新初始化规则见 #L94096。

## 相关

- [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]：总体步骤与网格操作时机。
- [[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]：DPM/Phase Interaction 标签选项。
- [[Fluent欧拉壁膜-单组分薄膜与材料类型限制]]：Film Material 与物性方法。
- [[Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提]]：两个依赖项的独立要点。
- [[Fluent欧拉壁膜-求解控制参数与时间步速查]]：Solution Method and Control 标签。
- [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]：DPM 耦合的注射门槛。
- [[Fluent拉格朗日壁膜-不兼容模型与网格限制]]：LWF 与 EWF 的互斥关系对照。
- [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]：VOF/多相背景。
- [[Ansys Fluent User's Guide]]：出处原书。
