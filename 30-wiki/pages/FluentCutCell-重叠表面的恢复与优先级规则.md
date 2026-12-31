---
type: concept
title: FluentCutCell-重叠表面的恢复与优先级规则
question: 两个对象各自定义的壁面互相重叠时，CutCell 要怎样才能把两条边界都恢复出来？
description: 重叠表面要在 CutCell 中各自恢复，重叠的壁面必须同时包含在两个对象里；重叠处恢复出的边界归属于优先级更高的对象。
aliases: [CutCell 重叠面, CutCell 重叠壁面恢复]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.14 CutCell Meshing
    lines: "#L28143-#L28145"
related: ["[[FluentCutCell-零厚度壁面的恢复规则]]", "[[FluentCutCell-网格生成与边界恢复流程]]", "[[Fluent网格对象-优先级与重叠归属规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCutCell-重叠表面的恢复与优先级规则

> 覆盖：《Ansys Fluent User's Guide》§7.14 CutCell Meshing（`#L28143-#L28145`）

## 结论

当两个相互独立定义的对象带有部分或完全重叠的表面时，要把它们恢复为各自独立的表面：**重叠的壁面必须同时包含在这两个对象中**；重叠处恢复出的边界归属于优先级更高的对象。

## 依据

- 典型来源：阀体与流动区、管壁与流动区分别定义后，壁面在空间上重叠（原书以蝶阀为例）。
- 重叠面归属跟随对象优先级；优先级的判定见 [[Fluent网格对象-优先级与重叠归属规则]]。

## 边界与原文歧义

- 原文对重叠面间距有一句限制，字面为：两表面间距必须至少比设定的最小尺寸小十数量级（"at least ten times smaller than the minimum size"），用以避免夹出 trapped cell zones。该句原文表述自相矛盾，本条只保留字面与用途（避免夹陷单元区），不据此给出可靠设计准则；需要精确间距时回查原文 `#L28145`。
- 与零厚度 baffle（单个 internal 面）不同，见 [[FluentCutCell-零厚度壁面的恢复规则]]。

## 相关

- [[FluentCutCell-零厚度壁面的恢复规则]]
- [[FluentCutCell-网格生成与边界恢复流程]]
- [[Fluent网格对象-优先级与重叠归属规则]]
