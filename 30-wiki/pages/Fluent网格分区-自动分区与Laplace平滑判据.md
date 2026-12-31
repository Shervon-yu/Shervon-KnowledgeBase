---
type: concept
title: Fluent网格分区-自动分区与Laplace平滑判据
question: Fluent 读入未分区网格时何时自动分区、何时采用 architecture-aware 重映射，Laplace 平滑与自动重分区各在什么条件下启用？
description: 依据 Fluent 2024 R2 用户指南 §43.5.1–§43.5.4，说明自动分区默认 Metis+Laplace smoothing、architecture-aware 重映射在机间通信预计降低超过 5% 时采用、Laplace Auto-Partition/Auto-Repartition 的 case 版本条件，以及分区报告与手动分区设置。
aliases: [Auto Partition Mesh, Laplace smoothing, architecture-aware remapping, 自动重分区, Across Zones]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.5
    lines: "#L123074-#L123783"
related: ["[[Fluent网格分区-方法选择与优化代价]]", "[[Fluent网格分区-权重与动态负载均衡条件]]", "[[Fluent网格分区-统计口径与负载排查]]", "[[Fluent并行网格生成-AutoPartition适用与线程控制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格分区-自动分区与Laplace平滑判据

> 覆盖：《Ansys Fluent User's Guide》§43.5（#L123074-#L123783；本页展开 §43.5 的自动分区与 Laplace 部分）

## 自动分区与重映射

- 并行求解前网格被分成 cell 组交给不同处理器。可自动分（未分区网格读入并行求解器时执行，推荐）或手分；可在设问题前后进行（#L123074-#L123110）。
- **并行网格生成器→求解器**：若两边所用节点数相同则保留分区；但**不平衡的四面体/棱柱网格**读入 Fluent 求解器时会自动重分，与之前节点分布无关（#L123090-#L123110）。
- 自动分区在**读 case 文件时**执行 **architecture-aware partitioning**；若架构感知重映射使**最大机器间通信减少超过 5%**，则应用新映射，并在控制台报类似 `inter-node communication reduction by architecture-aware remapping: 47%`（#L123110-#L123140）。该百分比衡量点对点网络流量下降，实际求解提速可能更小，取决于算例与网络。
- 读入的网格/case **未分区**且 `Auto Partition Mesh` 对话框的 `Case File` 选项开启时执行自动分区；默认 Method 为 **Metis**，默认同时启用 **Laplace smoothing**（把相邻高拉伸 cells 聚到同一分区，可显著改善收敛与可扩展性）（#L123140-#L123220）。
- 自定义方法时关掉 `Case File`，选 Method；`Across Zones` 默认开启（关闭会分区过细影响性能；Metis 下无效）；Principal/Cartesian Axes 可开 `Pre-Test`；已分区 case 若 partition 数可被计算节点数整除，可保持 `Case File` 使用原分区（#L123200-#L123260）。

## Preferences 中的 Laplace 自动分区开关

| 选项 | 适用来源 | 条件与作用 |
|---|---|---|
| Laplace Auto-Partition | case 由 2023 R2 及以后写出，配 Metis | 基于 case 文件内 cell group 信息；Metis 默认（#L123260-#L123320） |
| Laplace Auto-Repartition | 2023 R2 之前写出的 case | 读时在自动分区后 repartition/migrate 建 group；可配任意 auto-partition 方法（#L123260-#L123320） |

## 报告与手动分区要点

- 控制台默认显示分区数、耗时、min/max cell face interface face-ratio variations；`Reporting Verbosity` 默认 1，=2 还显示 method、partition ID、cells/faces/interfaces 数、interfaces/faces 比，=0 只显示分区数与时间（#L123200-#L123240）。
- `Print Active/Stored Partitions` 显示各分区 ID、cells/faces/interfaces 数、interfaces/faces 比及 min/max variations（#L123220-#L123240）。
- 手动分区推荐**先试 Metis**（多数情形最佳、无需干预）；Cartesian Axes 内存开销更小可作替代；目标是在保持负载均衡下最小化 `Partition boundary face count ratio` 最大值（#L123220-#L123260）。
- `Number of Partitions` 必须是能被可用处理器数整除的整数（#L123240-#L123260）。
- `Metis` 的 `Laplace Smoothing` 可填 Cutoff Aspect Ratio：约分区边界允许的最大长宽比，防边界穿过高拉伸 cell 区，可影响 flow/CHT 收敛与扩展（#L123240-#L123260）。

## 适用范围与边界

- “自动重分不均衡四面体/棱柱网格”仅适用于 Fluent 生成的 tet/prism 网格读入求解器；不表示任意网格类型都会被重分。
- Laplace 平滑改善的是收敛与可扩展性，不改变分区数必须≤处理器数的硬约束。

## 相关

- [[Fluent网格分区-方法选择与优化代价]]
- [[Fluent网格分区-权重与动态负载均衡条件]]
- [[Fluent网格分区-统计口径与负载排查]]
- [[Ansys Fluent User's Guide]]
