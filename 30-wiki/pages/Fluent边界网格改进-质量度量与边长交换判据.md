---
type: concept
title: Fluent边界网格改进-质量度量与边长交换判据
question: Boundary Improve 交换两个共边三角形的判据是什么？棱柱层顶盖面交换边时会发生什么？为何只会做有限次交换？
description: 依据 §7.6.4.3：共边两三角形中，若对面非共享节点落入本面最小外接球则 Delaunay 违例并交换该边；每趟单遍遍历，顶盖面交换会向棱柱层传播。
aliases: [Delaunay违例边交换, 面边Swapping, Boundary Improve判据]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.4.3
    lines: "#L23438-#L23458"
related: ["[[FluentBoundaryImprove-质量度量与三手段]]", "[[Fluent边界面重划的边界条件与限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界网格改进-质量度量与边长交换判据

> 覆盖：《Ansys Fluent User's Guide》§7.6.4.3（`#L23438-#L23458`）

## 单点断言

两个共享一条边的三角形，若本面另一顶点落在对面三角形的最小外接球内，就违反 Delaunay 准则，应交换该共享边（`#L23454`）。

## 依据

- **Swapping face edges**：用另一条对角线替换当前共享边以消除局部非 Delaunay 连接（`#L23454`）。
- **遍历策略**：对所有面做**单趟**遍历，避免循环交换；重复进行直到不再有改善（`#L23454`）。
- **只对两三角形**的共享边生效；边界面改进服务于后续体网格质量，体网格质量依赖边界网格（`#L23424`）。
- **棱柱传播**：若所选三角边界 zone 是棱柱层 cap（顶盖/端盖）face zone，边交换会自动传播穿过棱柱层（`#L23456-#L23458`）；§7.6.3.2 的 Modify Boundary Swap 同样如此（`#L23246`）。

## 边界

- 到达停止时仍可能残留少数 Delaunay 违例，这是单趟遍历避免循环的代价；源文称继续交换的差异极小（`#L23454`）。
- 判据只判断“是否交换”，不保证交换后所有质量度量必然改善；质量度量参数见 [[FluentBoundaryImprove-质量度量与三手段]]。
- [[Fluent边界网格修复-ModifyBoundary操作清单]]
- [[Fluent边界面局部加密-RefineBoundaryZones七步]]
