---
type: concept
title: FluentMC模型-目标历史数默认值与超算原因
question: Monte Carlo 辐射模型的 Target Number of Histories 默认值是多少，为什么实际计算的历史数可能显著超过该目标值？
description: 依据 §16.3.6，Target Number of Histories 默认 100,000，直接影响 MC 模拟精度；求解器为保证每个表面面至少启动适当最小历史数，细表面网格下实际历史数可能远多于目标值，因此 CPU 用量不一定随目标值线性变化。
aliases: [Target Number of Histories, MC 目标历史数, Monte Carlo 历史数, MC 求解精度]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.6 Setting Up the MC Model
    lines: "#L65250-#L65258"
related:
  - "[[FluentMC模型-每体积簇目标单元数粗化]]"
  - "[[FluentMC模型-解质量指标与收敛监控]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# FluentMC模型-目标历史数默认值与超算原因

## 单点结论

MC 模型 Radiation Model 对话框的 `Target Number of Histories` **默认值为 100,000**。它只是目标值：求解器会保证**每个表面面（surface face）至少启动适当的最小历史数**，因此细表面网格下实际计算的历史数可能**大幅超过**该目标，CPU 用量不会与所设目标值成简单线性比例（§16.3.6，`#L65252-#L65258`）。

## 依据

- 该参数位于 Iteration Parameters 组框，对模拟结果精度影响很大；精度机理见 Theory Guide 的 Monte Carlo Solution Accuracy（`#L65252-#L65256`）。
- 超算原因：每个表面面都有最小历史数保证，表面面越多、实际总历史数越大（`#L65258`）。

## 边界

- 同节还有两项不属本页单点结论的设置：辐射网格粗化见 [[FluentMC模型-每体积簇目标单元数粗化]]；非灰多波段按起止波长定义（§16.3.6 `#L65262`；定义方式同 DO，见 [[Fluent非灰辐射-波段数默认值与等效截止波长]]）。
- 解质量如何用归一化标准差判断见 [[FluentMC模型-解质量指标与收敛监控]]。

## 相关

- [[FluentMC模型-每体积簇目标单元数粗化]]
- [[FluentMC模型-解质量指标与收敛监控]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
