---
type: concept
title: Fluent伪时间方法-局部与全局时间步及松弛
question: Fluent 伪时间方法的 Local Time Step 与 Global Time Step 各自适用于哪些求解器和模型，哪些模型下局部时间步被禁用？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.14，伪时间法是隐式欠松弛的一种形式：Local Time Step 只用于压力基分离算法，Global Time Step 用于压力基耦合或密度基隐式；压力基分离下结构、多相、G方程、crevice、NITA、关闭能量方程的组分输运均不可用局部时间步；压力基耦合单相（且不含电池/燃料电池/凝固熔化）默认全局时间步。
aliases: [Pseudo Time Method, 伪时间方法, Local Time Step, Global Time Step, 伪时间松弛]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.14
    lines: "#L106148-#L106362"
related: ["[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent代数多重网格AMG-循环类型与粗化松弛参数]]", "[[Ansys Fluent User's Guide]]", "[[Fluent求解器导言-压力基与密度基及算法选型]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伪时间方法-局部与全局时间步及松弛

> 页型：P-05 选型对照页（局部时间步 vs 全局时间步）。覆盖 §36.14（`#L106148-#L106362`）。

## 选择任务与约束

伪时间法是求解时可选的一种形式化隐式欠松弛（§36.14，`#L106150-#L106154`）。启用前先确定求解器与时间格式：

1. 选压力基（Pressure-Based）或密度基（Density-Based）求解器；除压力基分离算法外还必须选稳态（Steady）；
2. Solution Methods 中：压力基默认 Coupled（也可选 SIMPLE/SIMPLEC/PISO）；密度基选 Implicit Formulation；
3. 在 Pseudo Time Method 下拉框二选一：**Local Time Step**（压力基分离算法可用）或 **Global Time Step**（压力基耦合或密度基隐式可用）（`#L106156-#L106162`）。

## 候选 × 准则对照

| 准则 | Local Time Step | Global Time Step |
|---|---|---|
| 适用求解器 | 压力基分离算法（SIMPLE/SIMPLEC/PISO）（`#L106164`） | 压力基耦合或密度基隐式（`#L106164`） |
| 时间步口径 | 每个单元基于 Pseudo Time Courant Number 取局部伪 Δt（`#L106166`） | 全场统一全局伪 Δt，并配各方程伪时间/显式欠松弛（`#L106168-#L106172`） |
| 默认 | 压力基分离时可用，非默认全局 | 压力基耦合单相流动（不含电池、燃料电池、凝固/熔化模型）时默认（`#L106164`） |
| 不可用条件 | 见下方禁用清单（`#L106166-#L106170`） | 不满足上述求解器/格式条件时不可选（`#L106162`） |
| 调参入口 | Pseudo Time Courant Number（Solution Controls）；Pseudo Time Under-Relaxation Factors（`#L106166`） | Pseudo Time Explicit Relaxation Factors；Expert 页逐方程 Advanced 控件；Run Calculation 的 Pseudo Time Settings（`#L106170-#L106330`） |

**Local Time Step 不可用清单**（压力基分离算法下，`#L106166-#L106170`）：结构模型（structural model）；多相模型；G Equation 模型（预混/部分预混燃烧的一部分）；crevice 模型；NITA（非迭代时间推进）；关闭能量方程时的组分输运模型。

## 推荐分支

- **压力基分离算法**：可选局部时间步；若想加速/改善收敛，可用 Pseudo Time Courant Number 与逐方程 Pseudo Time Under-Relaxation（`#L106166`）。
- **压力基耦合或密度基隐式**：必须用 Global Time Step；先用默认欠松弛系数，出现发散或数步后残差持续上升就减小伪时间欠松弛（`#L106170`）。
- **默认自动时间尺度**：Global 的 Fluid/Solid Time Scale 默认 Automatic，由活跃物理对应时间尺度计算；Time Scale Factor 默认 1，常用加速取 3 或 10，收敛不好时少数情况降到 0.3 或 0.1；Length Scale Method 默认 Conservative（3D 网格体积立方根、2D 面积平方根），可选 Aggressive（几何最大尺度）或 User-Specified（如翼型弦长）。见 §36.14.2.3（`#L106184-#L106330`）。
- **燃烧/多组分注意**：使用燃烧模型时，物种、焓、燃烧变量方程默认只在 Expert 页手动启用后才用伪时间；UDS 默认全部禁用伪时间使用（`#L106176-#L106180`）。

## 验证与检查

- 通过 Solution Controls 的 Pseudo Time Under-Relaxation Factors 与显式欠松弛因子调参后，观察残差是否收敛；按 §36.21.1 判据除残差外还应监测阻力、换热系数等积分量（§36.21.1，`#L107836`）。
- 收敛变差先检查伪时间欠松弛是否过大；边界与限制：局部时间步禁用模型清单来自原文（`#L106168-#L106170`）。

## 相关

- [[Fluent压力速度耦合算法与欠松弛]]
- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[Fluent代数多重网格AMG-循环类型与粗化松弛参数]]
- [[Fluent求解器导言-压力基与密度基及算法选型]]
