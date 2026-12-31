---
type: concept
title: Fluent容忍网格工作流-Extract-Edges的Auto阈值
question: Fluent 容忍网格工作流中 Extract Edges 的 Automatic 在什么对象规模下自动提取特征边，超过后会怎样？
description: 用户指南 §4.2：Extract Edges 设为 auto 时，仅当 meshing objects 数量少于 10,000 才从 CAD 几何提取特征边；超过该上限不提取任何边。恰好等于 10,000 的情形原文未说明。
aliases: [Extract Edges, auto edge extraction, 10,000 meshing objects, 特征边提取阈值]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.2
    lines: "#L14924-#L15808"
related: ["[[Fluent引导工作流-几何准备参数速查]]", "[[Fluent引导工作流-局部加密面区的保留与删除条件]]", "[[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Fluent对象表面网格-两条建网工作流]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent容忍网格工作流-Extract-Edges的Auto阈值

> 覆盖：《Ansys Fluent User's Guide》§4.2 Importing CAD Geometries and Managing CAD Parts（#L14924-#L15808）

## 单点断言

**Extract Edges 设为 `auto` 时，只有 meshing objects 数量小于 10,000 才从 CAD 几何提取边；当数量超过该上限时，不提取任何边**（《Ansys Fluent User's Guide》§4.2，`#L15330`；Object Settings 的同一字段在 `#L15392-#L15398` 复述）。

Extract Edges 字段用来决定如何从 CAD 几何提取边，取值为 auto、yes 或 no（`#L15330`）。

## 判据与阈值

| meshing objects 数量 | Extract Edges = auto 的行为 | 出处 |
|:--|:--|:--|
| **少于 10,000** | 从 CAD 几何提取边 | `#L15330`、`#L15392` |
| **超过该上限（大于 10,000）** | 不提取任何边 | `#L15330`、`#L15392-#L15398` |
| **恰好等于 10,000** | 原文只写 “less than 10,000” 与 “exceeds this limit”，未说明等于时的行为 | `#L15330` |

上述判据在 Custom meshing objects 的说明中重复出现（`#L15392-#L15398`），两处数值一致：**10,000**。

## 适用范围与边界

- **仅适用于 `auto` 取值**。`yes` 与 `no` 是另外两个可选值，其行为、以及 `Feature Extraction Angle` 默认值属按键查值，分别见 [[Fluent引导工作流-几何准备参数速查]]（`#L15330`、`#L15402`）。
- 计数的键是 **meshing objects 的数量**，不是 CAD 文件数、面数或单元数（`#L15330`）。
- 阈值来自原文，未给出随模型大小、内存或版本变化的换算；本页不外推其它阈值（`#L15330`）。
- 对 `auto` 的这组数值，原文两次出现（Per-Part 与 Custom/Create Object 设置），未见例外说明（`#L15330`、`#L15392`）。

## 相关

- [[Fluent引导工作流-几何准备参数速查]]：Extract Edges 三种取值、Feature Extraction Angle 默认值，以及多孔区 Nonrectangular 的默认参数（P-04 查表页）。
- [[Fluent引导工作流-局部加密面区的保留与删除条件]]：Add local refinement 与 Offset Surface 对局部加密面区的影响。
- [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]：自动生成的 soft/BOI 尺寸控制示例。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：特征边与尺寸场的配合关系。
- [[Fluent对象表面网格-两条建网工作流]]：object-based 表面网格的两种工作流背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
