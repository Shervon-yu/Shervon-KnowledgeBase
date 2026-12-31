---
type: concept
title: Fluent瞬态统计与通量报告口径
question: Fluent 对瞬态数据做时间统计（Data Sampling for Time Statistics）时，均值、RMS、RMSE 与最小值、最大值、运行时 DFT 从哪启用、Sampled Time 如何折算样本数、变时间步长时如何加权？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.13.5，瞬态后处理与稳态类似：可读任意时刻的数据文件，输出带回当前时间标签，force/surface 报告定义文件可回读绘时间历程；
aliases: [Data Sampling for Time Statistics, 时间统计, Unsteady Statistics, Sampled Time, RMS, RMSE, Accum DPM Parcels in Cell]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.13.5
    lines: "#L106060-#L106085"
related: ["[[Fluent运行时DFT-单频与频带口径]]", "[[Fluent稳态统计采样-向量幅值的两种口径]]", "[[Fluent残差定义与收敛判据]]", "[[FluentDPM-粒子追踪统计数字含义]]", "[[Ansys Fluent User's Guide]]", "[[Fluent瞬态计算-运行配置与CFL误差自适应时间步流程]]", "[[Fluent统计监控与求解量速查]]", "[[Fluent求解动画-存储类型与回放导出速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent瞬态统计与通量报告口径

## 单点断言

开启 **Data Sampling for Time Statistics** 后，Fluent 对 Sampling Options 与 Zone-Specific Sampling Options 中启用/选中的量与自定义场函数计算**时间平均（mean）、均方根（RMS）、均方根误差（RMSE）**；若在 Zone-Specific 选项里勾选相应开关，还额外提供 **minimum、maximum 和运行时 DFT**（§36.13.5，`#L106078`）。结果出现在后处理变量下拉的 **Unsteady Statistics...** 类别（离散相为 **Unsteady DPM Statistics...**）（`#L106082`）。

## 依据

- **读取与时间标签**：可读取计算中任时刻保存（手动或 autosave）的数据文件；File → Read → Data...；此后图形/数值输出都会带上当前数据集的时间值（`#L106062-#L106068`）。
- **报告文件回读**：若把 force 或 surface 报告定义保存成文件（见 §36.13 输入步骤 5），可回读并绘制监控量时间历程；原文 Figure 36.27 为时间周期解的升力系数曲线（`#L106072-#L106076`）。
- **统计量与样本**：时间平均取瞬时值的平均、RMS、RMSE；Sampled Time 显示数据采样覆盖的时间（`#L106078`、`#L106080`）。
- **样本数折算**：多数量在时间步长恒定时可 `Sampled Time / Δt` 得已收集数据集数量（`#L106080`）。
- **DPM 特例**：离散相量只在颗粒穿过单元时采样、不一定在每个采样间隔都采样；样本数另存于后处理变量 **Accum DPM Parcels in Cell**（关联 Reporting of Unsteady DPM Statistics，`#L106080`）。
- **变时间步长**：时间步长变化时，每个数据集的贡献自动按其**当前时间步长加权**，无需手动换算（`#L106080`）。
- **输出示例**：Contours 对话框 Contours of 下拉可选 Unsteady Statistics... → RMSE-uns-custom-functon-0，显示名为 uns-custom-functon-0 的自定义场函数的 RMSE（`#L106082`）。

## 判据 / 使用口径

| 项 | 口径 |
|---|---|
| 启用位置 | Run Calculation 任务页 Data Sampling for Time Statistics（关联 Performing Time-Dependent Calculations）（`#L106078`） |
| 变量入口 | Sampling Options（与稳态采样同名对话框）及 Zone-Specific Sampling Options |
| 结果类别 | Unsteady Statistics... / Unsteady DPM Statistics... |
| mean/RMS/RMSE | 所选量均可得；Zone-Specific 还可加 min/max/运行时 DFT |
| Sampled Time | 恒定 Δt 时 ÷Δt = 样本数（DPM 例外） |
| DPM 样本数 | Accum DPM Parcels in Cell |
| 变 Δt | 各贡献按当前 Δt 自动加权 |

## 适用范围与边界

- 统计是**时间加权**平均，与迭代平均的稳态统计（§36.12.3，见 [[Fluent稳态统计采样-向量幅值的两种口径]]）口径不同：瞬态统计用采样时刻的瞬时值与 Δt 加权。
- 运行时的 DFT 字段有单独限制（密度基显式瞬态不可用、须恒定时间步长等），见 [[Fluent运行时DFT-单频与频带口径]]。
- 原文只给出 mean/RMS/RMSE 的计算对象与样本计数，未在 §36.13.5 内重列 mean/RMS/RMSE 的公式；公式定义见 §36.15.1.1 及报告定义相关章节。
- "通量报告"口径的专门条目（压力功/黏性功适用条件等）在既有页 [[Fluent通量报告-压力功与黏性功适用条件]] 与 FluxReports 速查页，本页只覆盖时间统计。

## 相关

- [[Fluent运行时DFT-单频与频带口径]]
- [[Fluent稳态统计采样-向量幅值的两种口径]]
- [[FluentDPM-粒子追踪统计数字含义]]
- [[Fluent残差定义与收敛判据]]
- [[Fluent瞬态计算-运行配置与CFL误差自适应时间步流程]]
- [[Fluent统计监控与求解量速查]]
- [[Fluent求解动画-存储类型与回放导出速查]]
