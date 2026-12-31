---
type: concept
title: FluentDPM-采样面等值线-网格间隔选择与命名表达式
question: 如何用 Fluent DPM 采样数据在切平面或边界面上绘制颗粒相性质等值线，Plotting Grid Interval Size 如何影响精度与零值风险，Prepare the Expressions 会生成哪些命名表达式，各表达式的含义与单位是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.9.13（P-02 操作流程页）：先建切平面或选平面边界并在其上采样，再在 Histogram 对话框读样本并启用 Contour Plots from DPM Sample Data，设 Plotting Grid Interval Size（应大于局部网格尺寸，过大影响质量通量或单位面积质量精度，过小易漏采样致零值） 等。
aliases: [Contour Plots from DPM Sample Data, Plotting Grid Interval Size, Prepare the Expressions, patt_significance_threshold, Sauter mean diameter contour]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83944-#L84008"
related: ["[[FluentDPM-轨迹采样操作与样本文件用途]]", "[[FluentDPM-样本直方图-加权变量与显示选项]]", "[[FluentDPM-颗粒平均直径定义与常用Djk查表]]", "[[FluentDPM-SCR尿素沉积风险-后处理变量与类别清单]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-采样面等值线-网格间隔选择与命名表达式

> 覆盖：《Ansys Fluent User's Guide》§24.9.13（#L83944-#L84008）。页型：P-02 操作流程页。

## 目标与原理

对特定平面上由 DPM 采样得到的颗粒相性质作空间分布等值线（例：垂直喷雾方向的平面上液滴的 Sauter 平均直径）。平面按用户给定边长的网格分成方块；颗粒穿越平面的采样事件计入其所在方块，计算方块内采样的颗粒加权平均，结果自动插值到 CFD 网格并生成命名表达式供图形后处理使用（`#L83944`）。

## 操作步骤

1. 建立切过几何的**切平面**，或选择平面域的**边界面**（`#L83946`）。
2. 按 §24.9.10 在该面上采样，自动生成同名 `.dpm` 采样文件（`#L83948`）。
3. 在 Histogram 对话框 **Read...** 读入该样本文件（`#L83950`）。
4. 启用 **Contour Plots from DPM Sample Data**，求解器自动给出 **Plotting Grid Interval Size** 默认值（决定方块尺寸）（`#L83952`）。
5. 必要时调整间隔（判据见下）（`#L83954-#L83958`）。
6. 点 **Prepare the Expressions** 生成命名表达式（`#L83960`）。
7. 用这些命名表达式作图；作图时必须选**该平面对应的命名区域**（`#L83964` 附近）。

## Grid Interval Size 选择判据

| 选取 | 后果 | 锚点 |
|:--|:--|:--|
| 小于局部网格单元尺寸 | 可能漏掉数据点、失真 | `#L83954` |
| 较小 | 某方块内 DPM 采样事件过少，局部值可能为 0 | `#L83954` |
| 过大 | 影响质量通量（稳态）或单位面积质量（非稳态）的精度（用整个方块面积积分，而边界外无事件） | `#L83956` |

## 生成的命名表达式（`#L83962` 附近）

| 表达式名 | 含义 | 单位 |
|:--|:--|:--|
| `patt_significance_threshold` | 局部统计评估所需最少 DPM 采样事件数；低于阈值该局部值被抑制；可调单值常量 | - |
| `<surfname>_number_of_events` | 每方块合并的采样事件数，受 Plotting Grid Interval Size 影响；过小则其余量不确定，不能与实验对比或评估预测 | - |
| `<surfname>_sufficient_data_flag` | 事件数超过阈值为 1，否则 0 | - |
| `<surfname>_signif_sauter_mean_diameter` | 局部 Sauter 平均直径 | m |
| `<surfname>_signif_mass_weighted_mean_temp.` | 质量加权平均温度 | K |
| `<surfname>_signif_mass_weighted_mean_vel._m` | 质量加权平均速度大小 | m/s |
| `<surfname>_signif_mass_per_unit_area` | 非稳态：单位面积 DPM 质量 | kg/m² |
| `<surfname>_signif_mass_flux` | 稳态：质量通量 | kg/(m·s) |

（表达式名中的标点按原文照录：`_temp.`、`_vel._m`。）

## 边界

- 只能在与采样平面对应的命名区域上绘制这些表达式，否则显示错误数据（`#L83964`）。
- 质量通量/单位面积质量在该面上积分得到物料流率/总质量，间隔过大会引入精度误差（`#L83956`）。
- Sauter 平均直径定义见 [[FluentDPM-颗粒平均直径定义与常用Djk查表]]。

## 相关

- [[FluentDPM-轨迹采样操作与样本文件用途]]：采样步骤与样本文件。
- [[FluentDPM-样本直方图-加权变量与显示选项]]：Histogram 对话框与 Contour Plots 开关。
- [[FluentDPM-颗粒平均直径定义与常用Djk查表]]：D32 定义。
- [[FluentDPM-SCR尿素沉积风险-后处理变量与类别清单]]：同类自定义命名表达式后处理。
