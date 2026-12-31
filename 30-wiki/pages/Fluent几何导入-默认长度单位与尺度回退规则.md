---
type: concept
title: Fluent几何导入-默认长度单位与尺度回退规则
question: Fluent Meshing 导入 CAD 时默认按什么长度单位缩放，转移到求解模式后尺度会保持吗？
description: 依据 §1.6.9.1 与 §1.6.4：Import CAD Geometry 的长度单位下拉框默认毫米（mm），按该单位缩放网格；此缩放只在当前 Meshing 会话有效，模型转到求解模式后会恢复为原始 CAD 单位。
aliases: [CAD长度单位, 默认mm, 导入尺度回退, Import CAD Geometry, 网格缩放]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.6.9.1
    lines: "#L11208-#L11234"
  - book: Ansys Fluent User's Guide
    section: §1.6.4
    lines: "#L11050-#L11060"
related: ["[[Fluent文件格式-默认CFF与压缩读写规则]]", "[[Fluent网格读入-悬挂节点自适应网格的限制]]", "[[Fluent几何导入-多匝线圈类表面的切分对策]]", "[[Fluent网格与求解模式切换限制]]", "[[Fluent求解模式与分析能力范围]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent几何导入-默认长度单位与尺度回退规则

> 覆盖：《Ansys Fluent User's Guide》§1.6.9.1 Importing CAD Geometries（#L11208-#L11234）与 §1.6.4 Size-Field Files（#L11050-#L11060）的单位相关限制。页型：P-01 断言页。

## 单点断言

**在 Fluent Meshing 的 `File → Import → CAD...`（Import CAD Geometry 对话框）中，用于导入时缩放网格的长度单位默认是毫米（`mm`）；该缩放只对当前 Meshing 模式会话生效——模型转移到求解模式后，模型单位会恢复为原始 CAD 单位**（§1.6.9.1，`#L11230`、`#L11234`）。

## 依据

- **导入入口**：`File → Import → CAD...` 打开 Import CAD Geometry 对话框（`#L11208`）；对话框提供选择长度单位以对导入网格进行缩放的控件（`#L11230`）。
- **默认值**：长度的 **Scale Mesh on Import** 单位默认选择 **mm**（`#L11230`）。
- **仅 Meshing 会话生效**：原书以 IMPORTANT 明确：导入 CAD 模型按所选长度单位只在 Meshing 模式会话中缩放；当模型转移到求解模式时，模型单位恢复为原始 CAD 单位（`#L11234`）。
- **size-field 配套约束**：若在模型缩放后读入 size-field 文件，应确保该文件适合缩放后的模型（其顶点与缩放后的模型匹配）（`#L11056`）。

## 适用范围与边界

- 本页只断言 **CAD 导入默认单位、缩放的作用域与切换求解模式后的单位回退**（`#L11230`、`#L11234`）；原文未给出其他单位时自动换算的公式、精度或容差，不补充。
- 这不是“全局长度单位偏好”：限制只针对 Import CAD Geometry 的缩放行为（`#L11234`）；模型转入求解模式后的其他切换差异见 [[Fluent网格与求解模式切换限制]] 与 [[Fluent求解模式与分析能力范围]]。
- 相邻导入选项不属于本页断言：CAD Faceting 的 Merge Nodes 默认启用、Refine Faceting Tolerance 默认 0，CFD Surface Mesh 的 Max Size 受包围盒对角线 1/10 限制、失败面网格生成带 `failed` 名称的独立面区等，见 §1.6.9.1（`#L11236-#L11276`），本页不展开。
- §1.6.9.1 对话框截图为 UI 截图，不承载本页结论，不嵌入。

## 相关

- [[Fluent文件格式-默认CFF与压缩读写规则]]：读入/写出的默认格式与压缩约定。
- [[Fluent网格读入-悬挂节点自适应网格的限制]]：读入求解器自适应网格的限制。
- [[Fluent几何导入-多匝线圈类表面的切分对策]]：导入 CAD 时多匝线圈类表面的投影困难与平面切分补救。
- [[Fluent网格与求解模式切换限制]]：网格模式与求解模式切换时的条件与设置失效规则。
- [[Fluent求解模式与分析能力范围]]：求解模式可用的分析与物理模型范围。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
