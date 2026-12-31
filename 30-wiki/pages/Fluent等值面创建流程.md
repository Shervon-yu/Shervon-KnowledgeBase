---
type: concept
title: Fluent等值面创建流程
question: Fluent 的 Iso-Surface 如何创建，需要哪些前提，From Surface/From Zones、Compute、滑块与多等值输入、多面间距与命名怎么操作？
description: Iso-Surface：先初始化或计算/读入 data；Create→Iso-Surface...，Surface of Constant 选变量（可 From Surface/From Zones 限定区域），Compute 得 Min/Max；设 Isovalues（单值、列表或起点/终点/步长）可一次生成多个并命名；新建自动命名 iso-1 等。
aliases: [Iso-Surface, Iso-Surface Dialog Box, Fluent等值面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1.9
    lines: "#L110377-#L110440"
related: ["[[Fluent数据表面类型总览与创建入口速查]]", "[[Fluent等值裁剪表面创建流程]]", "[[Fluent二次曲面表面创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent等值面创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.1.9（#L110377-#L110440）。页型：P-02 操作流程。

## 目标与前提

在指定变量取**恒定值**的单元/位置上显示结果时建 iso-surface。例：按 x、y 或 z 坐标生成等值面得到域在 x、y、z 方向的截面；按压力生成则可在等压面上显示其他变量（#L110379）。可从已有表面或整个域创建，也可限制在指定 cell zone，并可一次建多个按指定值间隔的等值面（#L110379）。

**前提（Important，OCR 中列点无编号）**（#L110381-#L110385）：
- 在**未初始化求解、未执行计算、也未读取 data 文件**之前，不能创建 iso-surface（原文 "cannot create an iso-surface until you have initialized the solution, performed calculations, or read a data file"）。
- case 已初始化后可建等值面并 patch 域，但被 patch 的等值面须**至少推进一个迭代**才正确显示；或者重新打开 Iso-Surface 对话框并点 **Save**。

入口：`Domain → Surface → Create → Iso-Surface...`（Iso-Surface 对话框 p.5535）。

## 步骤（#L110399-#L110439）

1. **Surface of Constant** 下拉选等值化标量变量：先在上列表选所需类别，再在下列表选相关量（变量含义见 Field Function Definitions p.4201）（#L110401）。
2. 可选：若要从**已有表面**生成子集等值面（如另一表面上的常 x、温度、压力等值面），在 **From Surface** 列表选该表面；若要限定 cell zone，在 **From Zones** 列表选 zone。
   - 不选 From Surface：在**整个域**做等值化；不选 From Zones：不限制 cell zone，贯穿整个域（#L110403-#L110407）。
3. 点 **Compute** 计算所选标量场在域内或所选表面上的最小值与最大值，显示在 **Min、Max** 字段（#L110409）。
4. 设等值（两法；第二法可在单个 iso-surface 中定义**多个**等值）（#L110411-#L110423）：
   - **滑块**：左键移动滑块交互设等值，Iso-Values 字段自动更新；同时在图形窗口创建**临时**等值面供预览。**Important**：虽已显示但只是临时面，选定值后须点 **Create** 才真正创建。
   - **直接输入**：在 **Iso-Values** 字段输入等值，多个值以空白分隔。多个等值封装在**同一个 iso-surface** 中，不能在该结果内选择子面（原文 "you cannot select subsurfaces within the resulting iso-surface"）。
5. 可选：增大 **Surfaces** 个数以一次建多个面；指定等值面之间的 **Spacing**（#L110425-#L110427）。
6. 可选 **New Surface Name**：默认名 = 表面类型 + 新表面 ID（如 `z-coordinate-6`）；输入名与已有表面同名时 Fluent 自动改用默认名（#L110429）。名称须**字母开头**（#L110431-#L110433）。建多个 iso-surface 时，所列名称后**追加按指定间距递增的等值**（#L110435）。
7. 点 **Create**；新表面名加入对话框的 From Surface 列表。点 **Manage...** 打开 Surfaces 对话框（p.5663）管理/删除（#L110437-#L110439）。

## 边界与未定项

- 新表面的伪线/光照与 2D 侧视消失等通用显示注意见 [[Fluent数据表面类型总览与创建入口速查]]（#L109839-#L109843）。
- 等值面可作 §39.1.11 Transform 的输入，但 Transform 对用户自建表面（line/point/iso-surface 等）不可用，见 [[Fluent表面变换与表达式体创建流程]]（#L110523）。
- 原文 Figure 39.18 为对话框截图，不引（#L110387-#L110395）；本文未给出等值面创建失败/精度诊断，不扩充。
- 原文 Important 列表项 OCR 缺圆点编号（#L110381-#L110385），内容按原文保留。

## 相关

- [[Fluent数据表面类型总览与创建入口速查]]
- [[Fluent等值裁剪表面创建流程]]
- [[Fluent二次曲面表面创建流程]]
- [[Ansys Fluent User's Guide]]
