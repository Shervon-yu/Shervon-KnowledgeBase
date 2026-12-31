---
type: concept
title: Fluent区域分区与压印表面创建流程
question: Fluent 的 Zone、Partition、Imprint 三类表面如何创建，各选项含义及命名、单位方面有哪些注意事项？
description: Zone、Partition 与 Imprint 表面创建：Zone 由区域自动产生（Reset-zone-surfaces 可重建）；Partition 选 Interior/External、Cells 或 Interior Faces 并保留边界名；Imprint 将 STL/Mesh/Case 文件压印生成表面。含命名规则、对话框选项与网格导入后的注意事项。
aliases: [Zone Surfaces, Partition Surfaces, Imprint Surfaces, Fluent区域表面, Fluent分区表面, Fluent压印表面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1.1–§39.1.3
    lines: "#L109845-#L109969"
related: ["[[Fluent数据表面类型总览与创建入口速查]]", "[[Fluent表面分组编辑优先级与统计速查]]", "[[Fluent点结构点与线耙表面创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent区域分区与压印表面创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.1.1–§39.1.3（#L109845-#L109969）。页型：P-02 操作流程。

## 目标与前提

三类表面用途不同：Zone 表面用于在边界上显示结果（如入口/出口速度云图、壁面温度云图）；Partition 表面用于并行时显示网格分区边界两侧数据（见 Parallel Processing p.4327、Mesh Partitioning and Load Balancing p.4349）；Imprint 表面用于显示比简单点/面更复杂的自定义区域（如大几何中的小部分，见 §39.1 前文 #L109797-#L109843）。**表面名须以字母开头**，否则 Fluent 拒绝（各对话框 Important）。

## A. Zone Surface（#L109845-#L109877）

1. 入口：`Domain → Surface → Create → Zone...`（Zone Surface 对话框 p.5697）。
2. 在 **Zone** 列表选择 zone(s)。
3. 若不要默认名，在 **New Surface Name** 输入新名。
   - 默认名 = 对应 zone 名；若已有同名表面，Fluent 用 zone-surface 前缀分配唯一名（如 `zone-surface-6`）。
   - 输入的新名若与已有表面同名，同样自动改为唯一名（如 `zone-surface-7`）。
   - 名称须以字母开头（其他字符或数字开头被拒）。
   - **多选 zone 时不能自选名**，Fluent 自动给各表面与 zone 相同的名字。
4. 点 **Create**，新名加入对话框 Surfaces 列表。要删除/管理表面点 **Manage...**（Surfaces 对话框 p.5663，见 §39.1.13 / 本批 P-04 页）。
- 补充：所有边界 face zone 通常**自动**有 zone surface，无需自建；只有误删后才需重建（#L109847）。TUI 命令 `surface/reset-zone-surfaces` 重置 case 表面列表，重建缺失的 surface zones（#L109849）。

## B. Partition Surface（#L109881-#L109917）

1. 入口：`Domain → Surface → Create → Partition...`（Partition Surface 对话框 p.5599）。
2. **Partitions** 组指定相邻两分区：**Int Part** = 内部（所关注）分区 ID，**Ext Part** = 相邻外部（边界）分区 ID。对话框显示分区 ID 最小/最大值：最小恒为 0，最大=处理器数−1；分区多于两个时，每个内部区与多个外部区相邻，用 Int/Ext Part 选择任一边界。
3. **Options** 组决定表面包含内部/外部的面还是单元（勾选/清除 Cells 与 Interior）：

| Cells | Interior | 表面内容 |
|:---|:---|:---|
| 勾 | 勾 | 分区边界“内部侧”的单元 |
| 勾 | 不勾 | 分区边界“外部侧”的单元 |
| 不勾 | 勾 | 边界上的面，面值反映内部单元数据 |
| 不勾 | 不勾 | 边界上的面，面值反映外部单元数据 |

4. 可选 **New Surface Name**：默认名 = 表面类型 + 新表面 ID（如 `partition-surface-6`）；若输入名与已有表面同名，Fluent 自动改用默认名。名称须以字母开头。
5. 点 **Create**；新表面名加入 Surfaces 列表。点 **Manage...** 管理。

## C. Imprint Surface（#L109919-#L109969）

1. 入口：`Domain → Surface → Create → Imprint...`（Imprint Surface 对话框 p.5528）。
2. 点 **Read**，在 Select File 对话框选几何文件（**.stl、.msh 或 .cas**）；指定网格创建所用单位（**默认 meters**）。
3. 点 **OK** 上传，文件名出现在 Imported Surface 对话框。
4. 在 **From Zones** 选择几何所在 zone。**Note**：不指定 zone 时 Fluent 在整个域压印，大网格可能很耗时。
5. 在 **New Surface Name** 输入表面名；默认名 `<orig-name>(imprint)<id>`。
6. 点 **Create**。新表面加入 Surfaces 列表，可在对话框点 Manage... 管理。

### 结果与边界（#L109955-#L109969）

- 压印后生成与导入表面重合的后处理表面；原表面落在域外部分**不产生面片**（#L109955）。
- 可在其上作云图、矢量图、面积分等，但若原表面边缘不与网格边缘重合，压印面边缘可能**不与原表面重合**，边缘附近有畸变（Figure 39.5 示意图不引，#L109955-#L109963）。
- **Important**：确保 imprint surface 与 case file 的单位和缩放一致（#L109967）。
- 若需从**多个不连通**源表面建压印面，最好为每个源表面分别建 imprint surface，必要时创建后再分组（分组见 §39.1.13 / [[Fluent表面分组编辑优先级与统计速查]]，#L109969）。

## 例外 / 未定项

- 原文 Figure 39.1/39.3/39.4/39.5 为界面或示例截图，不引。
- 章节导言（#L109787）称表面名可用字母或下划线开头，但本三节对话框 Important 只接受字母开头；属原文口径差异，创建时按更严的“字母开头”执行。

## 相关

- [[Fluent数据表面类型总览与创建入口速查]]
- [[Fluent表面分组编辑优先级与统计速查]]
- [[Fluent点结构点与线耙表面创建流程]]
- [[Ansys Fluent User's Guide]]
