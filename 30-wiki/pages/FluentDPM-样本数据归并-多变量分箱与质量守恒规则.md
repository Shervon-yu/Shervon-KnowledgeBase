---
type: concept
title: FluentDPM-样本数据归并-多变量分箱与质量守恒规则
question: Fluent 的样本数据归并（Data File Reduction）如何把多样本归约为少量条目，为什么能守恒质量、体积与颗粒数，变量分箱上下限、对数刻度、箱数、权重与 Create Steady from Unsteady 各怎样设置？
description: 依据 Fluent 2024 R2 用户指南 §24.9.12（P-02 操作流程页）：样本文件用作注射输入时可降条目省算力；所有变量同时分箱，先按属性足够相似分组，再以适当加权平均成单条目，从而守恒质量、体积与颗粒数；
aliases: [Data File Reduction, Reduce sample, No. of Bins, Create Steady from Unsteady, LOG Scale]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83894-#L83942"
related: ["[[FluentDPM-样本直方图-加权变量与显示选项]]", "[[FluentDPM-轨迹采样操作与样本文件用途]]", "[[FluentDPM-File注射的稳态与非稳态格式规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-样本数据归并-多变量分箱与质量守恒规则

> 覆盖：《Ansys Fluent User's Guide》§24.9.12（#L83894-#L83942）。页型：P-02 操作流程页。

## 目标与原理

样本文件用作**注射文件**时，降低条目数可节省计算量。归并（Data File Reduction）与直方图类似，但**所有变量同时分箱**：先按全部属性足够相似分组，组内条目以适当加权平均替换为**单一条目**，从而守恒质量、体积与颗粒数（`#L83894`）。

## 操作步骤

1. 读入样本文件，**Sample** 列表选样本（`#L83896`）。
2. 选 **Data File Reduction**：对话框扩展出 **Scale, No. of Bins** 列表与归并输入（`#L83898`）。
3. 在 **Variable** 列表对每个变量设置分箱参数（`#L83900-#L83910`）：
   - **1st Bin Min**、**Last Bin Max**：限制参与归并的变量范围（范围外样本被排除）；**Reset** 复原默认。
   - **LOG Scale**：对数分箱，仅当该变量全为正时可用；默认线性。
   - **No. of Bins**：箱数；忽略某变量时设为 1。
   - **Set No. of Bins for All Variable**：统一设置所有变量的箱数。
   - **Update**：更新并显示 **Resulting Bin Size**（LOG 时为比值）。
4. 在 **Scale, No. of Bins** 列表复核各变量的尺度与箱数（`#L83912`）。
5. **Weight（权重）**（`#L83914`）：标准 DPM 样本用默认权重；无默认表头/无变量列的非标文件可手选 Weight 变量；不想要权重可清 Weighting。注意两种做法都可能使归约文件**不保持离散相质量、体积或流率**（守恒性丢失）。
6. 可选 **Create Steady from Unsteady**：仅对非稳态样本，勾选后生成规则化的稳态注射文件（`#L83916`）。
7. 点 **Reduce...**，在 Select File 对话框命名归约后的注射样本文件（`#L83918`）。
8. 完成后控制台报告聚合后的记录数（`#L83920`）。

## 与直方图的区别

- 直方图只对单一 Variable 分箱用于显示/统计；归并对**所有变量同时分箱**，把相似条目合并为单一条目（`#L83894`）。
- 归并的输出是可直接作注射输入的样本文件（`#L83894`、`#L83918`）。

## 边界

- LOG Scale 仅在该变量全为正时可用（`#L83902`）。
- 关闭权重或手选错误权重变量会破坏质量/体积/流率守恒（`#L83914`）。
- 归约后的样本条目值是该箱的加权平均，非原始单个颗粒的精确值（`#L83894`）。

## 相关

- [[FluentDPM-样本直方图-加权变量与显示选项]]：单变量直方图与显示。
- [[FluentDPM-轨迹采样操作与样本文件用途]]：样本的采集与排序。
- [[FluentDPM-File注射的稳态与非稳态格式规则]]：归约文件作为 file 注射输入。
