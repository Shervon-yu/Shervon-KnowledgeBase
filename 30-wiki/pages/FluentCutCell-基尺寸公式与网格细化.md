---
type: concept
title: FluentCutCell-基尺寸公式与网格细化
question: CutCell 的初始均匀网格基尺寸由什么决定，怎样保证选中的最小尺寸真实生效？
description: CutCell 以最小尺寸函数定基尺寸、受最大尺寸约束，再按尺寸函数自适应细化；保持基尺寸与最小尺寸的比例关系才能让最小尺寸真正生效。
aliases: [CutCell 基尺寸, CutCell Base Size]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.14 CutCell Meshing
    lines: "#L27927-#L28428"
related: ["[[FluentCutCell-网格生成与边界恢复流程]]", "[[FluentCutCell-默认棱柱控制参数速查]]", "[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCutCell-基尺寸公式与网格细化

> 覆盖：《Ansys Fluent User's Guide》§7.14 CutCell Meshing（`#L27927-#L28428`）

## 结论

CutCell 先用均匀笛卡尔网格起步，基尺寸由**最小尺寸函数**决定并受**最大尺寸**约束，随后按尺寸函数值自适应细化。基尺寸与最小尺寸保持整数倍比例，是让最小尺寸真正落到网格上的前提。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_{\mathrm{base}}=2^{n}\,S_{\min},\qquad S_{\mathrm{base}}\le S_{\max}$ | （7.14-1） |
| **文字式** | $\text{基尺寸}_{\text{【m】}}=2^{n}\times\text{最小尺寸}_{\text{【m】}},\qquad \text{基尺寸}_{\text{【m】}}\le\text{最大尺寸}_{\text{【m】}}$ |  |

## 解释

- $S_{\mathrm{base}}$ 是初始均匀笛卡尔网格尺寸；$S_{\min}$、$S_{\max}$ 是尺寸函数的最小、最大值；$n$ 取整数，使基尺寸按二等分级别落在最小尺寸附近。
- 应保持 $S_{\mathrm{base}}=2^{n}S_{\min}$ 的层级关系；若基尺寸与最小尺寸脱节，细化只能停在基尺寸，选中的最小尺寸就不会生效。
- 基尺寸只定初始网格；后续还有尺寸函数驱动的自适应细化，以及边界几何投影与恢复，见 [[FluentCutCell-网格生成与边界恢复流程]]。

## 边界

- 初始单元数超过上限时用命令加容量，不在公式里另设上限：`/mesh/cutcell/set/maxinitial-cells`。
- 本页只讲起始格尺度；各向异性棱柱层是后处理步骤，见 [[FluentCutCell-默认棱柱控制参数速查]]。

## 相关

- [[FluentCutCell-网格生成与边界恢复流程]]
- [[FluentCutCell-默认棱柱控制参数速查]]
- [[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]
