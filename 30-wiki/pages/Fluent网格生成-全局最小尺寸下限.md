---
type: concept
title: Fluent网格生成-全局最小尺寸下限
question: Fluent Meshing 导入模型后全局最小尺寸至少应取多少才能避免网格生成的数值问题？
description: 依据 Fluent 2024 R2 用户指南 §7.4 开篇要求，导入时模型须恰当缩放且全局最小尺寸不低于 0.01，以免网格生成出现数值问题。
aliases: [global minimum size, 全局最小尺寸, 0.01, 网格生成数值问题]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4
    lines: "#L21626-#L22447"
related: ["[[Fluent对象表面网格-两条建网工作流]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格生成-全局最小尺寸下限

> 覆盖：《Ansys Fluent User's Guide》§7.4（#L21626-#L22447）

## 单点断言

导入模型时必须保证模型已被恰当缩放，且**全局最小尺寸（global minimum size）至少为 0.01**，以避免网格生成过程中出现数值问题（§7.4，`#L21634`）。

## 依据

- 手册在 object-based surface meshing 开篇的 Important 中给出该硬性下限：模型导入后须尺度合适，全局最小尺寸 ≥ 0.01（`#L21634`）。
- 该下限是"全局最小尺寸"这一全局尺寸控制的下界，局部尺寸函数（曲率、邻近、soft、hard 等）的最小尺寸不能低于它才合理；硬/软尺寸的相互作用见 [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]。

## 适用范围与边界

- 适用于 object-based surface meshing 及随后体网格生成；对更小的物理特征不能靠把全局最小尺寸压到 0.01 以下解决，而应先把模型缩放到合理单位（如把 mm 改为 m 尺度）。
- 与之相关的几何缺陷处理（间隙、自由面）与网格质量阈值见 [[Fluent网格质量评价指标]]。

## 相关

- [[Fluent对象表面网格-两条建网工作流]]：该要求所在的工作流上下文。
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]：全局尺寸与局部尺寸的关系。
- [[Fluent网格质量评价指标]]：生成后质量判据。
- [[Fluent网格策略-黏性混合与区带混合网格]]
