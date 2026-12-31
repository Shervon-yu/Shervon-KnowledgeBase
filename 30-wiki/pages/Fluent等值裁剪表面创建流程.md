---
type: concept
title: Fluent等值裁剪表面创建流程
question: Fluent 的 Iso-Clip 如何把已有表面裁剪到某标量的取值范围内，有哪些前提、用单元中心值导致的误差与命名注意？
description: Iso-Clip（裁剪面）：先初始化/计算或读入 data；Create→Iso-Clip...，选裁剪变量并 Compute 全局最小/最大值，输入 Minimum/Maximum；可限制在某表面/区域上并设 Isovalues 数量。Clip 生成新表面而不改变原表面；单元中心值与节点值在壁面附近有差异；Clip Tool 仅用于可视化。
aliases: [Iso-Clip, Clipping Surfaces, Iso-Clip Dialog Box, Fluent等值裁剪]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1.10
    lines: "#L110441-#L110500"
related: ["[[Fluent等值面创建流程]]", "[[Fluent表面变换与表达式体创建流程]]", "[[Fluent数据表面类型总览与创建入口速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent等值裁剪表面创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.1.10（#L110441-#L110500）。页型：P-02 操作流程。

## 目标与前提

已创建表面但不想整面显示数据时，可把表面**裁剪到两个等值之间**，生成跨越指定标量某子区间的新表面：裁剪面由所选表面上标量场值落在指定范围内的点构成。例（Figure 39.19 不引）：外壁按 x 坐标 <0 裁剪，只显示后半壁，从而看到进气道内的气门（#L110443）。

**前提（Important）**（#L110451-#L110455）：
- 未初始化求解、未执行计算、也未读取 data 文件之前不能创建 iso-clip。
- case 初始化后可建 iso-clip 并 patch 域，但被 patch 的 iso-clip 须**至少推进一个迭代**才正确显示；或重新打开 Iso-Clip 对话框点 **Save**。

入口：`Domain → Surface → Create → Iso-Clip...`（Iso-Clip 对话框 p.5534）。

## 步骤（#L110469-#L110499）

1. **Clip to Values of** 下拉选裁剪所依据的标量：先上列表选类目，再下列表选相关量（变量含义见 Field Function Definitions p.4201）（#L110471）。
2. **Clip Surface** 列表选要被裁剪的表面（#L110473）。
3. 点 **Compute** 计算所选标量场在该表面上的最小/最大值，显示在 **Min、Max** 字段（#L110475）。
4. 用以下两法之一定义裁剪范围（#L110477-#L110489）：
   - **旋钮**：用左键移动各旋钮（Min/Max 字段上方）的指示器交互设上下限，对应 Min/Max 字段自动更新；同时在图形窗口生成**临时**表面供预览。**Important**：显示的裁剪面只是临时面，确定范围后须点 **Create** 才创建新表面。
   - **直接输入**：在 **Min、Max** 字段直接键入裁剪范围上下限。
   - **用单元中心值的后果**：iso-clipping 使用 cell-center values；若 iso-clip **包含壁面边界**，壁面上的物理量值（face value）与 iso-clip 显示的值之间可能出现偏差（#L110487）。
5. 可选 **New Surface Name**：默认名 = 表面类型 + 新表面 ID（如 `clip-density-8`）；输入名与已有表面同名时自动用默认名（#L110491）。名称须**字母开头**（#L110493-#L110495）。
6. 点 **Clip** 生成；新表面名加入对话框 Clip Surface 列表，**原表面保持不变**（#L110497）。注：第 4 步 Important 把按钮写作 **Create**（#L110483），与第 6 步 Click Clip 不一致，原文 OCR/编辑口径待核；以对话框实际按钮为准。
- 删除/管理表面点 **Manage...** 打开 Surfaces 对话框（p.5663，#L110499）。

## 边界与未定项

- 原文 Figure 39.19（外壁裁剪示意）、Figure 39.20（Iso-Clip 对话框截图）不引（#L110447、#L110459-#L110467）。
- 原文未给出裁剪范围与面值插值精度的进一步说明，本页不扩充。

## 相关

- [[Fluent等值面创建流程]]
- [[Fluent表面变换与表达式体创建流程]]
- [[Fluent数据表面类型总览与创建入口速查]]
- [[Ansys Fluent User's Guide]]
