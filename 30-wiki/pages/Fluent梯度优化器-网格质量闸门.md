---
type: concept
title: Fluent梯度优化器-网格质量闸门
question: Fluent 梯度形状优化中单元体积与正交质量在何时检查、不达标会怎样，Min. Orthogonal Quality 应如何设定？
description: 依据用户指南 §48.2.6，说明每个设计迭代流动求解前默认计算单元体积与正交质量，违反 Min. Cell Volume 或 Min. Orthogonal Quality 即停止并用更保守目标重试，建议正交质量阈值取大于 0 且比初始网格 Quality 报告值留余量。
aliases: [mesh quality optimizer, min orthogonal quality, min cell volume]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.6
    lines: "#L131472-#L131512"
related: ["[[Fluent梯度优化器-设置与运行流程]]", "[[Fluent梯度优化器-设计迭代与步长策略]]", "[[Fluent伴随求解-形状变形的网格变形方法选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent梯度优化器-网格质量闸门

> 覆盖：《Ansys Fluent User's Guide》§48.2.6（`#L131472-#L131512`）。

## 单点断言

形优化中 Fluent 默认在**每个设计迭代的流动求解开始前**计算单元体积与正交质量，并在**每次设计变化后**再检查一次；任一单元违反 Min. Cell Volume 或 Min. Orthogonal Quality 即触发保护（优化停止或按更保守 Objectives 重试，类似 adaptive-step-size 的回退规则），因此阈值应设得比初始网格的 Report Quality 结果更保守（`#L131472-#L131512`）。

## 依据

- 网格质量不达标时优化器尝试用不那么激进的 Objectives 重算设计；该重试对采用 adaptive-step-size 与否都适用（`#L131472-#L131512`）。
- Direct Interpolation 变形可能使局部网格质量快速恶化；可用 Print Current Status 查看控制台并留足余量（`#L131472-#L131512`）。
- 推荐把 Min. Orthogonal Quality 设为 >0，以避免出现左手系单元（left-handed faces）（`#L131472-#L131512`）。
- Post Morph 组的 Smoothing 默认在设计迭代变形后的末尾执行；Remeshing 可在迭代末尾重划网格以改善质量或消除负体积，但仅支持三维四面体/棱柱与二维三角形（`#L131472-#L131512`）。

## 适用范围与边界

- 网格质量闸门属形状优化（shape-opt）；湍流模型优化不涉及网格变形（[[Fluent梯度优化器-设置与运行流程]]）。
- 报错或不达标导致停止后的继续方式见 [[Fluent梯度优化器-停止判据与继续方式]]。

## 相关

- [[Fluent梯度优化器-设计迭代与步长策略]]：不达标时回退与缩步规则。
- [[Fluent梯度优化器-设置与运行流程]]：Mesh Quality 组位置。
- [[Fluent伴随求解-形状变形的网格变形方法选型]]：怎样的变形方法更易维持质量。
