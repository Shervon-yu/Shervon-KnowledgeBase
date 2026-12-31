---
type: concept
title: Fluent动网格光顺-拉普拉斯光顺
question: Fluent 拉普拉斯光顺（Laplacian Smoothing）如何移动节点，为什么不保证网格质量改善，它实际用于什么场景？
description: 依据 Fluent 2024 R2 §13.6.2.1.6，拉普拉斯光顺把节点移到相邻节点平均位置，仅当最大面扭曲（max face skewness）改善时才更新，因此简单快速但不保证质量提升；仅适用于三角/线性界面边界，并配合 2.5D 表面重网格使用。
aliases: [Laplacian Smoothing, 拉普拉斯光顺, Laplacian, 面扭曲改善判据]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.2.1.6
    lines: "#L55663-#L55682"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动网格光顺-扩散光顺与适用限制]]", "[[Fluent动态网格重网格-统一重网格与方法型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动网格光顺-拉普拉斯光顺

## 单点断言

拉普拉斯光顺把每个内部顶点移到其相邻顶点的平均位置，但**只有当移动后该节点相邻面的最大面扭曲（maximum face skewness）改善时才真正更新节点位置**，因此实现最简单、计算最快，却**不能保证整体网格质量改善**（§13.6.2.1.6，`#L55663-#L55682`）。

## 适用与限制

- 仅适用于三角面片与线性（linear）界面边界（不能用于多面体/任意面网格的常规光顺）。
- 实际用途是与 **2.5D 表面重网格**（§13.6.2.3.1.4）配合：2.5D 只兼容拉普拉斯光顺（见 [[Fluent动态网格重网格-统一重网格与方法型]]）。
- 对一般动网格光顺，推荐扩散光顺、弹簧光顺或 RBF，而非拉普拉斯光顺。

相关：[[Fluent动网格光顺-扩散光顺与适用限制]]、[[Fluent动态网格重网格-统一重网格与方法型]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
