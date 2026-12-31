---
type: concept
title: Fluent惰性Inert模型-启用与初始化流程
question: 在非预混或部分预混模型中如何启用 Inert 追踪模型、设置惰性流组成与入口 Inert Stream 质量分数并初始化 Y_I？
description: Inert 模型启用流程：先在非预混/部分预混模式或读入 PDF 后打开 Inert 对话框勾选 Inert Transport，选 H/C 比或自定义组成，再在入口 Species 页设 Inert Stream 并用 Solution Initialization 或 patch 初始化。
aliases: [Inert Transport, 惰性追踪模型设置, Inert Model setup, 惰性流初始化]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.9
    lines: "#L73856-#L73908"
related: ["[[Fluent惰性EGR重置-质量分数与混合分数更新规则]]", "[[Fluent柴油非稳态小火焰-内燃机设置与复位流程]]", "[[Fluent非预混燃烧-模型启用与求解全流程]]", "[[Fluent非预混后处理-变量类别与名称速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent惰性Inert模型-启用与初始化流程

> 覆盖：§20.1.9–§20.1.9.2（#L73856-#L73933）

## 前提

已选 Non-Premixed 或 Partially Premixed 模型（或已读入 PDF 文件）。Inert 模型用于追踪不随燃烧变化的惰性气体（如 EGR 中的已燃废气），其组成不随燃烧改变 #L73856-#L73860、#L73904。

## 操作步骤

1. 打开 **Setup → Models → Inert Edit...**（图 20.28 Inert Model 对话框）#L73862-#L73870。
2. 勾选 **Inert Transport** 启用惰性追踪 #L73870。
3. 选择 **Composition Option**（组成口径）：
   - **Fixed H/C Ratio**：已知燃料氢碳比时选它。输入 H/C Ratio，例如甲烷 CH4 输入 **4**。该选项假设已燃气来自该烃燃料与空气的完全化学计量燃烧，产物仅为 CO2、H2O、N2 #L73872-#L73875。
   - **User Specified**：任意指定惰性流组成（图 20.29）：在 Inert Species 输入化学式并点 **Add** 添加；逐项输入 **Mass Fraction**；点 **Normalize Species** 可由 Fluent 归一使质量分数和为 1；在 Inert Species 输入化学式点 **Remove** 删除；**List Available Species** 打印 thermo.db 全部物种 #L73876-#L73894。
4. 设置入口/出口边界条件（§20.1.9.1）：在流动入口（必要时出口）边界条件对话框的 **Species → Inert Stream** 字段输入惰性示踪剂质量分数 $Y_I$。要求 0 ≤ Y_I ≤ 1；Y_I=1 表示进入该边界的物料全部来自惰性流 #L73896-#L73898。
5. 初始化惰性流质量分数（§20.1.9.2）：与其他变量一样在 **Solution Initialization** 中输入 $Y_I$ 初值，或在局部区域 **Patch** $Y_I$；patch 时 Fluent 会按当前温度场自动重算焓场，以计入组成变化 #L73906-#L73910。

## 初值与物理一致性

- 惰性模型的主假设是惰性流组成不随燃烧改变，对某些稀释剂是合理近似；但对富燃燃烧（排气中仍有燃料）不再成立：若排气中残余燃料或氧化剂，精度取决于初始化时是否计入这些燃料/氧化剂组分 #L73904。
- 初始化用 Fixed H/C Ratio 时，Fluent 按总包反应 C_aH_b + (a+b/4)(O2+3.773N2) → aCO2 + (b/2)H2O + 3.773(a+b/4)N2（式 20.8、20.9）与式 20.10 给出 CO2、H2O、N2 质量分数；仅适用于完全化学计量燃烧的已燃气 #L73912-#L73930。
- 初始 Y_I 也可通过区域 patch 给定；若同时要改燃烧/组分，须先完成初始化再求解 #L73906-#L73908。

## 完成判据与下一步

- 控制台或场显示中 $Y_I$ 在 [0,1] 且惰性流区标识清晰；内燃机多循环还需在 Dynamic Mesh Events 中定义 **Inert EGR Reset**，将已燃气转为惰性并复位小火焰/进度变量（见 [[Fluent惰性EGR重置-质量分数与混合分数更新规则]]、[[Fluent柴油非稳态小火焰-内燃机设置与复位流程]]）#L73934-#L73969。
- 后处理可用 Inert Mass Fraction、Inert Specific Heat、Inert Density、Inert Enthalpy、Pdf Enthalpy、Pdf Fmean、Pdf Fvar 与各惰性物种质量分数（§20.1.14.1 #L74216-#L74244）。

## 相关

- [[Fluent惰性EGR重置-质量分数与混合分数更新规则]]
- [[Fluent非预混燃烧-模型启用与求解全流程]]
- [[Fluent部分预混-内燃机多循环与FGM标量后处理]]
