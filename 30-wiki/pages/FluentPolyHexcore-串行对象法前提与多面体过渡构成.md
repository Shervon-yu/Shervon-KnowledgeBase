---
type: concept
title: FluentPolyHexcore-串行对象法前提与多面体过渡构成
question: Poly-Hexcore 网格由哪两种算法组合、hexcore 与边界之间用什么单元过渡，以及为什么仅支持串行和对象工作流？
description: 依据 §7.13 与 §7.8.2（P-01）：Poly-Hexcore 是 poly 与 octree hexcore 算法的组合，以多面体过渡网格衔接 hexcore 与边界；仅串行、仅对象工作流，且 Grow Prisms 必须为 none 或 scoped。
aliases: [Poly-Hexcore构成, 多面体过渡网格, Poly-Hexcore仅串行]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.13
    lines: "#L27855-#L27926"
related: ["[[FluentPolyHexcore-三项控制开关与适用条件]]", "[[Fluent多面体网格-四面体对偶机理与单元数优势]]", "[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPolyHexcore-串行对象法前提与多面体过渡构成

> 覆盖：《Ansys Fluent User's Guide》§7.13（`#L27855-#L27926`）

## 单点断言

Poly-Hexcore 网格同时含多面体与 hexcore 单元，是 **poly 与 octree hexcore 算法的组合**，用**多面体过渡网格**（而非四面体过渡）衔接 hexcore 与边界。该路线**仅串行处理、仅对象工作流，且 Grow Prisms 必须为 none 或 scoped**（§7.13，`#L27855`；§7.8.2，`#L25476-#L25478`）。

## 依据

- 构成：内部/核心由 octree hexcore 生成，边界附近以多面体单元过渡；与纯多面体（四面体对偶）不同，其核心是 hexcore，因而可用 octree 尺寸场驱动（`#L25476-#L25478`、`#L27855`）。
- 因仅有对象式工作流，入口是 Auto Mesh 选 Poly-Hexcore，而不是域工作流的 Hexcore 对话框（`#L25476`、`#L27891`）。
- 因仅串行，Auto Partition（并行）在 Poly-Hexcore 下可用但仅串行；文本界面在并行网格生成后对 `poly/`、`poly-hexcore` 相关项不可用（§7.8.7.1.2，`#L25947` 起）。

## 边界与注意

- 棱柱限制：Grow Prisms 只允许 none 或 scoped；zone-specific prisms 不适用（`#L25476`）。
- 参数与控制开关见 [[FluentPolyHexcore-三项控制开关与适用条件]]。
- 若需要并行或域工作流，改选纯 Hexcore/Poly 路线并先核对其限制；见 [[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]。

## 相关
