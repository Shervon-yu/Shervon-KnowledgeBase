---
type: concept
title: FluentHexcore-两种Type与BufferPeel层默认值
question: Hexcore 的 Cartesian 与 Octree 两种 Type 各自用什么尺寸参数和控制逻辑，Buffer Layers 与 Peel Layers 默认值是多少，取 0 会怎样？
description: 依据 §7.11（P-04 参数速查）：Cartesian 用 Max Cell Length，Octree 用 Min Cell Length 且联动 scoped sizing 全局最小；Buffer Layers 默认 1、取 0 可能质量差；Peel Layers 默认 1、取 0 时间隙更小且笛卡尔单元最多。
aliases: [Hexcore Buffer Layers, Peel Layers默认1, Max Cell Length, Min Cell Length]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.11
    lines: "#L27385-#L27670"
related: ["[[FluentHexcore-Cartesian与Octree选型对照]]", "[[FluentHexcore-四边形边界与前界面延伸规则]]", "[[FluentHexcore-DefineExtents扩展到域边界流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentHexcore-两种Type与BufferPeel层默认值

> 覆盖：《Ansys Fluent User's Guide》§7.11（`#L27385-#L27670`）

## 查询对象与口径

下表是 Hexcore 生成对话框的关键参数速查（§7.11.1–§7.11.3，`#L27403-#L27557`）。两 Type 的适用选择见 [[FluentHexcore-Cartesian与Octree选型对照]]。

## 两种 Type 与尺寸参数

| Type | 尺寸控制 | 生成逻辑 | 出处 |
|:--|:--|:--|:--|
| **Cartesian** | **Max Cell Length**（可 Compute 自动求最优） | 在包围待划体的包围盒（或指定区域）内生成初始笛卡尔单元，按边界网格局部面尺寸标记并细分 | `#L27403-#L27407`、`#L27517-#L27527` |
| **Octree** | **Min Cell Length**（取 scoped sizing 的全局最小；若已算 size field 则取其全局最小） | 支持已定义的尺寸控制或计算出的尺寸场；生成更快；不支持把 hexcore 网格一直划到边界 | `#L27489-#L27491`、`#L27529-#L27533` |

## Buffer Layers 与 Peel Layers 默认值

| 参数 | 默认值 | 作用 | 取 0 或特例 |
|:--|:--:|:--|:--|
| **Buffer Layers** | **1** | 为缓解边界网格与初始笛卡尔单元尺寸悬殊造成的由细到粗突变，在尺寸要求标记的单元旁额外标记若干层并细分 | 设为 **0 可能得到质量差的网格**（`#L27535-#L27537`） |
| **Buffer Layers（Octree + size field）** | — | 已算 size field 且用 Octree 时，网格尺寸由 size field 驱动 | **不需要 Buffer Layers**（`#L27547-#L27549`） |
| **Peel Layers** | **1** | 控制六面体核心与几何之间的间隙：与边界网格相交或距最近面一定距离内的单元被删除 | 默认 1 时距离取边界面上的理想四面体高度；设为 **0** 时间隙可小于理想高度，所得 hexcore 在给定参数下含**尽可能多的笛卡尔单元**（`#L27553-#L27557`） |

## 未定项与边界

- 修改 Min Cell Length 会同步改变 scoped sizing 的全局最小尺寸（`#L27529-#L27531`）。
- 对象体网格不支持“仅 Hexcore”等分步操作（`#L27499`）。
- **默认 Type 文本冲突**：§7.11.2（`#L27491`）与 §7.5.3.1（`#L22742`）写默认 Cartesian，而 §7.8.2（`#L25462`）写默认 Octree；本页不裁定实际默认值，集成台账应待复核。

## 相关
- [[FluentAutoMesh-体积填充与棱柱选项限制]]
