---
type: concept
title: Fluent部分预混-导入已建小火焰文件流程
question: 已有现成 flamelet 文件时，在 Fluent 部分预混模型里从哪里导入、导入后可直接跳到哪一步？
description: 导入流程：Species Model → Chemistry 页选 Import Flamelet，点 Import Flamelet File... 在 Select File 选文件；读入成功后可直接跳到 Table 页设参数并计算 PDF 查表，无需再在 Flamelet 页手工生成小火焰。
aliases: [Import Flamelet, 导入小火焰, 部分预混导入 flamelet, Import Flamelet File]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.2
    lines: "#L74588-#L74596"
related: ["[[Fluent部分预混-启用与求解流程]]", "[[Fluent扩散小火焰-生成与导入流程]]", "[[FluentPDF查表-表参数与完全制表流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-导入已建小火焰文件流程

> 覆盖：§20.3.2.2 Importing a Flamelet（#L74588-#L74596）

## 前提

- 已完成模型启用：Species Model 选 Partially Premixed Combustion 并选好 State Relation 与预混方程（§20.3.2.1 第 2–3 步；Chemistry 页需支持 Import Flamelet 选项）#L74520-#L74530、#L74588。
- 已有要读入的现成小火焰文件（格式须匹配所选小火焰类型；如处于稳态扩散小火焰场景，标准文件格式见 §20.1.7.2，G 方程态关系仅 Chemical Equilibrium 或 Steady Diffusion Flamelet）。

## 操作步骤

1. 打开 **Setup → Models → Species → Edit...**，切到 **Chemistry** 选项卡 #L74592。
2. 在 Chemistry 页选 **Import Flamelet** 选项 #L74592。
3. 点击 **Import Flamelet File...** 按钮 #L74594。
4. 在 **Select File** 对话框中选择要读入 Fluent 的文件（若文件为多文件格式按对话框提示选取对应文件）#L74594。
5. 导入成功后**可跳过 Flamelet 页的手工参数与生成**，直接进入 **Table** 选项卡（§20.3.2.4，计算查表）继续设表参数并点击 Calculate PDF Table #L74596。

## 导入后还要做什么

- 在 **Table** 页设查表参数（FGM 还须在算表前选 FGM 标量，§20.3.2.4），并 Calculate PDF Table #L74598、#L74880-#L74896。
- 若选择了 FGM 且要改进度变量定义，可在 Boundary 页用 Set Progress Variable 设置（§20.3.2.3）；但注意部分预混参数修改后需重算或重导入小火焰 #L74604-#L74624。
- 依据 §20.3.2.1 第 7–9 步继续：设未燃物性（默认 prepdf-polynomial 层流火焰速度）、设入口 f̄/c̄/方差、patch 进度变量、求解 #L74546-#L74584。

## 常见问题与边界

- 若导入后的化学状态关系显示模型选项变灰或物种缺失：检查文件是否与当前所选 State Relation 类型匹配（FGM 标准文件与稳态层流扩散小火焰格式不同，见 §20.3.2.5 标准文件页）。
- Import Flamelet 导入的是**已生成的小火焰**而非 PDF 表；PDF 表仍必须由 Table 页计算（或从先前 case 读入已算好的表，取决于 Flamelet 文件内容；本文不涵盖 case 数据读入）。
- 若为 G Equation 部分预混，无法用 FGM，导入前确认 Chemistry 页只显示 Chemical Equilibrium / Steady Diffusion Flamelet 可选 #L74528。
- 导入的是 FGM 时，其标准文件格式对预混与扩散 FGM 相同（见 [[Fluent部分预混-FGM标准文件关键字速查]]）#L74972-#L74974。

## 相关

- [[Fluent部分预混-启用与求解流程]]
- [[Fluent扩散小火焰-生成与导入流程]]
- [[FluentPDF查表-表参数与完全制表流程]]
- [[Fluent部分预混-FGM标准文件关键字速查]]
