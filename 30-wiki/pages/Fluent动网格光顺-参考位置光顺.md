---
type: concept
title: Fluent动网格光顺-参考位置光顺
question: Fluent 动网格的“按参考位置光顺”（Smoothing From Reference Position）适用于哪些光顺方法，参考位置何时保存、存在哪里？
description: 依据 Fluent 2024 R2 §13.6.2.1.5，Smoothing From Reference Position 可用于扩散光顺、线弹性实体光顺与 RBF 光顺；参考位置在启用后首次光顺时保存，并用于计算节点位置；只有选择 CFF 作为 case 文件格式时参考位置才随 case 保存。
aliases: [Smoothing From Reference Position, 参考位置光顺, 参考位形光顺, reference position smoothing]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.2.1.5
    lines: "#L55653-#L55662"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动网格光顺-扩散光顺与适用限制]]", "[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动网格光顺-参考位置光顺

## 单点断言

**Smoothing From Reference Position** 让光顺算法在更新节点位置时以初始（参考）网格位置为基准，而不是以上一步位置迭代；它只对**扩散光顺（diffusion-based）、线弹性实体光顺（linearly elastic solid）、RBF 光顺**三种方法可用（§13.6.2.1.5，`#L55653-#L55662`）。

## 保存口径

- 启用该选项后，参考位置在**首次尝试光顺时**保存，此后用于计算节点位置。
- 只有 case 文件格式选择 **CFF** 时，参考位置才会随 case 文件一起保存；其他格式下写 case 会丢失参考位置（重新读入后首次光顺时重新保存）。
- 周期或准周期运动（网格在循环间反复回到初始形态）启用它可提高循环间网格质量的一致性；具体做法见 [[Fluent动网格光顺-扩散光顺与适用限制]]。

相关：[[Fluent动网格光顺-扩散光顺与适用限制]]、[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
