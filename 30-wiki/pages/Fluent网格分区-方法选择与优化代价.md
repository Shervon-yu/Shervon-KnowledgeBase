---
type: concept
title: Fluent网格分区-方法选择与优化代价
question: Fluent 网格分区有哪些方法、各自按什么几何方向切分，Smooth、Merge 与 Pre-Test 优化分别改变什么、预测试的额外时间代价是多少？
description: 依据 Fluent 2024 R2 用户指南 §43.5，列出 Cartesian/Principal/Cylindrical/Polar/Spherical/Metis 分区方法及维度限制，说明分区三目标、Smooth 交换与 Merge 消除孤立簇、Pre-Test 2D 约 3 倍/3D 约 4 倍代价，以及 Metis 跨非共形界面的虚拟多边形机制。
aliases: [Fluent分区方法, Metis分区, Cartesian分区, Principal Axes, Smooth Merge分区, Pre-Test分区]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.5.5–§43.5.9
    lines: "#L123360-#L123680"
related: ["[[Fluent网格分区-自动分区与Laplace平滑判据]]", "[[Fluent网格分区-统计口径与负载排查]]", "[[Fluent网格分区-权重与动态负载均衡条件]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格分区-方法选择与优化代价

> 覆盖：《Ansys Fluent User's Guide》§43.5（方法、优化与预测试部分，#L123360-#L123680）

## 分区三目标

分区需在以下三者之间折中（#L123360-#L123390）：

1. 各分区 cell 数相等；
2. 最小化分区界面（partition interfaces）——减小边界表面积；
3. 最小化相邻分区数——降低网络路由竞争，对消息启动成本高的网络机尤为重要。

方法用二分（bisection）或 METIS 图分区，无二进制因子限制；分区数按可用计算单元（核/机器）计（#L123390-#L123410）。

## 方法对照

| 方法 | 切分依据 | 维度/备注 |
|---|---|---|
| Cartesian Axes | 沿活动域最长 Cartesian 轴垂直二分 | 3D/2D（#L123410-#L123450） |
| Cartesian Strip | 只在父域最长 Cartesian 方向二分 | 常减少邻居分区 |
| Cartesian X/Y/Z-Coordinate | 沿指定坐标轴 | — |
| Cartesian R Axes / RX、RY、RZ-Coordinate | 按到 Cartesian 轴最短径向距离/指定轴 | 仅 3D |
| Cylindrical Axes / R / Theta / Z | 柱坐标轴、径向、周向、轴向 | 仅 3D |
| Principal Axes | 主轴坐标（inertial/moment-of-inertia）；主轴对齐 Cartesian 时等同 Cartesian | Fluent 默认二分方法 |
| Principal Strip / X / Y / Z | 只在父域最长主轴二分或按主轴坐标 | — |
| Polar Axes / R / Theta | 极坐标轴、径向、周向 | 仅 2D |
| Spherical Axes / Rho / Theta / Phi | 球坐标轴、径向、极角、方位角 | 仅 3D |
| Metis | METIS 多级图分区（粗化-分区-解粗化）；支持多约束 model weighting | 可生成跨越非共形 interface 的 virtual polygonal faces，使 METIS 可经虚拟多边形连通两侧，改善负载均衡并减少 interface cells（#L123410-#L123470） |

- `Cartesian R Axes` 在 3D 中依次按到各 Cartesian 轴的最短径向距离分区，取 interface 最小者（#L123410-#L123450）。
- 方法在 `Auto Partition Mesh` 的 Method 列表选择；`Principal`/`Cartesian Axes` 可启用 `Pre-Test`（#L123220-#L123260）。

## 优化（Optimization）

| 操作 | 机制 | 代价/用法 |
|---|---|---|
| Smooth | 沿分区边界遍历 cells，若交给邻居分区能减小界面面积就交换 | 通常不贵；填 Iterations（#L123520-#L123560） |
| Merge | 合并 orphan clusters（每个 cell 至少一面位于分区界面上的孤立 cell 组） | orphan 会降低 multigrid 性能并增加通信；填 Iterations（#L123520-#L123560） |
| Pre-Test | 对所有坐标方向试分，取最终二分 interface 最少者 | 默认关闭（关闭时直接垂直最长域方向分）；2D 约 3 倍耗时、3D 约 4 倍（相对于无预测试，原书给出倍数；#L123560-#L123600） |

- `Iterations=0` 表示无迭代上限，直到算法完成（#L123520-#L123560）。
- 仅 `Principal`、`Cartesian Axes` 支持 Pre-Test（#L123230-#L123260）。
- 分区过滤器：可对未分区网格先用 `File → Import → Partition → Metis...` 做 METIS 分区再读入；该直接导入要求 host 内存足以运行 filter，否则先在足够内存的机器跑 filter 再读结果（#L123600-#L123640）。
- 手动分区命令：`utility partition input_filename partition_count output_filename`；`File → Import → Partition → Metis Zone...` 可对每个 cell zone 分别分区，适合少 cell zones 的负载平衡（#L123600-#L123660）。

## 适用范围与边界

- 几何坐标法要求网格几何方向明确；非共形界面跨越或复杂拓扑时 Metis 更稳健。
- 预测试倍数是原书经验量级，不是保证值；实际耗时随模型规模与硬件变化。

## 相关

- [[Fluent网格分区-自动分区与Laplace平滑判据]]
- [[Fluent网格分区-统计口径与负载排查]]
- [[Fluent网格分区-权重与动态负载均衡条件]]
- [[Ansys Fluent User's Guide]]
