---
type: concept
title: FluentOrthoSkew-面定义公式
question: Fluent 的 Ortho Skew 对面如何按边法向定义，取最大值后公式是什么，原文图 6.21 示出哪些向量？
description: 依据 §6.3.3.4：面对每条边 i 计算 1 − (A_i·e_i)/(|A_i||e_i|)，A_i 为边法向量、e_i 为面质心到该边质心的向量；面的 Ortho Skew 取各边计算结果的最大值。
aliases: [Ortho Skew face, 式6.7, 图6.21]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Ortho Skew 面部分）
    lines: "#L20124-#L20134"
related: ["[[FluentOrthoSkew-单元定义公式与边界规则]]", "[[FluentRapidOctree-默认质量度量OrthoSkew]]", "[[FluentSquish-面与单元定义公式]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["FluentOrthoSkew-单元与面公式及边界忽略规则"]
updated: 2026-12-31
---

# FluentOrthoSkew-面定义公式

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Ortho Skew 的面部分（#L20124-#L20134）

## 单点断言

面的 Ortho Skew 对每条边 $i$ 计算**边法向量 $\vec A_i$** 与**面质心到该边质心向量 $\vec e_i$** 的 $1-\cos$ 项，并取所有边结果的最大值；几何向量关系由图 6.21 示出（§6.3.3.4 #L20124-#L20134）。

## 依据

手册式 (6.7)（#L20124-#L20134）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $1-\dfrac{\vec{A}_i\cdot\vec{e}_i}{\lvert\vec{A}_i\rvert\lvert\vec{e}_i\rvert}$ | （6.3-1） |
| **文字式** | $1-\dfrac{\text{边法向量}_i\cdot\text{面质心到边质心向量}_i}{\lvert\text{边法向量}_i\rvert\lvert\text{面质心到边质心向量}_i\rvert}$ |  |

面的 Ortho Skew 取上述各边计算结果的最大值（#L20132-#L20134）。

![图6.21 计算面的 Ortho Skew 质量所用向量](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图6.21%20Vectors%20Used%20to%20Compute%20Ortho%20Skew%20Quality%20for%20a%20Face.jpg)

*图 6.21：以面质心为起点示出到各边质心的向量及边法向，配合式 6.7 对每条边算 $1-\cos$ 项并取最大值，得到面的 Ortho Skew（#L20124-#L20134）。*

## 适用范围与边界

- 这里 $\vec A_i$ 是**边**法向量，$\vec e_i$ 是面质心到边质心的向量；不要与单元 Ortho Skew 的面法向 $\vec A_i$、质心向量 $\vec f_i/\vec c_i$ 混用（#L20092、#L20124）。
- 本页只给面 Ortho Skew 的公式与汇总；单元的两种 $1-\cos$ 项、pyramid 汇总、边界与 parent-child 规则见 [[FluentOrthoSkew-单元定义公式与边界规则]]。
- Rapid Octree 默认改用 ortho skew 见 [[FluentRapidOctree-默认质量度量OrthoSkew]]（#L20136）；原文 Figure 6.20 为整页扫描，不在此引用。

## 相关

- [[FluentOrthoSkew-单元定义公式与边界规则]]：单元 Ortho Skew 的式 6.5/6.6、汇总与边界规则。
- [[FluentRapidOctree-默认质量度量OrthoSkew]]：Rapid Octree 默认质量度量。
- [[FluentSquish-面与单元定义公式]]：同类的面法向点积形式度量。
- [[Fluent网格质量评价指标]]：求解器侧质量要求。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
