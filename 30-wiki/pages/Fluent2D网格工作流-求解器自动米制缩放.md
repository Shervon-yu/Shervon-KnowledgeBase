---
type: concept
title: Fluent2D网格工作流-求解器自动米制缩放
question: Fluent 2D meshing workflow 生成的网格传给求解器时，长度单位是否自动换算为米？
description: 依据 §5.1.1：2D meshing workflow 的网格传给 Fluent 求解器时会自动缩放为米；工作流中的 CAD 单位与求解器米制之间无需另行手工换算。
aliases: [automatic scaling to meters, 2D workflow solver units, 米制缩放]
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
related: ["[[Fluent2D网格工作流-CAD单位选择原则]]", "[[Fluent2D网格导出-2D求解器专用且不可回读]]", "[[Fluent2D网格导入-格式平台与路由限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent2D网格工作流-CAD单位选择与求解器米制缩放"]
updated: 2026-12-31
---

# Fluent2D网格工作流-求解器自动米制缩放

> 覆盖：《Ansys Fluent User's Guide》§5.1.1 的求解器缩放口径（#L17797）

## 单点断言

2D meshing workflow 生成的网格在传给 Fluent 求解器时，会**自动缩放为米**（§5.1.1 #L17797）。

## 依据

- 手册说明工作流中建立的网格进入 Fluent solver 时自动 scale to meters（#L17797）。
- 因此 CAD 导入单位与求解器米制之间的换算由该传递步骤承担；工作流中无需先手工把 CAD 换算成米（#L17797）。

## 适用范围与边界

- 只陈述工作流向求解器传递网格时的自动缩放；原文未给缩放系数、精度或对任意导出格式的保证。
- 导出文件的任务约束见 [[Fluent2D网格导出-2D求解器专用且不可回读]]；导入时的单位选择建议见 [[Fluent2D网格工作流-CAD单位选择原则]]，两者是不同环节。

## 相关

- [[Fluent2D网格工作流-CAD单位选择原则]]：导入 CAD 时怎样选单位。
- [[Fluent2D网格导出-2D求解器专用且不可回读]]：导出 2D solver 专用网格的任务约束。
- [[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]]：局部尺寸任务的工作流顺序。
- [[Ansys Fluent User's Guide]]：§5.1.1 原文。
