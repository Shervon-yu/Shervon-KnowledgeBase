---
type: concept
title: FluentPrism-生成的新Zone命名与默认类型
question: 生成棱柱层后会产生哪些新 zone、按什么前缀命名？prism-cap 默认是什么类型？prism-side 与 ignore 区如何归并？
description: 依据 §7.9.1.1：棱柱单元区 prism-cells-#、顶面 prism-cap-#（默认 wall）、未投影侧面 prism-side-n、被忽略邻近区 wall-#:ignore；三角邻区重划后四边形部分名 symmetry-quad:#。
aliases: [prism-cells命名, prism-cap默认wall, prism-side, 忽略线程合并]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9
    lines: "#L26065-#L26898"
related: ["[[FluentPrism-多Zone同时生长的层数规则]]", "[[FluentPrism-相邻Zone作为棱柱侧面的判据]]", "[[Fluent边界区域类型改为Interior的前提]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPrism-生成的新Zone命名与默认类型

> 覆盖：《Ansys Fluent User's Guide》§7.9.1.1（`#L26139-#L26165`）

## 查询对象与口径

| 新 zone | 命名 | 说明 |
|:--|:--|:--|
| 棱柱单元区 | `prism-cells-#` | 含所有棱柱单元 |
| 棱柱顶面 | `prism-cap-#` | 最后一层末端面；**默认 wall 类型**，不想保留须改为 interior 等适当类型 |
| 重划后的相邻三角面 zone | 原名保留三角部分；四边形部分 `symmetry-quad:#`（示例） | 原三角区被部分投影覆盖后的拆分命名 |
| 未投影侧面 | `prism-side-n` | 未投影到相邻 zones 的棱柱侧面集中处 |
| 忽略生长的邻近区域 | `wall-#:ignore` | `#` 为分配的 zone 编号 |

（`#L26143-#L26161`）

## 默认行为与合并

- **忽略线程默认合并**：与基线程相关的 ignored threads 默认并成单个 thread；`/mesh/prism/controls/merge-ignored-threads?` 可改为每个基线程单独 thread（`#L26155-#L26157`）。
- **Auto Mesh + Merge Cell Zones**：新 face zones 与原边界 zones 合并，并只创建一个 cell zone（`#L26163-#L26165`）。
- 否则要合并棱柱与其它单元区，用 Manage Cell Zones → Merge，对应 face zones 一并合并（`#L26159`）。

## 边界

- `#`/`n` 是自动分配编号；脚本按名匹配时不得写死示例编号。
- [[FluentPrism-ZoneBasedPrisms生成流程]]
- [[FluentPrism-多Zone同时生长的层数规则]]
