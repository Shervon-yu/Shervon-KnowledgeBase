---
type: concept
title: Fluent网格变形优化器-边界约束默认口径
question: Fluent 网格变形优化器中 Unconstrained、Fixed、Passive 三类边界约束的默认归属是什么，定义约束时有什么必须满足的条件？
description: 依据用户指南 §48.5 Constraints 页，说明默认全部 wall 为 Unconstrained、全部非 wall 边界为 Passive，Fixed 须手动定义，且同一变形区域内固定边界与自由边界必须并存。
aliases: [boundary constraints, unconstrained, fixed, passive, mesh morpher constraints]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.5
    lines: "#L132556-#L132566"
related: ["[[Fluent网格变形优化器-变形区域控制点与优化设置]]", "[[Fluent网格变形优化器-控制点分布选型]]", "[[Fluent网格变形优化器-参数值与运动口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格变形优化器-边界约束默认口径

> 覆盖：《Ansys Fluent User's Guide》§48.5 Constraints 页（`#L132556-#L132566`）。

## 单点断言

边界约束有三类：**Unconstrained**（完全自由变形，默认应用于所有 wall 区域）、**Fixed**（完全不变形，默认没有固定边界，须用户手动定义）、**Passive**（按邻近固定边界的距离被部分约束，行为介于两者之间，用于固定区与自由区的光滑过渡；默认应用于 inlet、outlet、symmetry、periodic 等非 wall 边界）（`#L132556-#L132566`）。

## 依据

- 定义方法：Constraints 页选中区域后选 Unconstrained / Passive / Fixed；Display 显示，Summary 在控制台列出（`#L132556-#L132566`）。
- **重要**：若变形区域内至少有一个固定边界，就必须确保同一区域内至少有一个非约束（Unconstrained）边界；固定与自由不能同时缺失（`#L132556-#L132566`）。
- 约束与 Regular/Unstructured 控制点分布、参数设置共同决定变形（见 [[Fluent网格变形优化器-控制点分布选型]]、[[Fluent网格变形优化器-参数值与运动口径]]）。
- 重叠的变形区域不被支持（`#L132536-#L132540`）。

## 适用范围与边界

- 只用于 mesh morpher/optimizer（非梯度）；伴随优化器的设计条件/约束是另一套概念（[[Fluent伴随求解-形状变形的网格变形方法选型]]）。
- 定义约束前先布置好变形区域，见 [[Fluent网格变形优化器-变形区域控制点与优化设置]]。

## 相关

- [[Fluent网格变形优化器-变形区域控制点与优化设置]]：完整步骤。
- [[Fluent网格变形优化器-控制点分布选型]]：Regular 与 Unstructured。
- [[Fluent网格变形优化器-参数值与运动口径]]：变形量单位与运动定义。
