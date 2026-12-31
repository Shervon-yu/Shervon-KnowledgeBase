---
type: concept
title: Fluent求解控制任务页-方程开关与欠松弛默认值速查
question: Fluent 2024 R2 的 Solution Controls 任务页与 Equations/Advanced 对话框中，Courant 数、松弛因子、方程启用与高级求解参数有哪些默认值和出现条件？
description: 依据 §51.13，速查 Courant Number 用途、Volume Fraction Courant 默认 200、URF 出现条件、NITA/伪时间松弛项条件、Equations 规则（density-based 的 Energy 并入 Flow）、AMG coarsening 2 与 multi-stage 系数。
aliases: [Solution Controls Task Page, Equations Dialog Box, Solution Limits Dialog Box, Advanced Solution Controls Dialog Box, Under-Relaxation Factors]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.13 Solution Controls Task Page
    lines: "#L151705-#L152206"
  - book: Ansys Fluent User's Guide
    section: §51.13.1 Equations Dialog Box
    lines: "#L151817-#L151824"
  - book: Ansys Fluent User's Guide
    section: §51.13.2 Solution Limits Dialog Box
    lines: "#L151825-#L151880"
  - book: Ansys Fluent User's Guide
    section: §51.13.3 Advanced Solution Controls Dialog Box
    lines: "#L151881-#L152206"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent求解方法任务页-格式默认值与出现条件速查]]"
  - "[[Fluent湍流模型对话框-默认值与适用条件速查]]"
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent求解控制与瞬态设置已知限制]]"
  - "[[Fluent压力速度耦合算法与欠松弛]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent求解控制任务页-方程开关与欠松弛默认值速查

> 覆盖《Ansys Fluent User's Guide》§51.13（`#L151705-#L152206`）。查 Solution Controls 任务页、Equations、Solution Limits 与 Advanced Solution Controls 的默认值/条件；与既有页冲突时以原文行号为准，不重复其算法原理。

## 查询对象与口径

- Solution Controls 任务页随求解器类型、模型与伪时间选项显示不同控件；“条件项”表示原文限定只有满足该条件才出现。
- 默认值只记原文明确写出的数值；不把建议范围写成默认。

## 键值表：Courant 数与松弛因子

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Courant Number | 数值 | **density-based fine-grid（作为 time step factor）；pressure-based steady + Coupled 时用于稳定收敛** | `#L151721-#L151729` |
| Flow Courant Number | 数值 | pressure-based coupled 多相流 | `#L151731-#L151733` |
| Volume Fraction Courant Number | **默认 200** | 仅 Coupled with Volume Fraction 出现 | `#L151735-#L151737` |
| Pseudo Time Courant Number | 数值 | 伪时间步模式 | `#L151739-#L151741` |
| Explicit Relaxation Factors | 数值 | 对 pressure-based coupled 的 momentum、pressure 显式松弛 | `#L151743-#L151745` |
| Multigrid Levels | 数值 | 仅 density-based explicit 的 FAS 多重网格 | `#L151747-#L151749` |
| Residual Smoothing → Iterations | 整数；**0 表示不做 smoothing** | 仅 density-based explicit；非零时出现 Smoothing Factor | `#L151751-#L151761` |
| Under-Relaxation Factors | 数值表 | **pressure-based：所有求解方程都显示；density-based：仅模型含 solid（CHT）、turbulence variables、viscosity 时显示** | `#L151763-#L151769` |
| Non-Iterative Solver Relaxation Factors | 数值 | **仅 NITA 时出现**；sub-iteration 的显式松弛 | `#L151771` |
| Pseudo Time Explicit Relaxation Factors | 数值 | Pseudo Time Method=Global Time Step 的 pressure-based coupled / density-based implicit 稳态 | `#L151773` |
| Pseudo Time Under-Relaxation Factors | 数值 | Pseudo Time Method=Local Time Step 的 pressure-based segregated | `#L151773` |
| Set All Species URFs Together | 按钮 | **仅 species transport 启用时可用**（同时设所有 species 的 URF） | `#L151799-#L151805` |

## 键值表：Equations / Solution Limits / Advanced

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Equations 列表 | 复选框 | 取消勾选可临时禁用方程，重新勾选可重新启用 | `#L151817-#L151824` |
| Energy 在 Equations 中的位置 | 不单独列 | **density-based 时 Energy 并入 Flow category**，不在 Equations 列表单列 | `#L151819-#L151821` |
| Solution Limits → Default / Reset | 按钮 | 将限制恢复默认值/重置 | `#L151871-#L151879` |
| Multigrid cycle | Flexible；V-Cycle；W-Cycle；F-Cycle | AMG 循环类型 | `#L151899` |
| AMG coarsening ratio | **默认 2**（每个更粗层方程数约为前一层 1/2） | AMG 粗化参数 | `#L151969` |
| Density-based explicit → cells coarsen factor | **默认 2** | 仅 density-based explicit 多重网格粗化 | `#L152055` |
| Coarse grid Courant reduction | **默认 0.9** | density-based explicit 的 coarse grid Courant 折减 | `#L152067` |
| Multi-stage 默认级数与系数 | **3-stage；0.2075、0.5915、1.0** | density-based explicit 的 multi-stage 时间积分默认 | `#L152103` |
| Gradient limiter 默认位置 | cell-to-face center 法 | 梯度限制器默认计算位置 | `#L152155-#L152159` |
| Pseudo Time Method Usage → time scale factor | **默认 1.0** | 伪时间尺度因子 | `#L152179` |

## 未定项与边界

- 欠松弛因子表（pressure、momentum、turbulence 等逐方程数值）在截图中给的是界面示例/可调值，原文此段未逐项声明默认数值；本页不把截图值当默认值，只记出现条件与默认已知的 Volume Fraction Courant Number=200。
- 与既有页 [[Fluent求解控制与瞬态设置已知限制]]、[[Fluent压力速度耦合算法与欠松弛]] 的衔接：本页只负责 §51.13 控件与默认值查表；既有页负责的限制与耦合算法不重复搬运。

## 相关

- [[Fluent求解方法任务页-格式默认值与出现条件速查]]
- [[Fluent湍流模型对话框-默认值与适用条件速查]]
- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Fluent压力速度耦合算法与欠松弛]]
- [[Ansys Fluent User's Guide]]
