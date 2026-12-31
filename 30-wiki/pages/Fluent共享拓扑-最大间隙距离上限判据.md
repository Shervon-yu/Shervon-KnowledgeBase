---
type: concept
title: Fluent共享拓扑-最大间隙距离上限判据
question: Fluent 水密工作流 Apply Share Topology 的 Max Gap Distance 同时受哪两个上限约束，超过会怎样？
description: 依据 Fluent 2024 R2 用户指南 §3.8 与 §3.1，给出 Max Gap Distance 应不大于表面网格 Minimum Size 的一半、且不得超过固体或流体体厚的双上限判据，并说明过小或过大时的失效方式。
aliases: [Max Gap Distance Share Topology, maximum gap distance limit, 共享拓扑最大间隙, max gap distance 上限]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.8
    lines: "#L12906-#L12916"
  - book: Ansys Fluent User's Guide
    section: §3.1
    lines: "#L12106-#L12106"
related: ["[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Fluent水密工作流-表面网格生成流程]]", "[[Fluent水密工作流-任务限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent共享拓扑-最大间隙距离上限判据

> 覆盖：《Ansys Fluent User's Guide》§3.8 Applying Share Topology（#L12906-#L12916）、§3.1 Watertight Geometry Workflow Limitations（#L12106）

## 定义

**单点断言**：Apply Share Topology 中设定的最大间隙距离（Max Gap Distance for Join-Intersect 或 Max Gap Distance for Connect）必须同时不超过（1）Generate the Surface Mesh 中所设 Minimum Size 的一半，以及（2）任何固体或流体 body 的厚度（#L12912、#L12106）。

$$\text{Max Gap Distance}\le \min\!\left(\frac{\text{Minimum Size}}{2},\ \text{body thickness}\right)$$

## 依据

- 原文规定最大间隙距离应等于或小于 Generate the Surface Mesh 任务 Minimum Size 值的一半；同时最大间隙距离永远不应超过固体或流体体厚度，否则固体或流体体可能被压塌（collapse）（#L12912）。
- 另一处限制以局部网格尺寸表述：两体之间的间隙不应超过间隙面上局部网格尺寸的 1/2（#L12106）。
- 若 Minimum Size 相对间隙距离取得不必要地小，也可能导致 Share Topology 生成失败（#L12916）。

## 适用范围与边界

- 适用于 Fluent 2024 R2 水密几何工作流的共享拓扑任务；该上限约束的是任务输入阈值，不保证在该阈值内所有间隙都能一次标记成功。
- 阈值过小会留下未标记的零散间隙（sporadic gap markings），需适当增大；阈值过大则可能过度标记（如垫圈周围发生 collapse），需按 Minimum Size 反复微调（#L12992-#L13016）。
- 原文图 3.6–3.8 给出 0.15、1.2、0.8 的具体示例，但它们是示意几何的调整示例，不是通用默认上限；通用上限以本条判据为准（#L12998-#L13014）。

## 相关

- [[Fluent水密工作流-几何描述与共享拓扑应用流程]]：Max Gap Distance 所处有序步骤与 Show Marked Gaps 排错。
- [[Fluent水密工作流-表面网格生成流程]]：Minimum Size 在 Generate Surface Mesh 中的设置。
- [[Fluent水密工作流-任务限制速查]]：共享拓扑其他限制。
