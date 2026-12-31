---
type: concept
title: FluentAutoNodeMove-两种模式默认重复次数
question: Fluent Auto Node Move 的 Quality-Based 与 Warp-Based 两种自动校正，默认各重复多少次，各自按什么对象/条件移动节点？
description: 依据 §6.1.6.1：Quality-Based 默认 1 次，按单元及邻居质量均改善移动节点、边界节点限于共享边界面平面、尖特征与自由边不动；Warp-Based 默认 4 次，面 warp 减小且单元质量不恶化才移动。
aliases: [Auto Node Move, Quality-Based Improvement, Warp-Based Improvement, automatic correction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.1.6.1
    lines: "#L18445-#L18461"
related: ["[[FluentLaplace节点平滑-松弛因子与缠线风险]]", "[[FluentSquish-面与单元定义公式]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentAutoNodeMove-两种模式默认重复次数

> 覆盖：《Ansys Fluent User's Guide》§6.1.6.1（#L18445-#L18461）

## 查询对象与口径

查询 `Auto Node Move`（`Mesh → Tools` 或右键 Cell Zones/Cell Zone）的两种自动校正模式。它按给定判据改进所选 cell zone 中满足条件的单元（#L18447-#L18449）；“自动校正重复次数”可另设，下表为默认值，不是迭代上限（#L18457、#L18461）。

## 键值表

| 键：模式 | 处理对象 / 迭代单位 | 节点移动接受条件 | 节点约束 | 自动校正默认重复次数 | 出处 |
|---|---|---|---|---|---|
| Quality-Based Improvement | 质量高于指定阈值（所选度量/dihedral angle）的单元；按 **iterations per node** 迭代 | 仅当位置变化使该单元**及其邻居单元**质量都改善才移动 | 边界节点可限制在包含共享该节点的每个边界面的平面内移动；尖锐特征（sharp features）与自由边（free edges）节点不移动 | **1 次** | #L18451-#L18457 |
| Warp-Based Improvement | warp 值高于指定最大 warp 的四边形面；按 **iterations per face** 迭代 | 仅当面 warp 减小**且**单元质量不因该移动而恶化才移动 | 理想新位置由该节点之外剩余三个节点确定 | **4 次** | #L18459-#L18461 |

## 未定项

- 表中 1 次/4 次为 automatic correction 的默认重复次数；原文未给可设上限（#L18457、#L18461）。
- 两种模式接受条件不可互换：Quality-Based 要求单元与邻居均改善；Warp-Based 要求 warp 降低且单元质量不恶化（#L18457、#L18461）。

## 相关

- [[FluentLaplace节点平滑-松弛因子与缠线风险]]：Laplace 平滑与参数风险。
- [[FluentSquish-面与单元定义公式]]：同类非正交性度量定义。
- [[Fluent网格质量评价指标]]：求解器侧质量指标与阈值。
- [[Ansys Fluent User's Guide]]：§6.1.6.1 原文。
