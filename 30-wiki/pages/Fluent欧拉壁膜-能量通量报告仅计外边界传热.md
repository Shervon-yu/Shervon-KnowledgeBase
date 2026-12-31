---
type: concept
title: Fluent欧拉壁膜-能量通量报告仅计外边界传热
question: Fluent 欧拉壁膜（EWF）的 Film Heat Transfer Rate 通量报告是否计入气液界面传热、相变传热或液膜-DPM 相互作用传热，报告通过哪些 TUI 命令生成？
description: 用户指南 §29.7：Film Heat Transfer Rate 能量通量报告只计通过外部边界的传热率，不计气液界面传热、相变传热或液膜-DPM 相互作用传热；给出 GUI 与两条 TUI 命令及口径。
aliases: [Film Heat Transfer Rate, energy flux report EWF, film-heat-transfer, 欧拉壁膜能量报告口径]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.7
    lines: "#L94610-#L94719"
related:
  - "[[Fluent欧拉壁膜-后处理变量与启用条件速查]]"
  - "[[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]"
  - "[[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]]"
  - "[[Fluent欧拉壁膜-与VOF耦合的启用流程]]"
  - "[[Fluent瞬态统计与通量报告口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-能量通量报告仅计外边界传热

> 覆盖：《Ansys Fluent User's Guide》§29.7（#L94610-#L94719）

## 定义

启用欧拉壁膜后，可用 Flux Reports 对话框报告壁膜的质量与能量通量（《Ansys Fluent User's Guide》§29.7，#L94698）。其中能量通量报告有明确的口径限制（#L94706）。

## 口径判据（原文 Note）

| 通量报告 | 计入范围 | 不计入范围 | 出处 |
|---|---|---|---|
| Film Heat Transfer Rate（能量通量报告） | **仅通过外部边界（external boundary）的传热率** | 气液界面（gas-liquid interfaces）处的传热；相变（phase change）引起的传热；液膜-DPM 相互作用（film-DPM interaction）引起的传热 | §29.7，#L94706 |

原文 Note 直译：“The energy flux report only accounts for the heat transfer rate through the external boundary. It does not consider heat transfer at gas-liquid interfaces or heat transfer due to phase change or film-DPM interaction.”（#L94706）

## 报告途径

- **GUI**：在 Flux Reports 对话框中，启用欧拉壁膜后可选 **Film Mass Flow Rate** 与 **Film Heat Transfer Rate**（#L94700-#L94702）。
- **TUI 质量流量**：`report/fluxes/film-mass-flow`（#L94710）。
- **TUI 传热率**：`report/fluxes/film-heat-transfer`（#L94712）。
- TUI 会提示输入边界 face zone IDs，并询问是否把报告值保存到文件；Fluent 可在控制台打印或写入文件（#L94714）。

## 适用范围与边界

- “仅计外部边界”的限制只针对能量通量报告的口径；不要把它当作整个液膜能量平衡（相变、界面换热、DPM 相互作用另由相应模型的源项/变量反映）（#L94706）。
- 原文没有说 Film Mass Flow Rate 也受同一限制，也没有给出外部边界之外各项的具体数值；本页不补造。
- EWF 启用后的其他液膜变量（Film Phase Change Rate、Film DPM Energy Source 等）见 [[Fluent欧拉壁膜-后处理变量与启用条件速查]]（#L94656-#L94672）。

## 相关

- [[Fluent欧拉壁膜-后处理变量与启用条件速查]]：全部 EWF 后处理变量、条件与 Flux Reports 完整表。
- [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]：总流程与结果检查。
- [[Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定]]：膜壁边缘液膜流出位置。
- [[Fluent欧拉壁膜-与VOF耦合的启用流程]]：VOF 耦合下的膜变量。
- [[Fluent瞬态统计与通量报告口径]]：通用通量报告口径。
- [[Ansys Fluent User's Guide]]：出处原书。
