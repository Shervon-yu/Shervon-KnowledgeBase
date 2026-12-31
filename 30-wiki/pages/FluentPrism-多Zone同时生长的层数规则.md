---
type: concept
title: FluentPrism-多Zone同时生长的层数规则
question: 同时从多个面 zone 生长棱柱时，层数由谁决定？Prisms 对话框与 Auto Mesh 对话框对非相邻 zones 有何不同？共享节点高度如何统一？
description: 依据 §7.9.3.1.1：相邻 zones 指定不同层数时两区都生相同层数（通常取较小）；Prisms 对话框非相邻多 zone 层数由最后选中的 zone 决定；Auto Mesh 下非相邻各区分别按自身层数生长；共享节点高度取平均。
aliases: [多zone棱柱层数, last selected zone, Zone Specific Growth, 共享节点高度平均]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.3.1.1
    lines: "#L26311-#L26363"
related: ["[[FluentPrism-ZoneBasedPrisms生成流程]]", "[[FluentPrism-相邻Zone作为棱柱侧面的判据]]", "[[FluentPrism-生成的新Zone命名与默认类型]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPrism-多Zone同时生长的层数规则

> 覆盖：《Ansys Fluent User's Guide》§7.9.3.1.1（`#L26311-#L26363`）

## 单点断言

多 zone 同时生长时：**相邻 zones** 必生相同层数（通常取较小值）；**非相邻 zones** 的层数来源取决于入口——Prisms 对话框取边界列表中**时间上最后被选中的 zone**，Auto Mesh 对话框则各 zone 分别按自身层数生长（`#L26355-#L26363`）。

## 依据

- 同时选多个 face zones：相连的 face zones 所长棱柱相连；每一组同时生长的层只产生**一个棱柱单元区和一个 cap face zone**（`#L26311-#L26313`、`#L26339`）。
- 同参数：所有 zone 用同一套生长参数（`#L26315`）。
- 异参数：在 Zone Specific Growth 组逐 zone 设 growth/offset 方法、首层高度等并 Apply；**多个 zones 共享的节点，其偏移高度取各 zone 分别施加高度的平均值**形成连续过渡；建议用 Offset Smoothing 避免公共边高度突变（`#L26317-#L26321`）。
- 首层高度通常应小于最小边长；过大会在曲率高处造成高偏斜，见 [[FluentPrism网格生成问题排查树]]。

## 边界

- 点 Create 前确认所有目标 zones 都在 Boundary Zones 列表中选中（`#L26349-#L26351`）。
- 首层高度与边界最小边长的比较用 Edge Size 等检查；本页不编造数值阈值。
