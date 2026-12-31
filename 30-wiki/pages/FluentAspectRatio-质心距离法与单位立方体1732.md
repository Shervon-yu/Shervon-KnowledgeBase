---
type: concept
title: FluentAspectRatio-质心距离法与单位立方体1732
question: Fluent 的 Fluent Aspect Ratio 取哪些距离的最大值与最小值之比，适用于哪些网格，为何单位立方体的值是 1.732？
description: 依据 §6.3.3.4：Fluent Aspect Ratio 取单元质心到各面质心法向距离及到各节点距离中的最大值/最小值之比，适用任意网格含多面体；单位立方体最大距离 0.866、最小 0.5，比值 1.732。
aliases: [Fluent Aspect Ratio, 质心距离比, 单位立方体1.732, 图6.22]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Fluent Aspect Ratio）
    lines: "#L20138-#L20146"
related: ["[[FluentAspectRatio-边长度比定义与适用单元]]", "[[FluentEdgeRatio-定义与适用单元]]", "[[Fluent网格尺寸变化-SizeChange定义]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent网格长宽比-EdgeRatio-AspectRatio与FluentAspectRatio"]
updated: 2026-12-31
---

# FluentAspectRatio-质心距离法与单位立方体1732

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Fluent Aspect Ratio（#L20138-#L20146）

## 单点断言

**Fluent Aspect Ratio** 取以下所有距离的**最大值与最小值之比**：(1) 单元质心到各面质心的法向距离；(2) 单元质心到各节点的距离。它适用于**任意类型网格，包括多面体**；单位立方体上最大距离 **0.866**、最小距离 **0.5**，故比值为 **1.732**（§6.3.3.4 #L20138-#L20146）。

## 依据

- 度量单元拉伸（stretching）：取两类距离各自及彼此之间的全局最大值/最小值（#L20140）。
- 单位立方体的示例：最大距离 0.866、最小距离 0.5，Fluent Aspect Ratio = 1.732（#L20144）。
- 原文图 6.22 给出用于计算单位立方体值的面法向距离与到节点距离（#L20140、#L20144）：

![图6.22 计算单位立方体的 Fluent Aspect Ratio](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图6.22%20Calculating%20the%20Fluent%20Aspect%20Ratio%20for%20a%20Unit%20Cube.jpg)

*图 6.22：以单位立方体示意 Fluent Aspect Ratio 的距离取值——到节点最大距离 0.866、到面质心法向最小距离 0.5，二者之比 1.732（#L20140、#L20144）。*

## 适用范围与边界

- 不同于按边长度比定义且只列 triangular/tetrahedral/quadrilateral/hexahedral 的 Aspect Ratio；Fluent Aspect Ratio 明确可用于任意网格含 polyhedral（#L20006、#L20138-#L20140）。
- 1.732 是单位立方体的 Fluent Aspect Ratio 示例值，说明规则立方体不必为 1；不要把它误用于边长度比 Aspect Ratio（#L20144）。
- 原文未给 Fluent Aspect Ratio 的合格阈值；求解器侧阈值见 [[Fluent网格质量评价指标]]（#L20138-#L20146）。

## 相关

- [[FluentAspectRatio-边长度比定义与适用单元]]：最长边/最短边之比。
- [[FluentEdgeRatio-定义与适用单元]]：单元最大边/最小边之比。
- [[Fluent网格尺寸变化-SizeChange定义]]：面积/体积的相邻比。
- [[Fluent网格质量评价指标]]：求解器侧质量指标与阈值。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
