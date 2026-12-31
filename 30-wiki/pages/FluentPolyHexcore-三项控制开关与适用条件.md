---
type: concept
title: FluentPolyHexcore-三项控制开关与适用条件
question: Poly-Hexcore Controls 的三项开关各解决什么问题、默认值是什么、Only Polyhedra for Selected Regions 何时可用？
description: 依据 §7.13.1（P-04）：Avoid 1:8 Cell Jump 以多面体替换大小单元消除 1:8 过渡；Mark Core Region Cell Type as Hex 默认 yes；Only Polyhedra for Selected Regions 须先 Compute regions；Auto Mesh 需 Buffer/Peel 层与 Min Cell Length。
aliases: [Poly-Hexcore Controls, Avoid 1:8 Cell Jump, Mark Core Region Cell Type as Hex, Only Polyhedra for Selected Regions]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.13.1
    lines: "#L27853-#L27926"
related: ["[[FluentPolyHexcore-串行对象法前提与多面体过渡构成]]", "[[FluentHexcore-两种Type与BufferPeel层默认值]]", "[[FluentAutoMesh-体积填充与棱柱选项限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPolyHexcore-三项控制开关与适用条件

> 覆盖：《Ansys Fluent User's Guide》§7.13.1（`#L27853-#L27926`）

## 查询对象与口径

Poly-Hexcore Controls 对话框的三项开关及生成步骤中的参数（§7.13.1，`#L27899-#L27925`）。

## 三项控制开关

| 开关 | 作用 | 取值/操作细节 | TUI |
|:--|:--|:--|:--|
| **Avoid 1:8 Cell Jump in Hexcore** | 消除 hexcore 区可能出现的 1:8 单元过渡 | 启用后用 **Replace (With Polyhedra)** 选择只替换大单元、只替换小单元或两者都替换为多面体 | `mesh/poly-hexcore/controls/avoid-1:8-cell-jump-in-hexcore` |
| **Mark Core Region Cell Type as Hex** | 使体网格核心区只含 hexcore 单元 | 布尔选项；**默认 yes** | `mesh/poly-hexcore/controls/mark-core-region-cell-type-as-hex?` |
| **Only Polyhedra for Selected Regions** | 只对选定区域分配多面体 | **仅在已先计算区域（regions）后可用**：先选 mesh object 并指定 Largest Region（可 Compute 求最大）；Select Regions（Largest Region Excluded）可选 All fluid regions、All solid regions 或 other；选 other 时在 Selected Regions 指定一个或多个区域（可用 Volume Scope Poly 对话框选） | `mesh/poly-hexcore/controls/only-polyhedra-for-selected-regions` |

## 生成步骤中的参数

1. Auto Mesh 选 Poly-Hexcore，设置 **Buffer Layers、Peel Layers、Min Cell Length**（可 Compute 按 mesh object 计算）（`#L27891-#L27895`）。
2. 回到 Auto Mesh 勾选 **Merge Cell Zones within Regions**，决定区域内是否合并为单一 cell zone（`#L27921-#L27925`）。
3. 点 Mesh 生成（`#L27925`）。

## 未定项与边界

- Poly-Hexcore 仅串行处理、仅对象工作流，且 Grow Prisms 必须为 none 或 scoped（§7.8.2，`#L25476`）；因仅串行，并行网格生成后 TUI 对 `poly/`、`poly-hexcore` 相关项不可用（`#L25947` 起）。
- 因仅串行，Auto Partition 对它的适用性受限；见 [[Fluent并行网格生成-AutoPartition适用与线程控制]]。
- 三项开关不改变构成与适用前提，见 [[FluentPolyHexcore-串行对象法前提与多面体过渡构成]]。

## 相关
