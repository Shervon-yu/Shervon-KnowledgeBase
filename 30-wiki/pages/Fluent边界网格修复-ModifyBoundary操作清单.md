---
type: concept
title: Fluent边界网格修复-ModifyBoundary操作清单
question: Modify Boundary 对话框能做哪些边界网格修复？创建新面时 zone 归属由什么决定？删除与 rezoning 怎么用？
description: 依据 §7.6.3：Modify Boundary 支持创建节点/面/zone、删除节点面zone、局部重划边界 zone 或面、移动节点；未指定 zone 时新面沿用已有节点所在 zone，放错用 rezoning 纠正。
aliases: [Modify Boundary, 边界网格修复, rezoning]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.3
    lines: "#L23038-#L23420"
related: ["[[Fluent边界网格改进-质量度量与边长交换判据]]", "[[Fluent边界面局部加密-RefineBoundaryZones七步]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界网格修复-ModifyBoundary操作清单

> 覆盖：《Ansys Fluent User's Guide》§7.6.3（`#L23038-#L23420`）

## 查询对象与口径

网格模式边界修复入口：Boundary → Mesh → Modify Boundary（`#L23050`）。操作清单（`#L23078-#L23120`、`#L23370-#L23420`）：

| 操作 | 用途/规则 |
|:--|:--|
| Creating Nodes | 在边界上新建节点 |
| Creating Faces | 用指定节点建面；**未选 zone** 时，新面归为使用其中任一节点的已有面所在 zone；若这些节点被不同 zones 的面共用，必须显式确保新面位于正确 zone |
| Creating a Zone | 新建边界 zone |
| Deleting a Node/Face/Zone | 删除节点、面或整个 zone |
| Locally Remeshing a Boundary Zone or Faces | 只局部重划指定边界 zone 或所选面（`#L23370`） |
| Moving Nodes | 移动节点（`#L23400`） |
| Swap | 与 Boundary Improve 的 Swapping 同源；若 zone 是棱柱层 cap face zone，交换传播过棱柱层（`#L23246`、`#L23456-#L23458`） |

## 未定项与边界

- 新面落入错误 zone 时用 **rezoning** 修正（`#L23106`），不是删除重来。
- 本页只列操作语义；各按钮的完整参数/快捷键源文未在本段全列。
- [[FluentBoundaryImprove-质量度量与三手段]]
- [[Fluent边界分离SeparateFaceZones-六种方法与热键]]
- [[Fluent边界面局部加密-RefineBoundaryZones七步]]
