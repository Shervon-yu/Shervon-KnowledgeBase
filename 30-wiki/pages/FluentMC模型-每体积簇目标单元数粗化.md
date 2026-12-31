---
type: concept
title: FluentMC模型-每体积簇目标单元数粗化
question: MC 辐射模型的 Target Cells Per Volume Cluster 默认值是多少，调大后如何改变辐射网格，对表面网格和精度有什么影响？
description: 依据 §16.3.6，Target Cells Per Volume Cluster 默认 1 即不粗化；大于 1 时通过合并单元粗化 MC 辐射网格，减少有效单元数、加快辐射计算并降低峰值内存，但不影响表面网格分辨率、不改动被合并单元的面，可能影响求解精度。
aliases: [Target Cells Per Volume Cluster, MC 辐射网格粗化, Mesh Options MC, 体积簇目标单元数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.6 Setting Up the MC Model
    lines: "#L65260-#L65260"
related:
  - "[[FluentMC模型-目标历史数默认值与超算原因]]"
  - "[[FluentMC模型-解质量指标与收敛监控]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# FluentMC模型-每体积簇目标单元数粗化

## 单点结论

MC 模型 `Mesh Options` 中的 `Target Cells Per Volume Cluster` **默认值为 1，代表不粗化**；设为大于 1 时 Fluent 通过**合并单元**降低 MC 辐射模型使用的域内有效单元数——可加速辐射计算、降低峰值内存，但**可能影响求解精度**；该粗化**不改变表面网格分辨率，也不更改被合并单元的任意面**（§16.3.6，`#L65260`）。

## 依据

- 参数为每体积簇的目标单元数，是 radiation mesh 的粗化控制；原文同时列出收益（速度、峰值内存）与代价（精度）（`#L65260`）。

## 边界

- 与主网格不同层面的"辐射网格"：表面网格分辨率不变，因此边界面的辐射交换设置不受面分辨率变化影响。
- MC 历史数见 [[FluentMC模型-目标历史数默认值与超算原因]]；质量指标见 [[FluentMC模型-解质量指标与收敛监控]]。

## 相关

- [[FluentMC模型-目标历史数默认值与超算原因]]
- [[FluentMC模型-解质量指标与收敛监控]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
