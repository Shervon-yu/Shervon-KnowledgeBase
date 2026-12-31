---
type: concept
title: Fluent网格分区-权重与动态负载均衡条件
question: Fluent 分区时 Solid Zones、VOF、DPM、ISAT 权重各自何时可用，model-weighted partitioning 对 solid 占比有什么硬门槛，动态负载均衡与架构重排序怎样配置？
description: 依据 Fluent 2024 R2 §43.5，说明 Faces per Cell 默认附加权重 2、Solid Zones 在 solid cell 占 30%–70% 时才纳入 model-weighted、VOF 仅限 geometric reconstruction、DPM 需定义 injection 且历粒子跟踪、ISAT 查表负载与动态网格重分。
aliases: [Fluent分区权重, model-weighted partitioning, Solid Zones weighting, DPM权重, ISAT权重, Dynamic Load Balancing, Architecture Aware Reordering]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.5.10–§43.5.12
    lines: "#L123620-#L123783"
related: ["[[Fluent网格分区-自动分区与Laplace平滑判据]]", "[[Fluent网格分区-统计口径与负载排查]]", "[[Fluent网格分区-方法选择与优化代价]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格分区-权重与动态负载均衡条件

> 覆盖：《Ansys Fluent User's Guide》§43.5（Weighting、Dynamic Mesh 与 Reordering 部分，#L123620-#L123783）

## 一、权重类型与启用条件

| 权重 | 何时可用/生效 | 默认与说明 |
|---|---|---|
| Faces per Cell | 按 cell 面数加权，利 mixed/polyhedral 网格 | 默认启用；User Specified 权重=面数+Additional Cell Weight；Additional Cell Weight 默认 2（#L123630-#L123660） |
| Solid Zones | 模型含 solid zones；User Specified 可填 Solid Cell Weight Ratio | **默认启用**（有 solid zones 时）；ratio 通常 <1，因 solid 计算更便宜；model-weighted 默认 0.1（#L123660-#L123720） |
| VOF | 仅使用 VOF + geometric reconstruction 时可用 | User Specified 值=VOF 占总工作量比例（#L123700-#L123740） |
| DPM | 已定义 injections，且至少完成一个含 particle tracking 的计算步后可用；显示 Particle Tracks 不改变权重 | 相对连续相权重；每 cell DPM steps 计工作量；开启后可用 `DPM Steps per Cell` 变量；repartition 后权重重置（#L123720-#L123750） |
| ISAT | 平衡 stiff-chemistry（Laminar/EDC/PDF Transport）的 ISAT 查表负载 | 每节点各自建表、无跨节点表消息；节点反应数不同会失衡；动态负载均衡迁 cells 到低负载节点；User Specified 值=ISAT 占总工作量比例（#L123750-#L123783） |

### 关键硬门槛

- **Solid cell 占比必须位于总 cell count 的 30%–70% 区间**，否则 **model-weighted partitioning 不考虑 solid cells**（#L123680-#L123710）。
- 启用 **Metis model-weighted partitioning**：同时平衡总 cell 数及已启用 Weight Types 的模型时间；每个模型是一条 constraint，另自动加总 cell 数基础 constraint；Fluent 自动算权重并平衡各约束（#L123710-#L123740）。
- 前提：`Method=Metis` 且 Weighting 标签页已启用对应 Weight Types；VOF/DPM/ISAT 的 User Specified 值与 model-weighted 无关；文本命令 `parallel → partition → set → model-weighted-partition` 默认启用；`Reporting Verbosity=2` 可看约束信息（#L123710-#L123750）。

### DPM Hybrid Optimization

- 为 DPM 启用混合优化权重：先按 cell 模型权重分到各机器，再在机器内按核数分，使每 partition cell 平衡且每 machine 粒子平衡，再由 hybrid DPM 多线程平衡；同样适用于 DEM collision model（#L123730-#L123750）。

## 二、动态网格与动态负载均衡

- 动态网格对话框有 `Auto Repartition`（默认选中，按 interface faces/负载比例自动选间隔）与 `Repartition Interval`（按时间步/迭代强制重分；**不需重分设 0**）（#L123750-#L123783）。
- 网格自适应保持各节点相对 cell 分布，无需之后手动重分；动态网格/remeshing 的并行网格可能与串行或不同节点数并行有微小差异，导致解的微小差异（#L123090-#L123110、#L123750-#L123783）。
- 并行网格生成器→求解器：若装网格与解网格节点数相同则保留分区；但不平衡的 Fluent tet/prism 网格读入求解器会自动重分（#L123090-#L123110）。

## 三、分区重排序（Reordering）

- `Reordering Method`：**Architecture Aware**（默认；按系统架构/网络拓扑重映射；单机不适用）与 **Reverse Cuthill-McKee**（最小化计算节点连通矩阵带宽，不考虑架构）（#L123300-#L123360）。
- 读 case 后可点 `Reorder`，报告是否找到更优映射及潜在机间通信改善；若显著（如 >5%）可 `Use Stored Partitions` 让新分区生效；大迁移也可写 case 再读新 session（#L123300-#L123360）。
- 重排序针对当前并行配置；机器数改变需重做（#L123300-#L123360）。

## 适用范围与边界

- 权重只在对应模型/数据已存在时出现；未定义 injections 或未历粒子跟踪步时 DPM 权重不显示。
- model-weighted 是 Metis 专属；几何坐标法不提供该多约束平衡。
- 动态重分间隔与 Auto Repartition 是动态网格专用；静态稳态算例不靠它维持负载。

## 相关

- [[Fluent网格分区-自动分区与Laplace平滑判据]]
- [[Fluent网格分区-统计口径与负载排查]]
- [[Fluent网格分区-方法选择与优化代价]]
- [[Ansys Fluent User's Guide]]
