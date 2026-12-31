---
type: concept
title: Fluent2D网格工作流-CAD单位选择原则
question: Fluent 2D meshing workflow 导入 CAD 时应按什么原则选择单位？
description: 依据 §5.1.1：导入 CAD 时应选择使网格最小尺寸量级为 1 的长度单位；工作流传给求解器时会自动缩放为米，不必按求解器单位另选。
aliases: [CAD units, 2D meshing workflow units, CAD 单位选择]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.1
    lines: "#L17739-#L18146"
  - book: Ansys Fluent User's Guide
    section: §5.1.1（Units 与求解器缩放）
    lines: "#L17797-#L17797"
related: ["[[Fluent2D网格工作流-求解器自动米制缩放]]", "[[Fluent2D网格导入-格式平台与路由限制]]", "[[Fluent2D网格尺寸控制-曲率与邻近默认参数]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent2D网格工作流-CAD单位选择与求解器米制缩放"]
updated: 2026-12-31
---

# Fluent2D网格工作流-CAD单位选择原则

> 覆盖：《Ansys Fluent User's Guide》§5.1.1 的 Units 口径（#L17797）

## 单点断言

2D meshing workflow 导入 CAD 时，应选择使**网格最小尺寸在数值上量级为 1** 的长度单位（§5.1.1 #L17797）。

## 依据

- 手册给出的选择原则是让建模时预计的最小网格尺寸落在 1 附近（#L17797）。
- 工作流转入 Fluent 求解器时会把网格自动缩放为米；因此这里的单位选择服务于 meshing 阶段的工作尺度，不是要求事先选成求解器长度单位（#L17797）。换算关系单列于 [[Fluent2D网格工作流-求解器自动米制缩放]]。

## 适用范围与边界

- 这是工作流 CAD 导入的单位选择建议；原文未列出可选单位清单、换算系数或精度要求。
- 求解器侧显示、报告单位以及导出网格后的其他操作，不由本页外推（#L17797）。

## 相关

- [[Fluent2D网格工作流-求解器自动米制缩放]]：传给求解器时自动缩放到米。
- [[Fluent2D网格导入-格式平台与路由限制]]：导入格式、Import Route 与平台限制。
- [[Fluent2D网格尺寸控制-曲率与邻近默认参数]]：决定网格尺寸的曲率与邻近控制。
- [[Ansys Fluent User's Guide]]：§5.1.1 原文。
