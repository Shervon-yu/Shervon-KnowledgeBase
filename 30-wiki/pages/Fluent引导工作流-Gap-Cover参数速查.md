---
type: concept
title: Fluent引导工作流-Gap-Cover参数速查
question: Fluent 容忍网格工作流 Create Gap Cover 任务的 Method、Only Between Zones、Resolution Factor、Refine Factor at the Gap、Maximum Number of Island Faces 与 Project Nodes on Edge Features? 各是什么含义或默认值？
description: 用户指南 §4.17 键值速查：Method 默认 Uniform Wrapper；Wrapper Based on Size Field 的间隙=Max Gap Size Factor×局部初始尺寸场；Resolution Factor 范围 0.0625–1、默认 1.0；Refine Factor 越小细化越强；Project Nodes on Edge Features? 默认 No。
aliases: [Gap Cover parameters, Uniform Wrapper, Wrapper Based on Size Field, Resolution Factor, Refine Factor at the Gap, Project Nodes on Edge Features]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.17
    lines: "#L16737-#L16806"
related: ["[[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]", "[[Fluent引导工作流-几何准备参数速查]]", "[[Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系]]", "[[Fluent引导工作流-通配符录入对journal回放的影响]]", "[[FluentWrapping-尺寸下限与孔洞薄缝规则]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Gap-Cover参数速查

> 覆盖：《Ansys Fluent User's Guide》§4.17 Creating Gap Covers（#L16737-#L16806）

## 查询对象与口径

本页是 P-04 查表页，按 **Create Gap Cover** 任务的控件/参数名查其含义、默认值或取值范围（§4.17，`#L16747-#L16789`）。任务的添加位置、数量限制及 Method 可用性（位置前置条件）另见 P-01 页 [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]。

## 键值表

| 键 | 含义/可选值 | 默认值、范围或行为 | 出处 |
|:--|:--|:--|:--|
| Name | gap covering object 名称 | 默认 `gap-cover-1` | `#L16747` |
| Method | `Uniform Wrapper`（默认） | 需给出 **Max Gap Size**，即要封盖间隙的最大宽度 | `#L16751` |
| Method | `Wrapper Based on Size Field` | 使用 Choose Mesh Control Options 中定义的 size controls；需给出 **Max Gap Size Factor**（或保留默认）。要封盖的 gap 尺寸 = gap size factor × local initial size field | `#L16755` |
| Max Gap Size | Uniform Wrapper 下需封盖间隙的最大宽度 | 数值由用户给出（原文未给默认数值） | `#L16751` |
| Max Gap Size Factor | Wrapper Based on Size Field 下与局部初始尺寸场相乘的系数 | 原文说可指定或保留默认值，但未给出默认数值；gap size = factor × local initial size field | `#L16755` |
| Select By | 按 object、label 或 zone name 在列表中选中含 gap 的条目 | 可用 Filter Text 或 Use Wildcard 过滤；通配符规则见 §2.10 | `#L16761-#L16763` |
| Only Between Zones | `Yes` 只封盖不同 boundary zones 之间的 gap；`No` 同时封盖 boundary zone 内部与 boundary zones 之间的 gap | 原文未标默认值；两种取值语义见左 | `#L16765` |
| Resolution Factor | 基于 Max Gap Size（或 Max Gap Size Factor）缩放控制 gap-cover 尺寸的分辨率 | 范围 **0.0625–1**，默认 **1.0**；取值越高越可能部分 gap 未被完全封盖；降低它可减小 wrapper 以在多数情况下足以覆盖 gap | `#L16767` |
| Refine Factor at the Gap | 指定 gap-cover（patch）的细化程度 | **减小该值会增加 patch 的细化程度**；原文未给默认数值 | `#L16769` |
| Maximum Number of Island Faces | 控制 gap cover 生成过程中允许孤立区域（islands）产生的最大面数阈值 | 面数小于该值的 islands 会被移除，只保留更大的；用于减少不想要的 artifacts。原文未给默认数值 | `#L16779` |
| Project Nodes on Edge Features? | `Yes`：粗包面封住 gap 后，将 wrapper 节点吸附到此前定义的所有 edge features，从而更准确封盖 gap；`No`：不吸附 | **默认 `No`**；`Yes` 对大型车辆（如航空航天）可能计算昂贵；No 时拐角处不在几何上的 wrapper faces 会被误标为 gap，Yes 时只标记 gap 处的 wrap faces | `#L16783`、`#L16789` |

## 例外与未定项

- **Method 的可用性依赖任务位置**：若本任务位于 Choose Mesh Control Options 之前，Method **只能**用 Uniform Wrapper（`#L16759`）。这是 P-01 页的单点结论，本表仅记键值。
- **原文未给出的默认数值**：Max Gap Size、Max Gap Size Factor、Only Between Zones、Refine Factor at the Gap、Maximum Number of Island Faces 的默认数值或默认选项在 §4.17 中只写 “keep the default value” 或未标默认；本表不补猜（`#L16751`、`#L16755`、`#L16765`、`#L16769`、`#L16779`）。
- 通配符过滤（`*`、`?`、`[]`、`^`、`|`、`&`）的按键查值见 [[Fluent引导工作流-通配符录入对journal回放的影响]] 相关页；本表不重复展开（`#L16763`）。

## 相关

- [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]：任务位置/数量约束及 Method 可用性（P-01）。
- [[Fluent引导工作流-几何准备参数速查]]：Extract Edges 与多孔区 Nonrectangular 默认值（P-04）。
- [[Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系]]：Contact Patch 的 Offset Distance 与补片厚度关系。
- [[Fluent引导工作流-通配符录入对journal回放的影响]]：Filter Text/Use Wildcard 与通配符语法。
- [[FluentWrapping-尺寸下限与孔洞薄缝规则]]：包面尺寸下限与薄缝规则背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
