---
type: concept
title: Fluent单元寄存器管理与操作流程
question: Fluent 中如何管理、显示、删除、复制、重命名单元寄存器，以及如何用 Cell Register Operations 周期报告所选寄存器的残余单元数？
description: Manage Cell Registers 查看属性、显示/删除/新建。Cell Register Operations：New Report... 选寄存器、设 Frequency 与最大单元数→Save；Edit... 管理报告。复制：Outline View 右键寄存器→Copy...→输新名→Save。重命名：Outline View 再点名或按 F2→输新名→点字段外；或对话框改名。
aliases: [Manage Cell Registers, Cell Register Operations, 单元寄存器管理, 单元寄存器复制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.2.8–§39.2.10
    lines: "#L111181-#L111262"
related: ["[[Fluent单元寄存器类型与用途总览]]", "[[Fluent区域寄存器与边界寄存器创建流程]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent单元寄存器管理与操作流程

> 覆盖：《Ansys Fluent User's Guide》§39.2.8–§39.2.10（#L111181-#L111262）。页型：P-02 操作流程。

## A. 管理已定义寄存器（§39.2.8，#L111181-#L111201）

**Manage Cell Registers 对话框**（Figure 39.35，p.3899）用于查看当前已定义寄存器的属性，也可显示或删除所选寄存器（#L111183）。

**步骤**
1. 在对话框中**选择已有寄存器**以查看属性、显示、编辑或删除（#L111187）。
2. 或点 **New** 按钮，从菜单选类型新建寄存器（#L111189）。
3. 入口：`Solution → Cell Registers` 分支下相应管理项（原文此处 OCR 成“specify Solution Cell Registers dialog box ... Edit...”，完整菜单文字 **OCR 待核**，#L111191）。

## B. Cell Register Operations（§39.2.9，#L111203-#L111231）

**用途**：创建单元寄存器操作（cell register operation），在指定间隔**报告所选寄存器的残余单元值**（residual cell values）（#L111205）。只有在已定义单元寄存器之后该功能才可用（#L111215）。

**创建步骤**
1. `Solution → Calculation Activities → Cell Register Operations → New Report...`（Cell Register Operations 对话框，Figure 39.36，p.3900）（#L111207）。
2. 从已定义寄存器中**选一个或多个寄存器**（#L111209）。
3. 指定报告频率 **Frequency**（#L111211）。
4. 指定报告包含的最大单元数（maximum number of cells to be included in the report）（#L111213）。
5. 点 **Save**（#L111217）。

**管理已建报告**：Manage Register Operations 对话框（Figure 39.37，p.3901）可查看报告寄存器属性并新建、修改、删除报告寄存器（#L111221）。入口：`Solution → Calculation Activities → Cell Register Operations → Edit...`（#L111225-#L111231）。

## C. 复制寄存器（§39.2.10.1，#L111233-#L111244）

**用途**：以已有寄存器为基础创建属性相近的新寄存器（#L111235）。

**步骤**
1. 在 **Outline View** 中右键单击要复制的寄存器名称（位于 `Setup/Solution/Cell Registers` 分支下）（#L111237）。
2. 选 **Copy...**，打开该寄存器类型对应的对话框（#L111239）。
3. 在 **Name** 框输入新寄存器名（#L111241）。
4. 点 **Save** 或 **Display**；新寄存器即出现在 Cell Registers 分支下（#L111243）。

## D. 重命名寄存器（§39.2.10.2，#L111246-#L111262）

**方法一（Outline View 内联改名）**
1. 在 **Outline View** 选择要改名的寄存器（名称高亮）（#L111250）。
2. 再次单击高亮的名称，或按 **F2**，进入名称编辑模式（#L111254）。
3. 输入新名，单击该字段以外的任意处保存（#L111256）。

**方法二（对话框改名）**：打开该寄存器对话框，在 Name 中改新名并点 Save（等价于在 Windows Explorer 中重命名文件）（#L111260）。

## 例外 / 未定项

- 本节无公式；Figure 39.35–39.37 为 GUI 截图，不引。
- §39.2.9 正文首句把报告内容写成“残余（residual）单元值”，字面含义为寄存器的残余单元数；若软件实际报告字段不同，以对话框为准（原文明确带括号 residual cell values，#L111205）。
- §39.2.8 管理菜单路径 OCR 不清（#L111191），标 **OCR 待核**。

## 相关

- [[Fluent单元寄存器类型与用途总览]]
- [[Fluent区域寄存器与边界寄存器创建流程]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]
- [[Ansys Fluent User's Guide]]
