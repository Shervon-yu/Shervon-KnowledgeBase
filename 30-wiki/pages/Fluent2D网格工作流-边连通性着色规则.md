---
type: concept
title: Fluent2D网格工作流-边连通性着色规则
question: Fluent 2D meshing workflow 更新任务后，不同边连通性分别用什么颜色显示？
description: 依据 §5.1 导语：2D meshing workflow 更新任务后，画出的边按邻接连通性着色——邻接 1 个面为红、同一面两侧为青、两侧为两个不同面为黑、连接 3 个面为品红、连接 4 个面为黄。
aliases: [edge connectivity colors, 2D workflow edge colors, 边连通性着色]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.1
    lines: "#L17739-#L18146"
  - book: Ansys Fluent User's Guide
    section: §5.1（边连通性着色）
    lines: "#L17743-#L17755"
related: ["[[Fluent2D网格导入-格式平台与路由限制]]", "[[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]]", "[[Fluent网格显示-框选方向决定包含与接触]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent2D网格工作流-边连通性着色规则

> 覆盖：《Ansys Fluent User's Guide》§5.1 导语（#L17743-#L17755）

## 查询对象与口径

查询 2D meshing workflow 更新任务后绘图窗口中**边的显示颜色**。颜色编码由边邻接的面数及其两侧是否为同一面决定（#L17743-#L17755），不是质量等级。

## 键值表

| 键：边的邻接连通性 | 显示颜色（#L17743-#L17755） |
|---|---|
| 邻接 1 个面（边界边） | 红色（red） |
| 同一面位于边的两侧 | 青色（cyan） |
| 两侧为两个不同面 | 黑色（black） |
| 邻接 3 个面 | 品红（magenta） |
| 邻接 4 个面 | 黄色（yellow） |

## 未定项

- 原文只列上述面邻接数与颜色对应；未给出其他连通数（如 2 个以上非共面组合）的颜色，也未给颜色 RGB 数值（#L17743-#L17755）。
- 该着色发生在工作流任务更新之后；其他显示模式下的颜色规则不在本段（#L17743）。

## 相关

- [[Fluent2D网格导入-格式平台与路由限制]]：工作流起点 Load CAD Geometry 的格式与路由限制。
- [[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]]：后续工作流任务顺序。
- [[Fluent表面网格生成-几何投影与多线程互斥]]：表面网格任务选项。
- [[Ansys Fluent User's Guide]]：§5.1 原文。
