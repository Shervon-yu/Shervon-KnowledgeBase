---
type: concept
title: Fluent体积寄存器与Yplus-Ystar寄存器创建流程
question: Fluent 的 Volume 寄存器（按体积大小或体积变化标记）与 Yplus/Ystar 寄存器如何创建，各自判据和步骤是什么？
description: Volume 寄存器按体积大小或变化标单元：Magnitude 标记体积大于 Min Volume 的单元；Change 标记体积变化大于 Max Volume Change 的单元（遍历面比较相邻单元体积比，Compute 可算最小/最大体积）。Yplus/Ystar 对所选 viscous wall zones 的边界单元算 y+ 或 y*，低于 min 或高于 max 的单元被标。
aliases: [Volume Cell Register, Yplus Cell Register, Ystar Cell Register, 体积寄存器, Yplus寄存器]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.2.6
    lines: "#L111097-#L111135"
  - book: Ansys Fluent User's Guide
    section: §39.2.7
    lines: "#L111137-#L111180"
related: ["[[Fluent单元寄存器类型与用途总览]]", "[[Fluent极限寄存器与残差寄存器创建流程]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Fluent区域寄存器与边界寄存器创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent体积寄存器与Yplus-Ystar寄存器创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.2.6（#L111097-#L111135）与 §39.2.7（#L111137-#L111180）。页型：P-02 操作流程。

## A. Volume Cell Register（#L111097-#L111135）

**用途**：按**单元体积大小（magnitude）**或**体积变化（change）**标记单元（#L111099）。

| 选项 | 含义与标记规则 | 行号 |
|:---|:---|:---|
| Magnitude | 识别大单元：标记体积**大于指定阈值体积**的单元 | #L111103-#L111105 |
| Change | 识别可改善网格平滑度（mesh smoothness）的区域：标记**体积变化大于指定阈值**的任意单元 | #L111107 |

**体积变化（Change）的计算**（#L111109-#L111111）：通过遍历面（looping over faces）、比较面两侧相邻单元的体积比（ratio of the cell neighbors）得到。例（Figure 39.31）：对相邻单元 C1、C2 的体积 V1、V2，比较比值 $V_1/V_2$ 与 $V_2/V_1$ 与阈值；若 $V_2/V_1$ 大于阈值，则标记单元 C2。

**步骤（Volume Register 对话框，Figure 39.32，p.3895，`#L111115-#L111133`）**
1. `Solution → Cell Registers → New → Volume...`。
2. 选择标记依据：
   - **Magnitude**（原文表述：based on the minimum size of cells）：指定最小体积 **Min Volume**；
   - **Change in volume**：指定最大体积变化 **Max Volume Change**。
3. 可点 **Compute** 计算域内最小与最大单元体积作为参考（#L111125）。
4. 点 **Save**（#L111131）；点 **Display Options...** 打开 Cell Register Display Options（p.5441）更改显示（#L111133）。

## B. Yplus/Ystar Cell Register（#L111137-#L111180）

**用途**：按边界单元的 $y^+$ 或 $y^*$ 值标记单元（#L111139）。

**判据**：对指定**黏性壁面（viscous wall zones）**上的边界单元计算 $y^+$ 或 $y^*$ 值；给定最小值与最大允许值，**低于最小值或高于最大值**的单元被标记（#L111143-#L111147）。

**典型用法**（#L111149-#L111151）：Figure 39.33 机翼算例，初始解后上表面一部分单元 $y^+$ 过大；用 Yplus/Ystar 寄存器在标记后细化这些单元。

**步骤（Yplus/Ystar Register 对话框，Figure 39.34，p.3898，`#L111153-#L111179`）**
1. `Solution → Cell Registers → New → Yplus/Ystar...`。
2. 选择 **Yplus** 或 **Ystar**。
3. 在 **Wall Zones** 列表选择黏性壁面边界区。
4. 指定允许的 **minimum** 与 **maximum** Yplus/Ystar 值；可点 **Compute** 计算当前最小/最大 Yplus/Ystar 值作参考（#L111163-#L111167）。
5. 点 **Save**（#L111174）；点 **Display Options...** 改显示（#L111176-#L111179）。

## 例外 / 未定项

- Figure 39.31–39.34 为示意图/对话框截图，不引。
- Change 判据原文只文字描述比值示例（V1/V2、V2/V1），未给独立公式编号；本页不复原为编号公式，按文字转述并注明。

## 相关

- [[Fluent单元寄存器类型与用途总览]]
- [[Fluent极限寄存器与残差寄存器创建流程]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Fluent区域寄存器与边界寄存器创建流程]]
- [[Ansys Fluent User's Guide]]
