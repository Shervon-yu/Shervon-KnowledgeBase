---
type: concept
title: FluentDPM-样本直方图-加权变量与显示选项
question: Fluent 的 Trajectory Sample Histograms 对话框如何读入样本、选变量与权重、设箱数与范围，Percent、Logarithmic、Histogram Mode、Diameter Statistics、Write、Correlation 与 Cumulative Curve 各选项是什么含义，密度未知时如何用直径三次方得到质量相关曲线？
description: 依据 Fluent 2024 R2 用户指南 §24.9.11（P-04 查表页）：读 .dpm 样本后选 Variable 与 Weight（稳态 mass-flow、非稳态 parcel-mass），设 Divisions 与 Auto Range 或 Min/Max，可 Logarithmic；Percent 默认画占总加权量百分比；Histogram Mode 画概率密度曲线；
aliases: [Trajectory Sample Histograms, Histogram Edit, Percent, Histogram Mode, Correlation, Cumulative Curve, .his]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83814-#L83892"
related: ["[[FluentDPM-轨迹采样操作与样本文件用途]]", "[[FluentDPM-样本数据归并-多变量分箱与质量守恒规则]]", "[[FluentDPM-采样面等值线-网格间隔选择与命名表达式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-样本直方图-加权变量与显示选项

> 覆盖：《Ansys Fluent User's Guide》§24.9.11（#L83814-#L83892）。页型：P-04 查表页。

## 入口与数据来源

**Results → Reports → Discrete Phase → Histogram Edit...**（Trajectory Sample Histograms 对话框，图 24.70、相关图 24.71 在 md 中有文件名）（`#L83816`）。样本文件由 §24.9.10 采样或由 VOF-to-DPM 模型转换生成；文件含多条记录（样本）（`#L83818-#L83820`）。

## 操作步骤

1. **Read...** 读入样本文件（`#L83822`）。
2. **Sample** 下拉选样本（`#L83824`）。
3. **Variable** 选要画分布的变量（`#L83824`）。
4. **Weight** 选权重：稳态采样选 **mass-flow**，非稳态选 **parcel-mass**；若全部样本流率（稳态）或包裹质量（非稳态）相同可清除 Weighting（`#L83826`）。
5. **Divisions** 设箱数（`#L83828`）。
6. 范围：**Auto Range** 自动，或清之并设 **Min/Max**；**Compute** 重置为全程范围（`#L83830`）。
7. 变量跨多个数量级时可勾 **Logarithmic**（仅全为正时可用），并用 Axes 轴设置选对数（`#L83832-#L83834`）。
8. **Plot** 绘图（`#L83836`）。

## 显示选项（`#L83838-#L83882`）

| 控件/选项 | 含义 | 锚点 |
|:--|:--|:--|
| Percent | 默认勾选：纵轴画占总加权量的百分比；清除则画样本流率/包裹数；若 Weighting 选中则画各箱权重之和 | `#L83838-#L83842` |
| Histogram Mode | 清除后显示概率密度曲线而非直方图 | `#L83844` |
| Diameter Statistics | 打印直径统计摘要（仅对直径变量有意义） | `#L83846` |
| Write... | 存为 XY 格式；默认扩展名 `.his`，带表头，`;` 开头为注释行（格式同控制台统计） | `#L83848` |
| Delete | 仅从会话内存删除样本，不删文件 | `#L83850` |
| Correlation | 启用后多选一个相关变量：每个箱纵坐标 = 落入该箱所有条目的相关变量**加权平均** | `#L83852-#L83854` |
| Cumulative Curve | 累积分布/累积曲线；与 Correlation 同开时画 Correlation 变量的累积曲线；颗粒密度恒定时可用直径作 Correlation 并勾 **(Variable)^3** 得与颗粒质量相关的曲线 | `#L83856-#L83860` |
| Contour Plots from DPM Sample Data | 本对话框中的开关：启用后将样本数据用于采样面等值线（细节见 [[FluentDPM-采样面等值线-网格间隔选择与命名表达式]]） | 本节末段（`#L83814-#L83892` 范围内） |

## 边界

- Logarithmic 只适用于全为正的变量（`#L83832`）。
- Diameter Statistics 只对直径变量有意义（`#L83846`）。
- Delete 不会删除磁盘上的样本文件（`#L83850`）。
- 直方图只对单个变量分箱；多变量同时分箱归约见 [[FluentDPM-样本数据归并-多变量分箱与质量守恒规则]]。

## 相关

- [[FluentDPM-轨迹采样操作与样本文件用途]]：样本如何产生与排序。
- [[FluentDPM-样本数据归并-多变量分箱与质量守恒规则]]：多样本归约。
- [[FluentDPM-采样面等值线-网格间隔选择与命名表达式]]：样本面等值线。
