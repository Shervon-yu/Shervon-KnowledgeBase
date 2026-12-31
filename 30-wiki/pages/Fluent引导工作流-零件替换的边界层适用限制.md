---
type: concept
title: Fluent引导工作流-零件替换的边界层适用限制
question: Fluent 引导工作流进行零件替换时，定义在哪些面区选择方式上的边界层不受支持，哪些受支持？
description: 用户指南 §4.30：Part replacement 不支持在 selected-zones 或 selected-labels 上定义边界层的区域；只有定义在 all-zones 或 only-walls 上的边界层受支持。受支持情形下，关联同一流体区的新零件继承相同边界层设置。
aliases: [Part Replacement boundary layers, selected-zones, selected-labels, all-zones, only-walls]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.30
    lines: "#L17615-#L17732"
related: ["[[Fluent引导工作流-零件替换的Volume与Surface策略选择]]", "[[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]", "[[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]]", "[[FluentPrism-ScopedPrisms与阶梯化规则]]", "[[FluentPrism-相邻Zone作为棱柱侧面的判据]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-零件替换的边界层适用限制

> 覆盖：《Ansys Fluent User's Guide》§4.30 Choosing Part Replacement Options（#L17615-#L17732）

## 定义

在 Fluent Meshing 引导/容忍网格工作流里，生成边界层时需选择边界层作用于哪些面区（如 all-zones、only-walls、selected-zones、selected-labels 等作用域）。**Part replacement**（零件替换）对可与新零件一起使用的边界层作用域有限制（《Ansys Fluent User's Guide》§4.30.2 Note，`#L17675`）。

## 单点断言：仅支持 all-zones 与 only-walls，不支持 selected-zones 与 selected-labels

**零件替换（Part replacement）不支持在 `selected-zones` 或 `selected-labels` 上定义边界层的区域；只支持边界层定义在 `all-zones` 或 `only-walls` 上的区域**（`#L17675`）。

| 边界层作用域 | 零件替换是否支持 | 依据 |
|:--|:--|:--|
| **all-zones** | **支持** | `#L17675` |
| **only-walls** | **支持** | `#L17675` |
| **selected-zones** | **不支持** | `#L17675` |
| **selected-labels** | **不支持** | `#L17675` |

**依据**：§4.30.2 的 NOTE 写明 “Part replacement does not support regions with boundary layers defined on selected-zones or selected-labels. Only boundary layers defined on all-zones or only-walls are supported”（`#L17675`）。

## 适用范围与边界

- **适用任务**：Fluent 引导工作流 **Part Replacement** 的 **Add Boundary Layers for Part Replacement** 相关设置（`#L17627`、`#L17675`）。本限制只针对零件替换场景，不应推广为所有工作流任务都不支持 selected-zones/selected-labels。
- **受支持情形的正向结果**：若已有流体区的边界层是沿 **all-walls** 或 **all-zones** 定义的，那么与同一流体区关联的新零件也会获得相同的边界层设置（`#L17713`）。这是 `#L17675` 所列两种受支持作用域的行为补充，不改变“selected-zones/selected-labels 不支持”的结论。
- **与替换方法无关**：`#L17675` 的限制写在 §4.30.2 Method 讨论之前/之外的 NOTE，并未限定只适用于 Volume Mesh Based 或只适用于 Surface Mesh Based；不要把它理解成换成另一种 Method 就能绕过。方法选型见 [[Fluent引导工作流-零件替换的Volume与Surface策略选择]]（P-05）。
- **未给替代修复步骤**：原文没有说明如何在零件替换时把 selected-zones/selected-labels 边界层转换为受支持作用域，也没有列出例外；按规则应先检查/调整边界层作用域后再做替换。`#L17627` 的选项只是“是否为零件替换添加边界层”的任务开关。
- **不是网格质量或并行说明**：§4.30.5 的并行说明（`#L17719`、`#L17727`）与边界层适用性无关，不并入本页。

## 相关

- [[Fluent引导工作流-零件替换的Volume与Surface策略选择]]：Volume Mesh Based 与 Surface Mesh Based 的选型对照（P-05）。
- [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]：Continuous/Stair Step 对 baffles 与非流形的适用规则（P-05）。
- [[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]]：Extrude Volume Mesh 的周期/阴影面区处理（P-01）。
- [[FluentPrism-ScopedPrisms与阶梯化规则]]：scoped prisms 的阶梯化/碰撞处理背景。
- [[FluentPrism-相邻Zone作为棱柱侧面的判据]]：棱柱相邻 zone 判据背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
