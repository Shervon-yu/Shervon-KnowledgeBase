---
type: concept
title: Fluent引导工作流-Gap-Cover任务的位置与方法约束
question: Fluent 容忍网格工作流的 Create Gap Cover 任务必须在什么位置添加、数量上限是多少，Method 可用性如何随位置变化？
description: 用户指南 §4.17：Create Gap Cover 仅能在 Describe Geometry and Flow 之后、Generate the Surface Mesh 之前添加且全工作流只有一个；位于 Choose Mesh Control Options 之前时 Method 仅 Uniform Wrapper，之后才可用 Wrapper Based on Size Field。
aliases: [Create Gap Cover placement, Uniform Wrapper, Wrapper Based on Size Field, gap cover task constraints]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.17
    lines: "#L16737-#L16806"
related: ["[[Fluent引导工作流-Gap-Cover参数速查]]", "[[Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系]]", "[[Fluent引导工作流-倾斜环形开口的封盖限制]]", "[[Fluent引导工作流-自动检测区域的默认填充与边界层]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[FluentWrapping-尺寸下限与孔洞薄缝规则]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Gap-Cover任务的位置与方法约束

> 覆盖：《Ansys Fluent User's Guide》§4.17 Creating Gap Covers（#L16737-#L16806）

## 定义

若几何中存在额外的缝隙或开口，可用 **Create Gap Cover** 任务在生成表面网格前把这些 gap 封盖住（《Ansys Fluent User's Guide》§4.17，`#L16739`）。该任务有两个 Method：**Uniform Wrapper**（默认）与 **Wrapper Based on Size Field**（`#L16749-#L16751`）。

## 单点断言：位置、数量与由位置决定的方法可用性

**Create Gap Cover 只能在 Describe Geometry and Flow 任务之后、Generate the Surface Mesh 任务之前添加，且整个工作流只允许一个 Create Gap Cover 任务；若该任务位于 Choose Mesh Control Options 之前，Method 只能使用 Uniform Wrapper**（`#L16743`、`#L16759`）。

| 任务在 workflow 中的位置 | 可选 Method | 依据 |
|:--|:--|:--|
| Describe Geometry and Flow **之后**、Choose Mesh Control Options **之前** | **仅 Uniform Wrapper**（需 Max Gap Size） | `#L16743`、`#L16759`、`#L16751` |
| Choose Mesh Control Options **之后**、Generate the Surface Mesh **之前** | **Uniform Wrapper** 或 **Wrapper Based on Size Field** | `#L16751`、`#L16759` |
| Choose Mesh Control Options 之前 | 不得选 Wrapper Based on Size Field，因该法使用 Choose Mesh Control Options 中定义的 size controls | `#L16751`、`#L16759` |

**为什么受位置约束**：Wrapper Based on Size Field 要使用 **Choose Mesh Control Options** 任务中定义的尺寸控制（size controls）；任务若排在该任务之前，这些尺寸控制尚不可用，因此只允许 Uniform Wrapper（`#L16751`、`#L16759`）。

## 适用范围与边界

- **数量上限**：整个工作流仅一个 Create Gap Cover 任务（`#L16743`）；原文没有给出多个同类任务叠加的例外。
- **位置窗口**：必须在 Describe Geometry and Flow 之后且 Generate the Surface Mesh 之前（`#L16743`）；不是可放在 workflow 任意位置的通用任务。
- 两个 Method 的定义仅用于说明可用性：Uniform Wrapper 用 **Max Gap Size**；Wrapper Based on Size Field 用 **Max Gap Size Factor**，封盖间隙尺寸 = factor × 局部初始尺寸场（`#L16751`、`#L16755`）。各参数的默认值、范围与行为属按键查值，见 [[Fluent引导工作流-Gap-Cover参数速查]]（P-04）。
- 本页只回答问题所述位置/数量/方法可用性；封盖操作步骤、Select By/Filter 等界面操作不在本页单点结论内（`#L16747-#L16791`）。

## 相关

- [[Fluent引导工作流-Gap-Cover参数速查]]：Method 与各参数键值、默认值与未定项（P-04）。
- [[Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系]]：Contact Patch 的 Offset Distance 与双倍加厚规则。
- [[Fluent引导工作流-倾斜环形开口的封盖限制]]：封盖任务对倾斜环形开口的不支持与手动处理。
- [[Fluent引导工作流-自动检测区域的默认填充与边界层]]：封盖/识别后的区域默认属性。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：Wrapper Based on Size Field 所依赖的尺寸场选择（P-05）。
- [[FluentWrapping-尺寸下限与孔洞薄缝规则]]：包面捕获薄缝/孔洞的尺寸规则背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
