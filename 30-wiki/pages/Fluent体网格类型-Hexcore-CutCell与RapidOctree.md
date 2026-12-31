---
type: concept
title: Fluent体网格类型-Hexcore-CutCell与RapidOctree
question: Hexcore、CutCell、Rapid Octree 各是什么构成与适用场景？Rapid Octree 的 WFLES 分辨率与质量口径是什么？
description: 依据 §7.8.1.3–7.8.1.5：Hexcore 核心为笛卡尔网格外围四面体/混合；CutCell 为六面体占优直接方法；Rapid Octree 为可伸缩六面体网格，WFLES 每边界层体积至少 5×5×5 单元且默认质量改为 ortho skew。
aliases: [Hexcore, CutCell, Rapid Octree, WFLES分辨率]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8.1.3–§7.8.1.5
    lines: "#L25250-#L25292"
related: ["[[FluentAutoMesh-体积填充与棱柱选项限制]]", "[[Fluent并行网格生成-AutoPartition适用与线程控制]]", "[[Fluent网格策略-黏性混合与区带混合网格]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent体网格类型-Hexcore-CutCell与RapidOctree

> 覆盖：《Ansys Fluent User's Guide》§7.8.1.3–§7.8.1.5（`#L25250-#L25292`）

## 选择任务与约束

Auto Mesh 的体积填充方法各有几何与算力适用面（`#L25250-#L25292`）。

## 候选 × 准则

| 类型 | 构成 | 适用场景 | 关键限制/口径 |
|:--|:--|:--|:--|
| **Hexcore** | 近壁四面体/混合，核心规则笛卡尔；外层四面体包内层六面体；楔形只在预划三角面附边界层时生成 | 大开阔空间的汽车、航空、HVAC；自动化+几何灵活又大幅减单元 | 纯四边形区域不生楔形（`#L25262`）；Auto Partition 仅限基于 Octree 的 Hexcore |
| **CutCell** | 通用六面体占优（hex-dominant）；直接表面+体方法 | 可替代四面体/hexcore，不需清理/分解，不要求很高品质表面网格，缩短前处理 | 不是 cutcell 表面贴体全部六面体；源文强调不需清理分解（`#L25264-#L25266`） |
| **Rapid Octree** | 快速六面体网格；边界投影（单层棱柱、可局部细化）或笛卡尔 snapping（常尺寸表面网格）；拓扑类似 hexcore | 数千核集群、极高单元数尺度解析（汽车外流），可接受几何简化换稳健/速度；适合 WFLES | 结束时质量评价默认改 **ortho skew**；WFLES 每个边界层体积至少 **5×5×5 单元**（`#L25276-#L25292`） |

## 推荐分支与检查

- 需高质量黏性边界层且想控制总单元数、有大开阔域 → Hexcore。
- 表面不很理想又希望缩短前处理 → CutCell。
- 超大规模并行、可简化几何、以 ortho skew 评价 → Rapid Octree。
- 三者都作为 Auto Mesh 的 Volume Fill 选项与 Tet、Poly 并列（§7.8.2，`#L25436`）；Auto Partition 适用性见互链页。
- [[FluentHexcore-Cartesian与Octree选型对照]]
- [[Fluent网格策略-黏性混合与区带混合网格]]
