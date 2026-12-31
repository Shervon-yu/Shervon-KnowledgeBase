---
type: concept
title: FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI
question: Fluent 非稳态颗粒追踪中要按 injection 分别报告 Escaped Mass，TUI 命令必须在什么时机前启用，否则会怎样？
description: §41.2.1.7：非稳态追踪下 Escaped Mass 要选择一个或多个 injection，必须在首批颗粒注入之前启用 report/dpm-zone-summaries-per-injection 文本命令；否则部分报告值可能不一致。启用后 Injections 列表才出现。
aliases: [dpm-zone-summaries-per-injection, Escaped Mass逐注射, DPM逃逸质量按注入, DPM per-injection escaped mass]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.1.7 DPM Report Definition
  lines: "#L117194-#L117218"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentDPM报告定义-报告类型与适用条件速查]]", "[[FluentDPM与流体质量流输入-按1米深度缩放口径]]", "[[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI

## 单点断言

非稳态颗粒追踪下，若 **Escaped Mass** 报告要按 injection（逐个喷射源）统计，必须在**首批颗粒被注入之前**启用 TUI 文本命令 **`report/dpm-zone-summaries-per-injection`**；否则部分报告值可能不一致（§41.2.1.7 #L117218）。稳态追踪不需要该逐 injection 选项；该命令主要服务于非稳态 Escaped Mass 的逐 injection 报告（#L117194-#L117218）。

## 手册依据

- 创建 Escaped Mass 报告时，若想要逃逸质量按 injection 分别计算，启用文本命令 `report/dpm-zone-summaries-per-injection`（#L117194）。
- 命令启用后，DPM Report Definition 对话框中才会出现 **Injections** 选择列表，供选择要统计的 injection(s)（#L117196-#L117198）。
- 对 Escaped Mass，选择 Injections 仅在启用逐 injection 统计后才相关（#L117202）；此外还要在 **Boundaries** 列表中选择颗粒逃逸离开的边界（#L117204）。
- **时机警告原文要点**：非稳态追踪下，若为某个 Escaped Mass 报告选择一个或多个 injection，必须在首批颗粒注入之前启用该文本命令，否则某些报告值可能变得不一致（#L117218）。事后补开命令无法修正已经注入并被统计的颗粒历史。

## 操作顺序

1. 在初始化/首次颗粒注入**之前**，于 TUI 执行 `report/dpm-zone-summaries-per-injection`（#L117194、#L117218）。
2. 创建 DPM 报告定义：Solution → Reports → Definitions → New → DPM Report（#L117182）；类型选 **Escaped Mass**。
3. 此时 **Injections** 列表出现，选择需要分别统计的 injection(s)；再在 **Boundaries** 选择逃逸边界（#L117196-#L117204）。
4. 非稳态下若需报告质量流率/变化率而非总质量，保留或勾选默认的 **Show Mass Flow/Change Rate**（#L117210）；点 OK 保存（#L117212）。

## 相关

- [[FluentDPM报告定义-报告类型与适用条件速查]]
- [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]
- [[FluentDPM与流体质量流输入-按1米深度缩放口径]]
