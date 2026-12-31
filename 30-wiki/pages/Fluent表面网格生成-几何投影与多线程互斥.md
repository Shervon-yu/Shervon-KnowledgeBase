---
type: concept
title: Fluent表面网格生成-几何投影与多线程互斥
question: Fluent 2D meshing workflow 生成初始表面网格时，Generate Quads、Split Quads、Project on Geometry 与多线程的默认值和互斥关系是什么？
description: 依据 §5.1.7：启用 Generate Quads 后 Split Quads 不可用；Project on Geometry 与多线程互斥；Enable Multi Threading 默认启用、线程数默认 4；投影到几何时不能多线程。
aliases: [Generate Quads, Split Quads, Project on Geometry, Enable Multi Threading]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.1
    lines: "#L17739-#L18146"
  - book: Ansys Fluent User's Guide
    section: §5.1.7
    lines: "#L18101-#L18117"
related: ["[[Fluent2D网格尺寸控制-曲率与邻近默认参数]]", "[[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]]", "[[Fluent2D网格导出-2D求解器专用且不可回读]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表面网格生成-几何投影与多线程互斥

> 覆盖：《Ansys Fluent User's Guide》§5.1.7（#L18101-#L18117）

## 查询对象与口径

查询 Generate the Surface Mesh 任务的 **四边形、几何投影、多线程** 选项。任务目标是在导入几何对象上生成共形连通表面网格（或重划全部/部分导入表面网格），在很多情况下默认值即可（#L18103）。

## 键值表

| 键（控件） | 取值/默认 | 行为与互斥（#L18105-#L18117） |
|---|---|---|
| Generate Quads? | 可选启用/禁用 | 决定初始表面网格是否生成四边形单元 |
| Split Quads? | 仅在 Generate Quads? 未启用时可用 | 启用 Generate Quads? 后该选项**不再可用** |
| Project on Geometry | 可选启用/禁用 | 决定表面网格完成后是否把网格节点投影回原 CAD 模型；启用几何投影时，多线程选项不可用（原文 L18111 写 “not available when multi-threading”；L18117 明确 projecting onto geometry 时多线程不可用） |
| Enable Multi Threading | **默认启用** | 决定是否用多线程生成初始表面网格；启用时可用 Number of Multi Threads；投影到几何时该选项不可用 |
| Number of Multi Threads | 启用多线程时可设；**默认 4** | 仅在 Enable Multi Threading 启用时生效 |

## 未定项

- 原文未给 Generate Quads?、Split Quads?、Project on Geometry 的默认勾选状态；不要补猜（#L18105-#L18111）。
- 原文未给线程数除默认 4 以外的上限/推荐值（#L18117）。

## 相关

- [[Fluent2D网格尺寸控制-曲率与邻近默认参数]]：生成表面网格所用的尺寸控制。
- [[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]]：必须在此任务之前完成局部尺寸添加。
- [[Fluent2D网格导出-2D求解器专用且不可回读]]：表面网格后续导出任务的约束。
- [[Ansys Fluent User's Guide]]：§5.1.7 原文。
