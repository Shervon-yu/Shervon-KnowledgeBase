---
type: concept
title: Fluent湍流时均统计-Sampled-Time与仅内部单元口径
question: Fluent 的 Data Sampling for Time Statistics 中 Sampled Time 与采样数据集数如何换算，时均统计量为什么只统计内部单元而不包含壁面？
description: 用户指南 §15.20.2：启用 Data Sampling for Time Statistics 后按采样间隔计算均值与 RMSE；Sampled Time 为采样总时长，恒定时间步时 Sampled Time/Δt 即数据集个数，变时间步按当前 Δt 加权。重要：均值统计只在内部单元采集，壁面不计；在壁面绘制均值实际取相邻贴壁内部单元值。采样后增删统计范围建议重新初始化流动统计。
aliases: [Sampled Time, Data Sampling for Time Statistics, Unsteady Statistics, 时均统计, 采样时间, 内部单元统计口径]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.20.2
    lines: "#L63889-#L63943"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentLES统计稳态模拟流程-初始化到统计采样]]", "[[Fluent湍流后处理-模型专属变量速查]]", "[[Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[Fluent残差定义与收敛判据]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流时均统计-Sampled-Time与仅内部单元口径

> 覆盖：《Ansys Fluent User's Guide》§15.20.2（#L63889-#L63943）

## 定义

在 Run Calculation 启用 **Data Sampling for Time Statistics** 后，Fluent 每隔 Sampling Interval 采集一次流场并在线计算均值与标准差（RMSE）等统计量；求解结束后可在后处理对话框的 **Unsteady Statistics...** 类别中查看并绘制这些统计量（§15.20.2 `#L63889`–`#L63895`）。本页是统计采样时长与空间统计范围的判据。

## 判据 / 口径

1. **采样间隔与统计频率**：每个采样间隔计算一次时均量与 RMSE；Sampling Interval 以时间步数计（`#L63889`–`#L63891`）。
2. **Sampled Time 与数据集数**：
   - 对**恒定时间步长**：`Sampled Time / Δt` 等于参与统计的数据集个数（`#L63899`–`#L63903`）。
   - 对**变时间步长**：统计量按每个样本的当前 Δt 加权，Sampled Time 不等于简单样本数乘固定 Δt（`#L63903`）。
3. **空间统计范围（重要限制）**：时均统计量**只在内部单元（interior cells）采集，不在壁面（wall surfaces）上采集**。若在壁面上绘制时均量，Fluent 实际绘制的是与该壁面相邻的内部单元的均值（`#L63933`–`#L63937`）。
4. **统计量含义**：Resolved Reynolds Stress（如 Resolved UV/UW/VW）、Resolved Heat Flux、Resolved Mass Fraction 的均值/RMSE 等，是对采样流场的统计评估，**不是**模型中由 RANS 模型化的湍流脉动（`#L63907`–`#L63913`）。
5. **采样范围变更**：在 Sampling Options 对话框选择包含/排除哪些统计量与区域、或使用 Zone-Specific Sampling Options 后，若改动统计集合，指南建议**重新初始化流动统计**（`init-flow-statistics`）以避免混合口径旧样本（`#L63915`–`#L63923`）。

## 适用范围与边界

- 仅适用于瞬态解启用 Data Sampling 的情形；稳态 RANS 没有时间采样统计。
- 壁面相关统计（Unsteady Wall Statistics）另列于 §15.20.2 的统计项中，但均值场抽样本身不含壁面节点（`#L63927`–`#L63937`）。
- 采样前的初始化、清除统计与运行时长见 [[FluentLES统计稳态模拟流程-初始化到统计采样]]。
- 变量名与后处理类别见 [[Fluent湍流后处理-模型专属变量速查]]；RANS 的湍流粘度比经验量级见 [[Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.20.2 原文。
- [[FluentLES统计稳态模拟流程-初始化到统计采样]]：采样前后流程。
- [[Fluent湍流后处理-模型专属变量速查]]：统计类别外的模型专属变量。
- [[Fluent湍流后处理-充分发展RANS的湍流粘度比经验量级]]：诊断时看什么量。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：公共选项速查。
- [[Fluent残差定义与收敛判据]]：稳态收敛判据。
