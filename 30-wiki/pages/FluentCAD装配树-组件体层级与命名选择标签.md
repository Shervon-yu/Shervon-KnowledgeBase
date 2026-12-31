---
type: concept
title: FluentCAD装配树-组件体层级与命名选择标签
question: 导入 CAD 并启用 Create CAD Assemblies 后，模型按什么层级组织，Named Selections 如何进入对象法工作流？
description: 依据 §7.1.1，CAD 装配树按 component（装配/子装配/零件）→ body（体）分层；Named Selections 作为标签导入并在对象法网格工作流全程保留。
aliases: [CAD Assemblies tree, component body 层级, Named Selections 标签]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.1
    lines: "#L20288-#L20579"
related: ["[[FluentCAD-FMDB命名规则]]", "[[Fluent网格对象-优先级与重叠归属规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCAD装配树-组件体层级与命名选择标签

> 覆盖：《Ansys Fluent User's Guide》§7.1.1（`#L20288-#L20340`）

## 单点断言

在 CAD Options 中启用 **Create CAD Assemblies** 后，Fluent Meshing 把导入的 CAD 表示为**组件（component：装配、子装配或零件）→ 体（body）**的树；CAD 中的 **Named Selections 作为标签（label）导入**，并在整个基于对象的网格工作流中保留。按 body 导入时保留原始子装配结构，装配树最完整（`#L20320-#L20330`；`#L20502`）。

## 依据与作用

- 装配树使大模型的可视化与零件管理更快，可只对需要的装配/零件/体创建几何或网格对象；几何/网格对象与对应 CAD 对象关联后，CAD 对象进入锁定状态，便于设计变更后更新（`#L20294-#L20300`）。
- 标签可分配给实体并沿对象法流程保留；给 CAD zones 建标签用 Manage Labels 对话框（`#L20304`、`#L20502`）。

## 边界

- 仅当导入时勾选 Create CAD Assemblies 才创建该树（`#L20320-#L20322`）。
- 将带标签的多个 CAD 实体加入同一对象时：对象未定义标签则带标签区保留为独立 zones；对象有同名标签则标签合并、zones 仍各自独立（`#L20490-#L20494`）。

## 相关

- [[FluentCAD-FMDB命名规则]]
- [[Fluent网格对象-优先级与重叠归属规则]]
