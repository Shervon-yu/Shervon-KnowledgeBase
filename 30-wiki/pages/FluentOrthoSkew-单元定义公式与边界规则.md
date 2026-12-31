---
type: concept
title: FluentOrthoSkew-单元定义公式与边界规则
question: Fluent 的 Ortho Skew 对普通单元与 pyramid 分别怎样由面法向、质心向量计算并汇总；边界、internal wall 与 parent-child 情形如何处理向量？
description: 依据 §6.3.3.4：单元逐面算 1−A·f/(|A||f|) 与 1−A·c/(|A||c|)，普通单元取各面两项最大值，pyramid 再与 cell skewness 取最大；边界面/internal wall 忽略跨面 c，parent-child 改用 child face/child cell 向量。
aliases: [Ortho Skew cell, 式6.5, 式6.6, parent-child]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Ortho Skew 单元部分）
    lines: "#L20090-#L20122"
related: ["[[FluentOrthoSkew-面定义公式]]", "[[FluentRapidOctree-默认质量度量OrthoSkew]]", "[[Fluent正交质量-分级表与简化关系]]", "[[FluentSquish-面与单元定义公式]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["FluentOrthoSkew-单元与面公式及边界忽略规则"]
updated: 2026-12-31
---

# FluentOrthoSkew-单元定义公式与边界规则

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Ortho Skew 的单元部分（#L20090-#L20122）

## 单点断言

单元 Ortho Skew 对每个面 $i$ 计算面法向 $\vec A_i$ 与单元质心到该面质心向量 $\vec f_i$、以及到共享该面的相邻单元质心向量 $\vec c_i$ 的两个 $1-\cos$ 项；**普通单元取各面两项的最大值，pyramid 取各面两项与 cell skewness 的最大值**，边界/internal wall 忽略跨面 $\vec c_i$，parent-child 则换用 child face/child cell 向量（§6.3.3.4 #L20092-#L20122）。

## 依据

对每个面 $i$ 的式 (6.5)（#L20092-#L20106）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $1-\dfrac{\vec{A}_i\cdot\vec{f}_i}{\lvert\vec{A}_i\rvert\lvert\vec{f}_i\rvert}$ | （6.3-1） |
| **文字式** | $1-\dfrac{\text{面法向量}_i\cdot\text{单元质心到面质心向量}_i}{\lvert\text{面法向量}_i\rvert\lvert\text{单元质心到面质心向量}_i\rvert}$ |  |

对每个面 $i$ 的式 (6.6)（#L20108-#L20112）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $1-\dfrac{\vec{A}_i\cdot\vec{c}_i}{\lvert\vec{A}_i\rvert\lvert\vec{c}_i\rvert}$ | （6.3-2） |
| **文字式** | $1-\dfrac{\text{面法向量}_i\cdot\text{单元质心到相邻单元质心向量}_i}{\lvert\text{面法向量}_i\rvert\lvert\text{单元质心到相邻单元质心向量}_i\rvert}$ |  |

- **汇总**：多数（普通）单元 Ortho Skew 为各面两类量按每个面计算后的最大值；pyramid 为 cell skewness 与上述各面量中的最大值（#L20108-#L20112）。
- **特殊几何/边界**（#L20114-#L20122）：

| 情形 | 处理规则 |
|---|---|
| 单元位于边界 | 跨该边界面的 $\vec c_i$ 在质量计算中被忽略 |
| 单元与相邻单元间被 internal wall 隔开 | 跨该内部边界面的 $\vec c_i$ 被忽略 |
| 相邻单元为 parent-child 关系 | $\vec f_i$ 取单元质心到 child face 质心的向量；$\vec c_i$ 取单元质心到共享该 child face 的相邻 child cell 质心的向量 |

## 适用范围与边界

- $\vec f_i$（到本面面质心）与 $\vec c_i$（到相邻单元质心）不可互换；式 6.5 与 6.6 分别使用二者（#L20092-#L20106）。
- 边界/internal wall 情形是忽略跨面 $\vec c_i$；parent-child 是改用 child face/child cell 质心；两者机制不同（#L20116-#L20122）。
- 面的 Ortho Skew（逐边）见 [[FluentOrthoSkew-面定义公式]]；Rapid Octree 默认改用 ortho skew 见 [[FluentRapidOctree-默认质量度量OrthoSkew]]（#L20136）。
- Orthogonal Quality = 1 − Inverse Orthogonal Quality 的 Grade 关系见 [[Fluent正交质量-分级表与简化关系]]。

## 相关

- [[FluentOrthoSkew-面定义公式]]：面 Ortho Skew 的逐边公式与图 6.21。
- [[FluentRapidOctree-默认质量度量OrthoSkew]]：Rapid Octree 的默认度量。
- [[Fluent正交质量-分级表与简化关系]]：正交质量分级与简化关系。
- [[FluentSquish-面与单元定义公式]]：同类的 $1-\cos$ 型度量。
- [[Fluent网格质量评价指标]]：求解器侧质量要求。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
