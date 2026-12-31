---
type: concept
title: Fluent引导工作流-零厚度几何的加厚方向规则
question: Fluent 引导工作流的 Add Thickness 任务沿什么方向给零厚度几何加厚，Offset Distance 取负值意味着什么？
description: 用户指南 §4.9：Add Thickness 使零厚度几何沿其面片法向加厚；Offset Distance 的绝对值是加厚距离，正值与负值可分别向两个方向加厚，负值用于预览或施加相反方向，原面法向保持不变。
aliases: [Add Thickness, Offset Distance, 零厚度几何, 加厚方向, facet normal]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.9
    lines: "#L16241-#L16274"
related: ["[[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]", "[[Fluent多孔区域-缓冲层的作用与厚度]]", "[[Fluent引导工作流-倾斜环形开口的封盖限制]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-零厚度几何的加厚方向规则

> 覆盖：《Ansys Fluent User's Guide》§4.9 Adding Thickness to Your Geometry（#L16241-#L16274）

## 定义

导入几何中的部分区域可能没有厚度，例如 baffle 或其它内部壁面（interior wall）；若该零厚度部分对仿真重要，且含有足够数量、质量合格的几何面片（facets），可用 **Add Thickness** 任务为其定义厚度（《Ansys Fluent User's Guide》§4.9，`#L16243-#L16247`）。**几何沿面片的法向（normal direction of the facets）加厚**（`#L16247`）。

## 判据：Offset Distance 正负与加厚方向

| 项目 | 手册说明 | 出处 |
|:--|:--|:--|
| 默认加厚方向 | 沿面片的法向（normal direction of the facets）加厚 | `#L16247` |
| Offset Distance 的几何意义 | 要用于零厚度几何的距离；几何将按该值加厚 | `#L16257` |
| Offset Distance 取**负值** | 允许用负值预览相反/翻转方向（preview the opposite/flipped direction） | `#L16257` |
| 原面法向是否改变 | **原面法向会被保留**（The original face normal will be kept），但可依据正值或负值向任一方向加厚 | `#L16257` |

因此，**Offset Distance 的正负控制加厚朝法向的正向还是反向，而几何本身的面法向不被重新定向**（`#L16257`）。如果希望翻转加厚所依据的法向，手册建议在施加该操作前先反转面片法向（参见 Manipulating Boundary Zones）（`#L16247`）。

## 适用范围与边界

- 可用 Add Thickness 的前提是：该零厚度部分对仿真重要，并且包含**足够数量、质量合格的面片**（adequate number of quality geometry facets）（`#L16243-#L16247`）。
- 并非几何的所有部分都需要加厚；原文明确“Not all portions of a geometry require a thickness”（`#L16243`）。
- 该任务是给零厚度几何赋厚度，不适用于已有厚度的体；其默认 Name 为 `face_group`（`#L16251`）。
- 用图形窗口的显示图标可视化该任务结果时，Fluent Meshing 只显示被选作零厚度几何的对象（`#L16263`）。
- 本页只提取加厚方向与 Offset Distance 语义；`Add thickness to any walls?` 在 Describe Geometry and Flow 中如何添加该任务（§4.3，`#L15839`）属于上游任务选项，不在此展开。

## 相关

- [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]：同样基于几何表面/边界的局部加密区创建。
- [[Fluent多孔区域-缓冲层的作用与厚度]]：多孔区及其缓冲层的相关几何处理。
- [[Fluent引导工作流-倾斜环形开口的封盖限制]]：另一项容忍网格工作流中的几何边界处理限制。
- [[Fluent文件IO网格与FluentMeshing限制]]：Fluent Meshing 的网格文件与限制背景。
- [[Fluent网格质量评价指标]]：面片质量与后续网格质量的评价背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
