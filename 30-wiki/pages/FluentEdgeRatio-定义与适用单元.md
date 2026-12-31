---
type: concept
title: FluentEdgeRatio-定义与适用单元
question: Fluent 的 Edge Ratio 质量度量怎样定义、适用于单元还是面，最小值是多少，何时等于 1？
description: 依据 §6.3.3.4：Edge Ratio 是单元（element）最大边长与最小边长之比，针对单元；按定义总 ≥1，等边单元恒为 1，值越大形状越不规则。
aliases: [Edge Ratio, 边长比, 最大边最小边比]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Edge Ratio）
    lines: "#L19998-#L20002"
related: ["[[FluentAspectRatio-边长度比定义与适用单元]]", "[[FluentAspectRatio-质心距离法与单位立方体1732]]", "[[Fluent网格尺寸变化-SizeChange定义]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent网格长宽比-EdgeRatio-AspectRatio与FluentAspectRatio"]
updated: 2026-12-31
---

# FluentEdgeRatio-定义与适用单元

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Edge Ratio（#L19998-#L20002）

## 单点断言

**Edge Ratio** 是单元（element）的**最大边长与最小边长之比**；按定义总是 **≥1**，等边单元的 Edge Ratio 恒为 **1**，值越大单元形状越不规则（§6.3.3.4 #L19998-#L20002）。

## 依据

- 定义对象是 element 的边（edge），取最大与最小边长之比（#L20000）。
- 由比值中分子不小于分母可知下限为 1；所有边等长的单元为 1（#L20000）。
- 原文把值增大与单元形状更 irregular 关联（#L20002）。

## 适用范围与边界

- 原文此段只给上述单元边长度比定义，未列额外适用形状清单；不要把它与按面/单元最长边与最短边定义、适用于 triangular/tetrahedral/quadrilateral/hexahedral 的 **Aspect Ratio** 混同（#L20000、#L20006）。
- 也不等同于用质心到面/节点距离比值的 Fluent Aspect Ratio（#L20138-#L20140）。
- 本节未给 Edge Ratio 的合格阈值；不要臆造（#L19998-#L20002）。

## 相关

- [[FluentAspectRatio-边长度比定义与适用单元]]：面/单元最长边与最短边之比。
- [[FluentAspectRatio-质心距离法与单位立方体1732]]：Fluent Aspect Ratio 的质心距离定义。
- [[Fluent网格尺寸变化-SizeChange定义]]：相邻面/单元面积或体积之比。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
