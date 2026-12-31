---
type: concept
title: Fluent2D局部尺寸-添加与生成表面网格后的追加流程
question: Fluent 2D meshing workflow 中怎样加入 Add Local Sizing；已经生成表面网格后还要局部尺寸控制时按什么顺序补救？
description: 依据 §5.1.5：Add Local Sizing 必须在 Generate Initial Surface Mesh 之前加入；默认不添加，局部控件可为多个子任务。已生成表面网格后须回退并编辑至少一个已有局部控件，或重新导入几何后更新任务。
aliases: [Add Local Sizing, local size control, 局部尺寸控制, 2D meshing workflow]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.1
    lines: "#L17739-#L18146"
  - book: Ansys Fluent User's Guide
    section: §5.1.5
    lines: "#L17977-#L18031"
related: ["[[Fluent2D网格尺寸控制-曲率与邻近默认参数]]", "[[Fluent表面网格生成-几何投影与多线程互斥]]", "[[Fluent2D网格工作流-边连通性着色规则]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent2D局部尺寸-添加时机限制"]
updated: 2026-12-31
---

# Fluent2D局部尺寸-添加与生成表面网格后的追加流程

> 覆盖：《Ansys Fluent User's Guide》§5.1.5（#L17977-#L18031）

## 目标与前提

在 2D meshing workflow 中为不同 zone 或不同参数添加局部尺寸控制。正常加入点是 **Generate Initial Surface Mesh 之前**；`Add Local Sizing` 必须在工作流顺序上先于该表面网格生成任务（§5.1.5 #L17979）。

## 有序步骤

1. **进入 Add Local Sizing 任务**：任务询问 `Would you like to add local sizing?`，默认回答为 **no**（#L17981）。
2. **需要添加时选择 yes 并更新**：选择 yes 后点击 `Update` 进入该任务的子任务；不需要则保持 no 并 `Update` 进入下一任务（#L17981）。
3. **配置一个或多个局部控件**：可按需添加多个局部尺寸控件，分别作用于不同 zone 和/或不同参数；它们在父任务下以 sub-tasks 出现（#L18025）。具体 Size Control Type 与字段不在本流程展开。
4. **在生成初始表面网格前完成并继续**：确认局部控件后继续执行后续 `Generate Initial Surface Mesh`；若该任务已经完成，不能再把 `Add Local Sizing` 作为普通未执行任务直接追加（#L17979、#L18031）。
5. **已完成表面网格后才需补加时（回退分支）**：回退并编辑至少一个已有的局部尺寸控件，才能在图形窗口与对象列表中正确看到并使用可用几何对象（#L18031）。
6. **回退分支的替代做法**：重新导入几何，然后更新 `Add Local Sizing` 任务（#L18031）。

## 完成判据与注意

- 完成后的任务顺序必须是 `Add Local Sizing` 在 `Generate Initial Surface Mesh` 之前（#L17979）。
- “回退并编辑至少一个已有控件”是已有表面网格后追加局部控件的操作要求，不表示新控件可以脱离工作流顺序直接生效（#L18031）。
- 局部控件与全局曲率/邻近尺寸控制的关系见 [[Fluent2D网格尺寸控制-曲率与邻近默认参数]]；紧接着的表面网格生成互斥项见 [[Fluent表面网格生成-几何投影与多线程互斥]]。

## 相关

- [[Fluent2D网格尺寸控制-曲率与邻近默认参数]]：全局尺寸控制及局部控件叠加规则。
- [[Fluent表面网格生成-几何投影与多线程互斥]]：后续表面网格生成选项。
- [[Fluent2D网格工作流-边连通性着色规则]]：工作流任务后的边连通性着色。
- [[Ansys Fluent User's Guide]]：§5.1.5 原文。
