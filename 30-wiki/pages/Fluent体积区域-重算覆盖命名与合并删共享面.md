---
type: concept
title: Fluent体积区域-重算覆盖命名与合并删共享面
question: 重新计算体积区域会怎样影响已改的名称和类型？合并带共享面 zones 的区域何时删除共享面？
description: 依据 §7.5，recompute 会用所选 mesh 对象 face zone labels 覆盖此前所有区域名与类型；合并含共享 face zones 的区域会删共享面，但若区域已有关联 cell zones 则待删除 cell zones 时才删。
aliases: [recompute覆盖命名, Merge regions共享面, 体积区域命名]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.5.2
    lines: "#L22448-#L22837"
related: ["[[Fluent体网格-体积区域的计算验证与更新]]", "[[Fluent对象体网格-单元区合并的前提]]", "[[Fluent网格对象-优先级与重叠归属规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent体积区域-重算覆盖命名与合并删共享面

> 覆盖：《Ansys Fluent User's Guide》§7.5.2（`#L22448-#L22837`）

## 单点断言

**重新计算体积区域会把先前所有区域名与类型覆盖**（取自所选 mesh 对象的 face zone labels）。区域合并时，存在共享 face zones 默认会删除共享面；但若区域已有关联 cell zones，则保留共享面 zones，待删除 cell zones 时才删。

## 依据

- 区域名与类型在计算时取自 mesh object 的 face zone labels；recompute 覆盖全部旧命名（`#L22560`）。
- 共享面 zones 的删除条件（`#L22618-#L22622`）；`Delete Cells` 只删体网格而保留体积区域信息（`#L22532`）。
- 删除区域可能连带删除 face zones；不需要的区域宜改类型为 dead 而非删除（`#L22630-#L22632`）。

## 边界

- 若只想保留已改名称/类型并重算，应区分 Update 与 recompute，见 [[Fluent体网格-体积区域的计算验证与更新]]。
- 区域级合并与 cell-zone 级合并前提不同，见 [[Fluent对象体网格-单元区合并的前提]]。
