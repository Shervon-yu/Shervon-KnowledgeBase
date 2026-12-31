---
type: concept
title: Fluent引导工作流-局部加密面区的保留与删除条件
question: Fluent 引导工作流的 Describe Geometry and Flow 中，Add local refinement 何时保留局部加密面区，何时删除未引用面区？
description: 用户指南 §4.3：Add local refinement 选 Yes 会加入 Create Local Refinement Regions 任务，并在该任务选择 Offset Surface 类型时保留局部加密面区；选 No 则删除所有现有未引用面区。
aliases: [Add local refinement, 局部加密面区, local refinement face zones, unreferenced face zones]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.3
    lines: "#L15809-#L15856"
related: ["[[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]", "[[Fluent引导工作流-倾斜环形开口的封盖限制]]", "[[Fluent容忍网格工作流-局部增长率扩展至全域]]", "[[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-局部加密面区的保留与删除条件

> 覆盖：《Ansys Fluent User's Guide》§4.3 Describing the Geometry and the Flow（#L15809-#L15856）

## 定义

Describe Geometry and Flow 任务用于指定几何类型与流动类型，其设置决定整个工作流后续可用哪些子任务（《Ansys Fluent User's Guide》§4.3，`#L15811`）。在 Standard Options 下的 **Add local refinement?** 控制是否需要局部加密区（local refinement regions），并决定现有**未引用面区（unreferenced face zones）**是否保留（`#L15829`）。

## 判据：Add local refinement 的取值与面区去向

| Add local refinement? | 加入的工作流任务 | 对局部加密面区的影响 | 出处 |
|:--|:--|:--|:--|
| **Yes** | 加入 **Create Local Refinement Regions** 任务 | 当在该任务中选择 **Offset Surface** 作为 refinement region type 时，**局部加密面区被保留**（local refinement face zones are retained） | `#L15829` |
| **No** | 不因此加入局部加密区创建任务 | **任何现有的未引用面区都会被删除**（any existing unreferenced face zones will be removed） | `#L15829` |

要点：保留局部加密面区并不是仅靠 Add local refinement? = Yes 就自动成立，原文还限定了在 Create Local Refinement Regions 任务中 refinement region type 要选 **Offset Surface**（`#L15829`）。手册没有在此句说明选 Box、Existing 或 Offset Box 时局部加密面区会怎样，本页不推断（`#L15829`）。

## 适用范围与边界

- 本页只针对 **Add local refinement?** 及其直接后果；Flow Type、Create large caps?、Add an enclosure? 等其它选项会加入哪些任务不在本页展开（`#L15815-#L15831`）。
- “未引用面区会被删除”只写在 **No** 分支下；原文未定义判定“未引用”的算法，也未说明保留后的面区最终命名，本页不补写（`#L15829`）。
- Offset Surface 加密区的自动尺寸控制示例见 [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]；局部 growth rate 的作用范围限制见 [[Fluent容忍网格工作流-局部增长率扩展至全域]]。

## 相关

- [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]：Offset Surface 类型的局部加密区如何自动生成尺寸控制。
- [[Fluent引导工作流-倾斜环形开口的封盖限制]]：同一任务中几何选项相关的封盖限制。
- [[Fluent容忍网格工作流-局部增长率扩展至全域]]：局部增长率会扩展到全域的限制。
- [[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]：CAD 导入阶段与边提取相关的对象数量阈值。
- [[Fluent文件IO网格与FluentMeshing限制]]：Fluent Meshing 的网格文件与已知限制。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
