---
type: concept
title: Fluent二次曲面表面创建流程
question: Fluent 的 Quadric Surface 对话框如何用二次函数系数创建线、圆、平面、球或一般二次曲面，各类型输入项与命名规则是什么？
description: Surface→Create→Quadric...。2D 提供 line、circle、quadric；3D 提供 plane、sphere、quadric。Sphere 输中心坐标与半径；所有输入为 SI 单位；Quadric 用方程系数输入，创建后参数不可再 Update。
aliases: [Quadric Surface, Quadric surface dialog, Fluent二次曲面, Fluent圆面球面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1.8
    lines: "#L110339-#L110376"
related: ["[[Fluent平面表面创建流程]]", "[[Fluent数据表面类型总览与创建入口速查]]", "[[Fluent等值面创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent二次曲面表面创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.1.8（#L110339-#L110376）。页型：P-02 操作流程。

## 目标与前提

用于在**线（2D）、平面（3D）、圆（2D）、球（3D）或一般二次曲面**上显示数据：直接输入定义它的二次函数系数来显式指定表面（#L110341）。线/面的其他创建方法见 [[Fluent点结构点与线耙表面创建流程]]、[[Fluent平面表面创建流程]]（#L110341 指引）。

入口：`Domain → Surface → Create → Quadric...`（Quadric Surface 对话框 p.5618）。

## 步骤（#L110353-#L110375）

1. **选类型**：Type 下拉——**3D**：Plane、Sphere、(general) Quadric；**2D**：Line、Circle、Quadric。
2. **在 SI 单位下指定定义方程**：
   - **Line（2D）/ Plane（3D）**：表面为域中满足该方程的所有点。在 Type 右侧字段输入 **ix**（x 项系数）、**iy**（y 项系数）、**iz**（z 项系数）与 **distance**（线/平面到原点的距离）；点 Quadric Function 下的 **Update** 后，二次函数系数显示会反映所输值（#L110359）。
   - **Circle（2D）/ Sphere（3D）**：满足 $(x-x_0)^2+(y-y_0)^2+(z-z_0)^2=r^2$ 的所有点。输入 **x0、y0、z0**（圆心/球心坐标）与 **r**（半径）；点 **Update** 后系数显示随之更新（#L110361）。
   - **Quadric（一般二次曲面）**：满足一般二次函数的所有点。在 **Quadric Function** 框直接输入各项系数：$x^2、y^2、z^2、xy、yz、zx、x、y、z$ 的系数及常数项；并在 Type 右侧设值（原文字段名/取值因 OCR 缺，OCR 待核）。**注意：选此类型时 Update 按钮被禁用**（#L110363）。
3. 可选 **New Surface Name**：默认名 = 表面类型 + 新表面 ID（如 `sphere-slice-7`、`quadric-slice-10`）；输入名与已有表面同名时，Fluent 自动改用默认名（#L110367）。
   - **Important**：名称须以**字母**开头，否则拒绝（#L110369-#L110371）。
4. 点 **Create**；要删除/管理表面点 **Manage...**（Surfaces 对话框 p.5663，#L110373-#L110375）。

## 边界与未定项

- 原文一般二次函数式的显式展开式与 Type 右侧字段名在 OCR 中丢失（#L110353、#L110363），无法可靠转写；以上只记录可辨认的术语与操作。**OCR 待核**。
- 原文 Figure 39.17 为对话框截图，不引（#L110343-#L110351）。

## 相关

- [[Fluent平面表面创建流程]]
- [[Fluent数据表面类型总览与创建入口速查]]
- [[Fluent等值面创建流程]]
- [[Ansys Fluent User's Guide]]
