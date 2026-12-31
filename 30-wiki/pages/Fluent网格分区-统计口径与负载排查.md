---
type: concept
title: Fluent网格分区-统计口径与负载排查
question: 分区统计表中 Active 与 Stored 分区有何区别，如何按 cell count deviation 与 boundary face count ratio 判读负载均衡，出现空分区或负载倾斜时怎样排查？
description: 依据 Fluent 2024 R2 用户指南 §43.5，说明 active/stored 分区及 Use Stored Partitions 生效方式、各统计列与 min/max 表含义、目标指标、load-distribution 权重向量 (2 1 1) 与快机设为 node0 的规则、空 solid 分区、shell conduction 粗化与增强封装调试项。
aliases: [Print Partition Statistics, Active Stored Partition, Use Stored Partitions, load-distribution, shell conduction分区]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.5.9–§43.5.12
    lines: "#L123540-#L123783"
related: ["[[Fluent网格分区-权重与动态负载均衡条件]]", "[[Fluent网格分区-方法选择与优化代价]]", "[[Fluent网格分区-自动分区与Laplace平滑判据]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格分区-统计口径与负载排查

> 覆盖：《Ansys Fluent User's Guide》§43.5（Checking partitions、Load Distribution、Troubleshooting 部分，#L123540-#L123783）

## Active 与 Stored 分区

| 概念 | 定义 | 生效方式 |
|---|---|---|
| Active partition | 当前求解实际使用的分区 | 重分后不会自动替换，需点 `Use Stored Partitions`（#L123560-#L123650） |
| Stored partition | 保存到 case 的分区（上一次/新分区结果） | 可在另一组机器上重新分区，拿到另一组机器求解（#L123560-#L123650） |

- 初始读 case 时两者相同；重分后新分区先为 stored；`Parallel → Use Stored Partitions` 才变 active（#L123560-#L123650）。
- `Print Active Partitions` / `Print Stored Partitions` 查看对应统计（#L123560-#L123650）。
- 示例：把某 cell register 区域指派 Partition ID 0/1，再用 `Use Stored Partitions` 迁移（#L123680-#L123700）。

## 统计表列与判读

单分区表：`P(ID)`、Cells、I-Cells（interface cells）、Cell Ratio=I-Cells/Cells、Faces、I-Faces、Face Ratio、Neighbors、Load（相对期望负载）；partition ID 对应 compute node ID；分区数多于节点数且可整除时按比例映射（如 IDs 组映射 node0…）（#L123540-#L123650）。

汇总表 min/max（total）：Cell Count；**Mean cell count deviation**（相对均值偏差，最大负载失衡指标）；Partition boundary cell count/ratio；Face Count；Mean face count deviation；Partition boundary face count/ratio；Partition neighbor count；末尾显示 Partition Method 与 Stored Partition Count（#L123540-#L123650）。

- **优化目标**：在保持负载均衡下，**最小化 Partition boundary face count ratio 的最大值**；对结果不满意可换方法（#L123540-#L123650）。
- `Reporting Verbosity=2` 额外输出 method、partition ID、cells/faces/interfaces 数与比值；=0 仅分区数与耗时（#L123200-#L123240）。
- Overset 已初始化时多一表含 solve/dead cells（Total Overset Partition Statistics）（#L123620-#L123650）。
- 图形核验：contours 选 `Cell Info...` 类别 `Active Cell Partition` 或 `Stored Cell Partition`，关闭 Node Values；须先初始化（#L123620-#L123650）。

## 负载分布与故障排查

1. **机器速度不同**：用 `load-distribution` 文本命令。3 节点中一机速度 2 倍则 load vector `(2 1 1)`，partition 0 分到 2 倍 cells；**必须把快机设为 compute node0**（partition 0 映射 node0）；或开启自动负载均衡（自动感知）（#L123650-#L123680）。
2. **solid zones 导致某分区 fluid cells 少或为 0**：推荐 `Metis + auto/manual + Solid Zones weighting + model-weighted partitioning`，solid/fluid 权重如 0.1；solid cell 占比需在 30%–70%（#L123680-#L123720）。
3. **误设 load distribution**：某 partition cells 偏少时，用 `load-distribution` 把各旧分区权重设为 1 即禁用（#L123650-#L123680）。
4. **shell conduction 封装 cells 使粗化困难**：换分区方法，或设 `(rpsetvar 'amg/parallel/global-check-coarsening? #t)`（#L123720-#L123750）。
5. **coupled walls 被 shell conduction/S2S 封装**：分区异常时可 `define → models → shell-conduction → enhanced-encapsulation?` 关闭增强封装，退回 v16.0 前的封装例程（#L123720-#L123750）。

## 适用范围与边界

- `load-distribution` 向量是相对权重，不是绝对核数；改权重前须确认 compute-node0 对应关系。
- shell conduction 相关 rpvar/开关属于高级调试项，仅在前述常规分区方法无法解决时使用。

## 相关

- [[Fluent网格分区-权重与动态负载均衡条件]]
- [[Fluent网格分区-方法选择与优化代价]]
- [[Fluent网格分区-自动分区与Laplace平滑判据]]
- [[Ansys Fluent User's Guide]]
