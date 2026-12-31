---
type: concept
title: FluentRapidOctree-BaseLength与尺寸级别规则
question: Rapid Octree 的 Base Length 是怎样定的，Level 与最大/边界单元尺寸是什么关系？
description: Rapid Octree 的 Base Length 不可编辑，等于几何包围盒最大跨度；Level 对应的尺寸为基长除以二的 Level 次方，最大与边界尺寸按 Level 指定。
aliases: [Rapid Octree Base Length, Rapid Octree Level 尺寸]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.15 Rapid Octree Meshing
    lines: "#L28591-#L28689"
related: ["[[FluentRapidOctree-尺寸与细化选项速查]]", "[[FluentRapidOctree-VolumeSpecification五个选项速查]]", "[[FluentRapidOctree-边界处理方式与几何容差]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRapidOctree-BaseLength与尺寸级别规则

> 覆盖：《Ansys Fluent User's Guide》§7.15 Rapid Octree Meshing（`#L28591-#L28689`）

## 结论

Rapid Octree 的 Base Length 不是手填参数，而是几何包围盒的最大跨度；后续最大单元尺寸、边界单元尺寸都以它为基准按 Level 级别给出。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_{\mathrm{level}}=\dfrac{S_{\mathrm{base}}}{2^{\,\mathrm{level}}}$ | （7.15-1） |
| **文字式** | $\text{级别尺寸}_{\text{【m】}}=\dfrac{\text{基长}_{\text{【m】}}}{2^{\text{级别}}}$ |  |

## 解释

- $S_{\mathrm{base}}$（Base Length）只读显示，为几何包围盒最大跨度，所有尺寸规格相对它定义。
- $\mathrm{level}$ 为非负整数级别；级别越大，Level 对应尺寸越小。
- Maximum Cell Size 与 Boundary Cell Size 以 Level 指定；更新 Level 后，显示的 Edge Length 随之更新，可用来核对实际尺寸。

## 边界

- 基长由包围盒决定：几何整体尺度变化（如加远场域或对称面）会改基长，同一 Level 对应的绝对尺寸也会变，不能把 Edge Length 当独立输入。
- Feature Angle Refinement 的 Levels 是相对表面尺寸最大值的相对级别，不是本页按基长换算的绝对级别，见 [[FluentRapidOctree-尺寸与细化选项速查]]。

## 相关

- [[FluentRapidOctree-尺寸与细化选项速查]]
- [[FluentRapidOctree-VolumeSpecification五个选项速查]]
- [[FluentRapidOctree-边界处理方式与几何容差]]
