---
type: concept
title: Fluent并行网格生成-AutoPartition适用与线程控制
question: Auto Partition 对哪些体积填充方法可用？何时不自动分区、改用串行？启用后有何界面限制？
description: 依据 §7.8.7.1：Auto Partition 只对 Poly、Poly-Hexcore 与基于 Octree 的 Hexcore 可用，且须多于一个并行处理器启动；Tet 配 zone-based/scoped 棱柱默认先并行生棱柱再串行生四面体。
aliases: [Auto Partition适用, 并行体网格, Octree Hexcore并行, 串行四面体]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8.7.1
    lines: "#L25742-#L25770"
related: ["[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]", "[[FluentAutoMesh-体积填充与棱柱选项限制]]", "[[Fluent并行网格生成-ThreadControl三选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent并行网格生成-AutoPartition适用与线程控制

> 覆盖：《Ansys Fluent User's Guide》§7.8.7.1（`#L25742-#L25770`）

## 单点断言

Auto Partition 仅对 **Poly、Poly-Hexcore、基于 Octree 的 Hexcore** 三种体积填充可用，且仅在以多于一个并行处理器启动 Fluent 时可用（`#L25742-#L25746`）。

## 依据

- **Tet 例外**：Tet 体填充配 zone-based 或 scoped 棱柱时不走自动分区；默认先并行生成棱柱，再串行生成四面体（`#L25744-#L25746`）。
- **流程**：Auto Mesh 勾 Auto Partition → 备好质量与连通性合格的表面网格 → 生成体网格 → 必要时改进 → 保存 mesh/case（`#L25748-#L25766`）。
- 可用组合包括 zone-specific/scoped 棱柱、金字塔与非一致 quad-tet 过渡、四面体填充（`#L25762`）。
- 启用并完成体网格后部分 GUI 选项不再可用，部分 TUI 选项不可用或仅关闭 Auto Partition 时可用（如 `non-conformals/`）（`#L25756-#L25768`、`#L25857`）。
- 仅要串行生成体网格时取消勾选 Auto Partition（`#L25492`）；对象体网格并行分布后 Merge Cell Zones within Regions 自动生效（`#L25490`）。

## 边界

- Auto Partition 是“是否自动分解并行生成”，Thread Control 是“每机线程上限”，二者独立；后者见互链页。
- [[Fluent并行网格生成-ThreadControl三选项速查]]
