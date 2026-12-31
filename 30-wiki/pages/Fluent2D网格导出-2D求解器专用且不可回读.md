---
type: concept
title: Fluent2D网格导出-2D求解器专用且不可回读
question: Fluent 2D meshing workflow 写出的 2D mesh 文件供什么求解器使用，能否再读回该工作流？
description: 依据 §5.1.8：2D meshing workflow 位于普通 Fluent meshing 环境，不能直接切到 2D solver，须写出仅供 2D solver 的 special 2D mesh；该文件不能读回 2D meshing workflow；写出后仍可继续加任务或检查诊断。
aliases: [2D mesh export, special 2D mesh, Write 2D Mesh, 2D solver file]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.1
    lines: "#L17739-#L18146"
  - book: Ansys Fluent User's Guide
    section: §5.1.8
    lines: "#L18131-#L18141"
related: ["[[Fluent2D网格工作流-求解器自动米制缩放]]", "[[Fluent表面网格生成-几何投影与多线程互斥]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent2D网格导出-2D求解器专用且不可回读

> 覆盖：《Ansys Fluent User's Guide》§5.1.8（#L18131-#L18141）

## 单点断言

2D meshing workflow 写出的是**仅供 2D solver 使用的 special 2D mesh file**，且该文件**不能读回 2D meshing workflow**；工作流本身运行在普通（3D）Fluent meshing 环境中，不能由此直接切换到 2D Fluent solver（§5.1.8 #L18133、#L18139）。

## 依据

- **导出任务**：在导出任务中可指定 `File Name` 或使用默认名（默认名基于已导入 CAD 文件名），点击 `Write 2D Mesh` 写出（#L18135）。
- **不可回读**：原文明确写出写出的 special 2D mesh 文件不能读回 2D meshing workflow（#L18139）。
- **导出后仍可继续工作流**：写出后可继续向 workflow 添加任务或进行 mesh checking / diagnostics（#L18141）。

## 适用范围与边界

- “仅供 2D solver”和“不能读回”只限定于该 special 2D mesh 文件与 2D meshing workflow；不要外推为 Fluent solver 不能读取该文件，或其他来源/格式的网格均不能读回（#L18133、#L18139）。
- 若生成后还要细化表面网格，应走 [[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]] 的回退分支，不能靠把已导出的 2D mesh 直接读回工作流。
- 求解器侧长度自动缩放见 [[Fluent2D网格工作流-求解器自动米制缩放]]；导出不是该缩放发生的步骤。

## 相关

- [[Fluent2D网格工作流-求解器自动米制缩放]]：传给求解器时的长度口径。
- [[Fluent表面网格生成-几何投影与多线程互斥]]：导出前的表面网格生成任务。
- [[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]]：导出前需追加局部尺寸时的回退流程。
- [[Ansys Fluent User's Guide]]：§5.1.8 原文。
