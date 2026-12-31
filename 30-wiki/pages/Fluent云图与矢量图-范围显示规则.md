---
type: concept
title: Fluent云图与矢量图-范围显示规则
question: Fluent 的 Contours、Turbo 2D Contours、Turbo Averaged Contours 与 Vectors 对话框中，按 Global Range、Auto Range、Clip to Range 三个键查表分别对应什么显示行为？
description: 依据 §52.2.17、§52.2.122、§52.2.123、§52.2.134：Global Range 开（默认）按全域值域、关按所选表面；Auto Range 切换自动/手动并在改变变量选择时重置为 on；Clip 开启不绘超界值，关闭时填充云图/矢量用色标最低/最高色，矢量仅 Auto Range 为 off 时适用。
aliases: [Global Range, Auto Range, Clip to Range, contour range, vector range, Turbo contour range]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.17（Contours Dialog Box）
    lines: "#L160715-#L160725"
  - book: Ansys Fluent User's Guide
    section: §52.2.122（Turbo 2D Contours）
    lines: "#L168560-#L168572"
  - book: Ansys Fluent User's Guide
    section: §52.2.123（Turbo Averaged Contours）
    lines: "#L168632-#L168638"
  - book: Ansys Fluent User's Guide
    section: §52.2.134（Vectors Dialog Box）
    lines: "#L169316-#L169326"
related:
  - "[[Fluent界面显示与图形驱动已知限制]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent二次曲面-Type对应方程与系数写法速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent云图与矢量图-范围显示规则

《Ansys Fluent User's Guide》§52.2.17、§52.2.122、§52.2.123、§52.2.134 分别给出 Contours、Turbo 2D Contours、Turbo Averaged Contours 与 Vectors 对话框的值域及超界值显示规则。本页为 **P-04 查表页**：按“对话框类型 × 控件（Global Range / Auto Range / Clip to Range）”查对应行为。

## 查询对象与口径

- 查询键：四个绘图对话框（Contours、Turbo 2D Contours、Turbo Averaged Contours、Vectors）中的 **Global Range**、**Auto Range**、**Clip to Range**。
- 值：取值范围来源（全域或所选表面）、自动/手动切换及重置行为、超出 Min/Max 的场值是否绘制及如何着色。
- 口径：只列显示语义；着色不等于改写场值。各对话框的适用条件分表列出，不把某一对话框的规则外推到另一对话框。

## 键值表

### Contours（§52.2.17）

| 控件（键） | 对应行为 / 取值 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| Global Range | **on（默认）**：最小值/最大值取整个计算域；**off**：取所选表面上的值域 | — | #L160715-#L160717 |
| Auto Range | 在自动与手动设定显示值域之间切换 | 每次改变 Contours of 的选择时，Auto Range 重置为 **on** | #L160719-#L160721 |
| Clip to Range | 针对 **Filled contours**：选中时超出 Min/Max 的值不绘制云图；未选中时，低于 Min 的值用色标最低色，高于 Max 的值用色标最高色 | — | #L160723-#L160725 |

### Turbo 2D Contours（§52.2.122）

| 控件（键） | 对应行为 / 取值 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| Global Range | **on（默认）**：按整个计算域；**off**：按所选表面 | 与普通云图相同 | #L168560-#L168562 |
| Auto Range | 改变 Contours of 选择时重置为 **on** | — | #L168564-#L168566 |
| Clip to Range | 在 Filled contours 下对超界值的处理与普通云图相同：开启不绘超界值，关闭时用色标最低/最高色显示 | — | #L168570-#L168572 |

### Turbo Averaged Contours（§52.2.123）

| 控件（键） | 对应行为 / 取值 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| Auto Range | 改变 Contours of 选择时重置为 **on** | — | #L168632-#L168634 |
| Clip to Range | 对超界值的规定与 Filled contours 相同：开启不绘超界值，关闭时用色标最低/最高色显示 | — | #L168636-#L168638 |

> 该条目的控件清单未列 Global Range（#L168630-#L168638）；本页不把 Global Range 归给 Turbo Averaged Contours。

### Vectors（§52.2.134）

| 控件（键） | 对应行为 / 取值 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| Global Range | **on（默认）**：最小值/最大值取整个计算域；**off**：取所选表面上的值域 | — | #L169316-#L169318 |
| Auto Range | 切换标量场取值范围（range of scalar field values）的自动/手动设定 | — | #L169320-#L169322 |
| Clip to Range | **on**：不显示超出 Min/Max 的矢量；**off**：范围外的矢量仍显示，并使用色标顶部与底部的颜色 | **仅当 Auto Range 为 off 时适用** | #L169324-#L169326 |

## 未定项与边界

- **云图与矢量图的 Clip 条件不同**：Filled contours 的 Clip 没有“仅 Auto Range off”限定；Vectors 的 Clip 明确只在 Auto Range 为 off 时适用（#L169324-#L169326）。
- 未开启 Clip 时，“用色标极端色显示”是绘图着色规则，不等于把场值本身钳制或改写为极值。
- Turbo Averaged Contours 的条目中没有 Global Range 行（#L168630-#L168638）；不对其 Global Range 行为作推断。
- 本页只收 Global Range、Auto Range、Clip to Range 的显示语义；云图/矢量其他控件、鼠标探测偏差、渲染驱动问题见相关边界页。

## 相关

- [[Fluent界面显示与图形驱动已知限制]]：GUI 显示、渲染与图形驱动限制。
- [[Fluent后处理报告与图形对象已知限制]]：报告与后处理对象的已知显示/口径问题。
- [[Fluent二次曲面-Type对应方程与系数写法速查]]：云图等所依赖的二次曲面定义。
- [[Ansys Fluent User's Guide]]
