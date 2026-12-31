---
type: concept
title: Fluent对象体网格-不支持的操作与限制
question: 对象法（object-based）体网格有哪些不支持的操作与选项限制？
description: 依据 §7.5.3，对象法不支持区域内只划一部分（仅棱柱/仅 Tet 初始化/仅 Hexcore 等）；选 mesh object 时 No Fill 不可用；Poly 不支持 zone-specific prisms 与 Quad Tet Transition。
aliases: [object-based volume meshing 限制, No Fill 不可用, Poly 限制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.5.3
    lines: "#L22448-#L22837"
related: ["[[Fluent对象体网格-表面备份与Restore Faces]]", "[[Fluent对象体网格-单元区合并的前提]]", "[[Fluent体网格-体积区域的计算验证与更新]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent对象体网格-不支持的操作与限制

> 覆盖：《Ansys Fluent User's Guide》§7.5.3（`#L22448-#L22837`）

## 查询对象与口径

对象法体网格与域基（domain-based）工作流的**可做 / 不可做**边界（`#L22660`、`#L22674-#L22720`）：

| 操作/选项 | 对象法下是否可用及限制 |
|:--|:--|
| 整体/选择性填充 | 可对所选对象全部区域 Auto Mesh，或对选定体积区域逐个 Auto Fill Volume（仅 Tet 或 Hexcore，可勾 Grow Scoped Prisms） |
| 仅棱柱、仅 Tet 初始化、仅 Hexcore | **不支持**；只能在 domain-based workflow 做 |
| No Fill | 选择 mesh object 时**不可用** |
| Tet/Hexcore 的 Zones 组选项 | 依赖 zone-based workflow，对对象体网格**无效** |
| Poly + zone-specific prisms | **不支持**（Poly 只支持 scoped prisms） |
| Quad Tet Transition | **不适用于** poly mesh |

## 替代路线

- CutCell mesher 可直接由对象生成以六面体为主的体网格；Rapid Octree 可由对象直接生成近各向同性体网格（`#L22464-#L22466`）。

## 边界

- 以上仅限对象工作流；域基仍可分步操作。对象法前须先得到协调连通表面并算好体积区域。
- [[Fluent薄体积网格-ThinVolumeMesh间隙厚度与分层参数]]
