---
type: concept
title: Fluent引导工作流-自动检测区域的默认填充与边界层
question: Fluent 容忍网格工作流对自动检测出的区域默认赋予什么体积填充、区域类型和边界层？
description: 用户指南 §4.13：任何自动检测出的区域会被赋予三项默认设置——用 hexcore 单元填充、指定为 fluid 区域、并加入单层棱柱（prism）单元作为边界层。
aliases: [automatically detected regions, hexcore, fluid region, 单层棱柱, Updating Your Region Settings]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.13
    lines: "#L16467-#L16532"
related: ["[[Fluent引导工作流-构造面关联的取值条件]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Fluent引导工作流-Collar-Mesh的定位规则]]", "[[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]", "[[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]", "[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-自动检测区域的默认填充与边界层

> 覆盖：《Ansys Fluent User's Guide》§4.13 Updating Your Region Settings（#L16467-#L16532）

## 定义

**Update Your Region Settings** 任务用于在容错网格工作流中查看和更新已定义区域的属性（《Ansys Fluent User's Guide》§4.13，`#L16467`）。手册原文规定：

> “Any automatically detected regions will be filled with hexcore cells, designated as fluid, and given a single layer of prism cells for boundary layer.”（`#L16469`）

## 判据：自动检测区域的默认属性

| 属性 | 自动检测区域的默认值 | 原文关键词 | 出处 |
|:--|:--|:--|:--|
| Volume Fill（体填充） | **hexcore** 单元 | filled with hexcore cells | `#L16469` |
| Region Type（区域类型） | **fluid**（流体区） | designated as fluid | `#L16469` |
| Boundary Layer（边界层） | **单层棱柱单元**（single layer of prism cells） | given a single layer of prism cells | `#L16469` |

也就是说，只要区域是工作流**自动检测**得到的，在未加其它设置之前，它就已经是一个用 hexcore 填充、类型为 fluid、带单层棱柱边界层的流体区域（`#L16469`）。

## 适用范围与边界

- 该默认约定只针对 **automatically detected regions**（自动检测出的区域）；用户在 Update Your Region Settings 中可对已定义区域修改属性，例如 Region Type（fluid/solid/void）与 Volume Fill（default、tet、hexcore、poly、poly-hexcore 等），以及 Leakage Size（`#L16511-#L16523`）。本页不把自动默认值等同于所有手工配置后的区域取值。
- 存在多个流体区域时，**Main Region** 字段用于标出主流体区域；由于构造面只与主区域关联，多区域尤其是含构造面时必须选对主区域（`#L16471-#L16473`）。
- 对 overset component 区域，Type 限于 fluid 或 void，且这些组件独立划分网格（`#L16481`）。
- 本页只提取“自动检测区域默认属性”这一条；CFD Surface Mesh、区域筛选、批量 Set Type / Set Volume Fill 等界面操作不在本页展开（`#L16477-#L16525`）。

## 相关

- [[Fluent引导工作流-构造面关联的取值条件]]：构造面分解区的识别与 Link to Construction Surface(s)。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：影响区域网格尺寸的 Wrap/Target 场。
- [[Fluent引导工作流-Collar-Mesh的定位规则]]：Overset 的 Create Collar Mesh 定位输入规则（P-01）。
- [[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]：Collar Mesh 的 Total Thickness 默认值与可指定条件（P-01）。
- [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]：后续显式添加边界层时的适用限制。
- [[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]：hexcore 等体填充类型的概念背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
