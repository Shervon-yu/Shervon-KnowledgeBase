---
type: concept
title: FluentCutCell-零厚度壁面的恢复规则
question: 零厚度 baffle 和两侧为不同介质的 interior wall 在 CutCell 里怎样才能被恢复？
description: 零厚度 baffle 两侧同介质时几何面须为 internal 且纳入对象；跃变面须用专用类型；两侧不同介质须建两个对象让壁出现在两侧。
aliases: [CutCell 零厚度 baffle, CutCell 两侧不同介质壁面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.14 CutCell Meshing
    lines: "#L28121-#L28139"
related: ["[[FluentCutCell-网格生成与边界恢复流程]]", "[[FluentCutCell-重叠表面的恢复与优先级规则]]", "[[FluentCutCell-默认棱柱控制参数速查]]", "[[Fluent边界区域类型改为Interior的前提]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCutCell-零厚度壁面的恢复规则

> 覆盖：《Ansys Fluent User's Guide》§7.14 CutCell Meshing（`#L28121-#L28139`）

## 结论

零厚度壁面能否恢复，取决于它两侧是什么介质、几何面是什么类型、以及有没有被对象覆盖。

| 情形 | 恢复条件 | 恢复结果 |
|:---|:---|:---|
| baffle：两侧同为一种 fluid，或同为一种 solid | 几何表面必须定义为 internal 类型，且包含在对象定义中 | 恢复成 wall；恢复的零厚度 baffle 带 `cutcell-two-sided` 前缀 |
| 带跃变条件的表面 | 按具体物理设为 fan、radiator 或 porous-jump | 按所定义类型恢复 |
| interior wall：两侧分别为不同 fluid，或分别为 fluid 与 solid | 建两个对象，每个对象覆盖对应一侧的 zones，使该壁面同时出现在两个对象中 | 壁面作为两侧对象之间的边界被恢复 |

## 边界与注意

- 所有此类表面都必须包含在对象定义里，否则不会被恢复。
- interior wall 与零厚度 baffle 不是同一情形：前者靠两个对象各带一侧来实现，后者靠单个 internal 几何面。
- 重叠面（多个对象各自定义的表面彼此重叠）另见 [[FluentCutCell-重叠表面的恢复与优先级规则]]。

## 相关

- [[FluentCutCell-网格生成与边界恢复流程]]
- [[FluentCutCell-重叠表面的恢复与优先级规则]]
- [[FluentCutCell-默认棱柱控制参数速查]]
- [[Fluent边界区域类型改为Interior的前提]]
