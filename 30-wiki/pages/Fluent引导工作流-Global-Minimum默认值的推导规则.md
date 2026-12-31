---
type: concept
title: Fluent引导工作流-Global-Minimum默认值的推导规则
question: Fluent 容忍网格工作流 Generate the Surface Mesh 的 Global Minimum 默认值是如何由已有尺寸控制推导出来的？
description: 用户指南 §4.18：先在所有 wrap/target 尺寸控制的最小值中取最小者，再找最小 BOI 值并不断减半，直到结果小于该最小值；示例最小值为 0.167、最小 BOI 为 1，得 Global Minimum 默认 0.125。
aliases: [Global Minimum, 全局最小尺寸默认值, BOI, Generate the Surface Mesh, 尺寸控制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.18
    lines: "#L16807-#L16938"
related: ["[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Fluent引导工作流-Use-Size-Field的内存限制]]", "[[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]", "[[Fluent引导工作流-自动检测区域的默认填充与边界层]]", "[[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]", "[[Fluent网格生成-全局最小尺寸下限]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Global-Minimum默认值的推导规则

> 覆盖：《Ansys Fluent User's Guide》§4.18 Generating the Surface Mesh（#L16807-#L16938）

## 定义

在容忍网格工作流生成表面网格时，**GLOBAL MINIMUM**（全局最小尺寸）的默认值不是任意常数，而是由工作流中已有的尺寸控制与 body of influence（BOI）推导出来（《Ansys Fluent User's Guide》§4.18，`#L16917-#L16923`）。原文给出的默认值确定步骤如下：

1. 在考虑 **wrap 与 target 两类尺寸控制**的前提下，找出所有尺寸控制中所有最小值里的**最低值**（示例：**0.167**）（`#L16919`）。
2. 搜索 **body of influence（BOI）的最小值**（示例：**1**）（`#L16921`）。
3. 把这个最小 BOI 值**反复除以 2**，直到结果**小于**第 1 步得到的最小最小值（`#L16923`）。
4. 取满足该条件的这个结果作为 **GLOBAL MINIMUM 的默认值**。

## 计算示例（原文数值）

| 步骤 | 原文示例 | 出处 |
|:--|:--|:--|
| 所有尺寸控制（wrap 与 target）中的最小最小值 | 0.167（书中计算值显示 0.167，图式写为 0.166667） | `#L16919`、`#L16925-#L16929` |
| 最小 BOI 值 | 1 | `#L16921`、`#L16925-#L16929` |
| 连续减半 | 1.00/2 = 0.5；0.50/2 = 0.25；0.25/2 = **0.125** | `#L16923`、`#L16925-#L16929` |
| 判定 | 0.125 < 0.166667（小于最小最小值），故 Global Minimum 默认值取 **0.125** | `#L16925-#L16929` |
| 判定结果 | 图式原文：**Global Minimum = 0.125 < 0.166667** | `#L16925` |

手册说明，这一调整使多面体（polyhedra）与六面体（hexahedra）单元的处理得到改进：此前调整后的最小尺寸没有被利用，现在因此**增加了单元数量**（`#L16931`）。

## 适用范围与边界

- 该值是以 **workflow 中已有尺寸控制**为依据算出的默认值；不同尺寸控制或 BOI 会改变第 1、2 步的输入，从而可能得到不同的默认结果（`#L16917-#L16923`）。
- **不要与通用建网中的全局最小尺寸硬下限 0.01 混淆**：本页的 0.125 是容忍网格工作流依据尺寸控制推导出的默认值；object-based 表面网格对导入模型“全局最小尺寸至少 0.01”的要求见 [[Fluent网格生成-全局最小尺寸下限]]，两者来源与用途不同。
- 原文示例中最小值写作 0.167，而图式写成 0.166667；本页两者均按原文照录，不据此反推额外精度（`#L16919`、`#L16925`）。
- §4.18 还包含目标偏斜度（Surface Mesh Target Skewness，推荐 0.7–0.85）、spike/dihedral 角阈值、Auto Assign Zone Types 等其它表面网格设置（`#L16811`、`#L16865`、`#L16871-#L16887`），不属于本页的 Global Minimum 推导主题，本页不展开。

## 相关

- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：wrap/target 两类尺寸控制的来源与作用。
- [[Fluent引导工作流-Use-Size-Field的内存限制]]：体网格生成时尺寸场按核复制导致的内存与核数限制（P-01）。
- [[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]：关闭 Use Size Field 后依赖的体网格参数默认值（P-04）。
- [[Fluent引导工作流-自动检测区域的默认填充与边界层]]：自动检测区域默认 hexcore/fluid/单层棱柱。
- [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]：会进入尺寸控制集合的 BOI/soft 示例。
- [[Fluent网格生成-全局最小尺寸下限]]：object-based 表面网格全局最小尺寸至少 0.01 的通用要求。
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]：尺寸控制中硬/软尺寸的关系。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
