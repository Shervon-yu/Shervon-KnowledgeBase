---
type: concept
title: FluentRapidOctree-棱柱层细分与多面体过渡规则
question: Rapid Octree 的多层棱柱是怎样长出来的，层数不同的两个边界区相交处会阶梯化吗？
description: Rapid Octree 多层棱柱先建内部网格再细分边界附近各向同性层并调整为棱柱层；层数不同的两边界区交线用多面体单元过渡，不出现阶梯化。
aliases: [Rapid Octree 多层棱柱机理, Rapid Octree 多面体过渡]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.15 Rapid Octree Meshing
    lines: "#L28805-#L28871"
related: ["[[FluentRapidOctree-多面体过渡参数取值速查]]", "[[FluentRapidOctree-层数不同的相邻区过渡处置]]", "[[FluentRapidOctree-坏单元修复决策（500阈值）]]", "[[FluentPolyHexcore-三项控制开关与适用条件]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRapidOctree-棱柱层细分与多面体过渡规则

> 覆盖：《Ansys Fluent User's Guide》§7.15 Rapid Octree Meshing（`#L28805-#L28871`）

## 结论

Rapid Octree 的多层棱柱不是先从边界向外生长，而是先建内部网格，再把边界附近的各向同性单元层细分、调整为各向异性棱柱层；两个层数不同的边界 zones 相遇时，在交线处用**多面体单元过渡**，不会出现台阶状（stair-stepping）。

## 展开

- 生成顺序：先初步内部八叉树网格，后边界层细分；因此最终棱柱质量同时受内部单元尺寸与层参数影响。
- 多面体过渡的作用：吸收两侧层数差，使相交处保持贴体；这是它与 Scoped Prisms 的分层阶梯化做法的关键区别。
- 过渡的代价：交界多面体单元质量与连接可能受层数差、首层高度与相邻区类型影响，见 [[FluentRapidOctree-层数不同的相邻区过渡处置]]。
- 参数默认值与取值范围见 [[FluentRapidOctree-多面体过渡参数取值速查]]。

## 边界

- 多面体过渡只解决相邻区层数不同时的衔接，不消除共享面/共享边造成的阶梯化（见 [[FluentCutCell-棱柱生长限制与后处理改进]]）。
- 多层棱柱质量不佳时的自动修复阈值与手工出口见 [[FluentRapidOctree-坏单元修复决策（500阈值）]]。

## 相关

- [[FluentRapidOctree-多面体过渡参数取值速查]]
- [[FluentRapidOctree-层数不同的相邻区过渡处置]]
- [[FluentRapidOctree-坏单元修复决策（500阈值）]]
- [[FluentPolyHexcore-三项控制开关与适用条件]]
