---
type: concept
title: FluentAutoMesh-体积填充与棱柱选项限制
question: Auto Mesh 对话框的 Grow Prisms、Quad Tet Transition、Volume Fill、各填充法的尺寸控件及 Merge Cell Zones 有哪些选项与限制？
description: 依据 §7.8.2：对象体网格无 No Fill；周期边界上不可生棱柱；poly-hexcore 仅串行且只用于对象工作流、Grow Prisms 限 none/scoped；Poly 不支持 zone-specific 棱柱与 Quad Tet Transition。
aliases: [Auto Mesh参数, Volume Fill选项, Grow Prisms限制, Poly-Hexcore限制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8.2
    lines: "#L25406-#L25492"
related: ["[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]", "[[Fluent并行网格生成-AutoPartition适用与线程控制]]", "[[Fluent金字塔过渡层-生成选项与新Zone命名]]"]
supersedes: []
updated: 2026-12-31
---

# FluentAutoMesh-体积填充与棱柱选项限制

> 覆盖：《Ansys Fluent User's Guide》§7.8.2（`#L25406-#L25492`）

## 查询对象与口径

Auto Mesh 对话框各选项、默认与硬限制（`#L25406-#L25492`）。

| 选项/方法 | 可选值、默认与限制 | 出处 |
|:--|:--|:--|
| Object 下拉（Auto Identify Volume） | face-zone 法选 none；对象法选 mesh object，可切 Keep Solid/Dead Cell Zones；face-zone 法有 zones 与域重叠须先解决 | `#L25406-#L25416` |
| Grow Prisms | none（默认）/ scoped（Scoped Prisms 对话框，可存 `*.pzmcontrol`）/ zone-specific；**周期边界上不可生长棱柱** | `#L25422-#L25432` |
| Quad Tet Transition | Pyramids 或 Non Conformals；**Poly 不适用** | `#L25434`、`#L22712` |
| Volume Fill | Tet、Hexcore、Poly、Poly-Hexcore；**No Fill 对对象体网格不可用** | `#L25436-#L25440` |
| Tet/Poly Cell Sizing | Size Field 或 Geometric（按 growth rate 从最近边界增长）+ Max Cell Length（Compute 可自动算） | `#L25444-#L25456` |
| Hexcore | Type：Octree 或 Cartesian；Buffer Layers、Peel Layers；Cartesian 给 Max Cell Length，Octree 给 Min Cell Length | `#L25458-#L25468` |
| Poly-Hexcore | Buffer Layers、Peel Layers、Min Cell Length；octree hexcore + 多面体过渡（非四面体）；可用 `mesh/hex/controls/set-region-based-sizing` 控区域尺寸 | `#L25470-#L25480` |
| Merge Cell Zones | 对象法为 Merge Cell Zones within Regions；并行分布后自动生效 | `#L25482-#L25490` |

## 区域尺寸与并行

- Tet/Poly 区域尺寸：`mesh/tet/controls/set-region-based-sizing`；Hexcore/Poly-Hexcore：`mesh/hex/controls/set-region-based-sizing`（`#L25480`）。
- Auto Partition 可用时自动分解适用方法；只需串行体网格可关闭（`#L25492`）。

## 未定项与边界

- **Hexcore 默认 Type 文本冲突**：§7.8.2 写 Retain the default selection of Octree（`#L25462`），§7.5.3.1 写 Retain the default selection of Cartesian（`#L22742`）。本页不裁定，使用前以所用版本对话框实际显示为准并记 openq。
- [[FluentScopedPrisms-控件选项与限制速查]]
- [[Fluent并行网格生成-ThreadControl三选项速查]]
