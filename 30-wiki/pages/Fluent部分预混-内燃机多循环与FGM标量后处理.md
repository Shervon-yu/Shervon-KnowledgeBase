---
type: concept
title: Fluent部分预混-内燃机多循环与FGM标量后处理
question: 部分预混各燃烧模型能否用于内燃机缸内燃烧，仿真多循环时用什么方法自动计入缸内滞留已燃气体与 EGR，以及 FGM 标量质量分数在哪里后处理？
description: 单点结论：部分预混各模型均可用于缸内燃烧；模拟多循环时可用惰性物种模型（Inert Model）表示滞留燃烧产物与 EGR，并用 Dynamic Mesh Event 计算惰性成分、把已燃气体转惰性并在循环间重置燃烧；对 G 方程模型这是自动模拟多循环缸内燃烧并计入上循环滞留已燃气的唯一方法；FGM 标量质量分数在 Premixed Combustion… 后处理类别报告。
aliases: [in-cylinder partially premixed, multi-cycle in-cylinder combustion, inert EGR reset event, FGM scalar postprocessing category]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.9
    lines: "#L75170-#L75175"
  - book: Ansys Fluent User's Guide
    section: §20.3.2.10
    lines: "#L75176-#L75182"
related: ["[[Fluent惰性Inert模型-启用与初始化流程]]", "[[Fluent惰性EGR重置-质量分数与混合分数更新规则]]", "[[Fluent部分预混-FGM标量输运选择与后处理求解流程]]", "[[Fluent柴油非稳态小火焰-内燃机设置与复位流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-内燃机多循环与FGM标量后处理

> 覆盖：§20.3.2.9–§20.3.2.10（#L75170-#L75182）

## 结论（两条可独立引用）

1. **内燃机适用性**：部分预混燃烧的**每一种**模型都可用于模拟缸内燃烧（#L75172）。
2. **多循环唯一自动方法（G 方程）**：模拟多循环内燃机时，可选择用**惰性物种模型（inert species model）**模拟滞留燃烧产物和废气再循环（EGR）；Fluent 还提供 **Dynamic Mesh Event** 用于计算惰性成分、把已燃气体转为惰性并重置燃烧过程以备下一循环。**对 G 方程模型而言，这是自动模拟多缸内燃烧循环并计入上一循环残留在缸内已燃气的唯一方法**（#L75172-#L75174）。

## 多循环建模流程（概要）

1. 为发动机多循环计算设置瞬态、动网格与相应曲轴角时间步（内燃机建模见相关章节）#L75172。
2. 启用**惰性物种模型**（Setting Up the Inert Model，§20.1.9），定义惰性气体成分/边界与初始化（见 [[Fluent惰性Inert模型-启用与初始化流程]]）#L75172。
3. 配置燃烧模型（G 方程预混/部分预混/FGM 等）#L75172。
4. 在 **Dynamic Mesh Events** 中定义**重置 Inert EGR**（Resetting Inert EGR，见 [[Fluent惰性EGR重置-质量分数与混合分数更新规则]]）：每个循环末计算惰性成分、把已燃气转惰性并复位燃烧，使下一循环能计入滞留已燃气 #L75172-#L75174。
5. 运行多循环检查每循环末重置是否触发、惰性质量分数分布与缸压曲线是否合理 #L75174。

## FGM 标量输运后处理

- 用 FGM Scalar Transport 额外求解在 Select Transported Scalars 对话框选定的 FGM 标量时，Fluent 提供额外报告选项 #L75176-#L75178。
- 报告 FGM 标量质量分数的量位于后处理对话框的 **Premixed Combustion…** 类别中 #L75178。
- 标量选择、边界给定、PDF 表计算与后处理模式求解步骤见 [[Fluent部分预混-FGM标量输运选择与后处理求解流程]] #L74870-#L74896。

## 边界

- 惰性模型+重置事件是 **G 方程**下的唯一自动多循环途径；其他模型并非唯一（它们可能用别的方式，但 G 方程不可）#L75174。
- 使用 Inert EGR Reset 前须启用惰性物种模型并定义好相关事件（Dynamic Mesh Event 与燃烧重置事件配合）；只建动网格事件不会自动转换已燃气体 #L75172-#L75174。
- FGM 标量后处理仅在选过 FGM Scalar Transport 且求解了相应标量后可见；未求解则无该质量分数场 #L75176-#L75178。
- 本页仅列部分预混内燃机多循环与 FGM 后处理要点；PREMIX 内燃机缸内流动/喷油/点火设置见 §21 与内燃机章节 #L75172。

## 相关

- [[Fluent惰性Inert模型-启用与初始化流程]]
- [[Fluent惰性EGR重置-质量分数与混合分数更新规则]]
- [[Fluent部分预混-FGM标量输运选择与后处理求解流程]]
- [[Fluent柴油非稳态小火焰-内燃机设置与复位流程]]
