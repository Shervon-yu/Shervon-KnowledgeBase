---
type: concept
title: Fluent极限寄存器与残差寄存器创建流程
question: Fluent 的解限值寄存器（Variable Limiter）与残差寄存器（Residuals）各标记什么单元、如何创建，残差寄存器有何求解器限制？
description: 极限寄存器标求解中已达 solution limit 的单元，限值可在 Solution Limits（p.3656）查看修改；New→Limit Register（菜单原文缺失）→选变量→Save。残差寄存器按残差标单元，仅 pressure-based 可用；New→Residuals...→选 Equation(s)→Threshold Percent（高于该百分比被标）→Save。
aliases: [Variable Limiter Cell Register, Residuals Cell Register, 极限寄存器, 残差寄存器]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.2.3
    lines: "#L110879-#L110900"
  - book: Ansys Fluent User's Guide
    section: §39.2.5
    lines: "#L111065-#L111095"
related: ["[[Fluent单元寄存器类型与用途总览]]", "[[Fluent区域寄存器与边界寄存器创建流程]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent极限寄存器与残差寄存器创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.2.3（#L110879-#L110900）与 §39.2.5（#L111065-#L111095）。页型：P-02 操作流程。

## A. Variable Limiter（解限值寄存器，#L110879-#L110900）

**用途**：标记求解过程中已到达解限值（solution limits）的单元。可用的限值可在 **Solution Limits Dialog Box**（Figure 36.13，p.3656；见 Setting Solution Limits，p.3655）中查看与修改（#L110883-#L110885）。

**步骤（Limit Register 对话框，Figure 39.28，p.3889）**
1. 打开 Limit Register 对话框（原文正文在此处只述“dialog box”而未印出完整菜单命令，OCR 待核；按 §39.2 体系为 `Solution → Cell Registers → New → ...`）。
2. 在对话框中**选择要为其创建单元寄存器的变量**（#L110891）。
3. 点 **Save** 完成寄存器（#L110897）；点 **Display Options...** 可在 Cell Register Display Options 对话框（p.5441）改变显示方式（#L110899）。

## B. Residuals（残差寄存器，#L111065-#L111095）

**用途**：按**残差值**标记单元；可把残差最高的单元可视化，知道其位置后按需修改（如局部细化）（#L111071）。

**限制**：Residuals 寄存器**仅对 pressure-based numerical solver 可用**（Note，#L111073）。

**步骤（Residual Register 对话框，Figure 39.30，p.3894）**
1. `Solution → Cell Registers → New → Residuals...`（#L111077）。
2. 在 **Equation(s)** 列表选一个或多个方程（#L111079）。
3. 指定 **Threshold Percent**：对所选方程，残差**高于该百分比阈值**的单元被标记（#L111083-#L111089）。
4. 点 **Save**（#L111091）；**Display Options...** 改显示（#L111093）。

## 例外 / 未定项

- 两对话框图（Figure 39.28、39.30）为 GUI 截图，不引。
- Variable Limiter 菜单命令与对话框字段在原文中被 OCR 压成“specify the limit register dialog box”，命令入口**未能逐字核实（OCR 待核）**；对话框内“选变量”步骤明确（#L110889）。

## 相关

- [[Fluent单元寄存器类型与用途总览]]
- [[Fluent区域寄存器与边界寄存器创建流程]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]
- [[Ansys Fluent User's Guide]]
