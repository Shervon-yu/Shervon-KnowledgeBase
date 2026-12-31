---
type: concept
title: FluentPrism-相邻Zone作为棱柱侧面的判据
question: 一个相邻面 zone 要被用作棱柱侧面（或投影重划），必须同时满足哪两个条件？四边形邻区与三角邻区分别如何处理？
description: 依据 §7.9.3.4：相邻 zone 须与生长棱柱的边界 zone 共享节点（无自由节点），且与棱柱生长方向夹角小于 Max. Adjacent Zone Angle（默认 75°）；四边形邻区原样作侧面，三角形邻区被投影并重划。
aliases: [相邻zone侧面条件, Max Adjacent Zone Angle, 75度, 邻区投影重划]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.3.4
    lines: "#L26619-#L26657"
related: ["[[FluentPrism-生成的新Zone命名与默认类型]]", "[[FluentPrism-ZoneBasedPrisms生成流程]]", "[[FluentPrism网格生成问题排查树]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPrism-相邻Zone作为棱柱侧面的判据

> 覆盖：《Ansys Fluent User's Guide》§7.9.3.4（`#L26619-#L26657`）

## 单点断言

相邻面 zone 被用作棱柱侧面或投影重划，须同时满足：①与生长棱柱的边界 zone **共享节点、接触处无自由节点**；②该 zone 与棱柱生长方向的夹角**小于 Max. Adjacent Zone Angle（Project 页默认 75°）**（`#L26619-#L26647`）。

## 依据：两种邻区的不同结果

| 相邻区面形 | 满足两条件 | 不满足（夹角≥阈值或节点不符） |
|:--|:--|:--|
| 四边形 face zone | **原样用作** prism-side 边界（`#L26623`） | 被排除，由系统为该侧新建棱柱侧面 zone；可对缺口用金字塔+domain+四面体填补（`#L26623-#L26637`） |
| 三角形 face zone | 把棱柱外层节点**投影**到其表面，再重划该三角 zone（`#L26641-#L26647`） | 不投影；记录为未投影侧面 `prism-side-n` |

**重划机制（`#L26651-#L26657`）**：棱柱侧面无论长在三角还是四边形面上总是四边形；投影到相邻三角边界后，共享边界上的棱柱侧面覆盖原三角面，原 zone 被重新三角化，三角部分止于四边形填充区边界，重叠三角形删除，得到节点在面边匹配的协调网格。

## 边界

- 接触处有重复/自由节点时 mesher 会忽略邻区投影导致重划失败；用 Merge Boundary Nodes 的 Count Free Nodes、Display Grid → Faces → Free 检查（`#L26841-#L26851`）。
- 相邻四边形面节点间距与层高差异很大会使外缘棱柱高度跳变；可用 `/boundary/remesh/triangulate` 把它换成三角面后重建，届时改走投影重划（`#L26891-#L26897`）。
- [[FluentPrism-ZoneBasedPrisms生成流程]]
- [[FluentPrism-生成的新Zone命名与默认类型]]
