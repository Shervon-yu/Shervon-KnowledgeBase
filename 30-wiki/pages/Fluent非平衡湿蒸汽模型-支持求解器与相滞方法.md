---
type: concept
title: Fluent非平衡湿蒸汽模型-支持求解器与相滞方法
question: Fluent 的非平衡湿蒸汽模型在汽轮机应用中当前支持哪些求解器，是否支持 Phase-lag 方法，在哪里启用？
description: §14.6：非平衡湿蒸汽模型用于汽轮机湿蒸汽分析，在 Multiphase Model 对话框选 Wet Steam 启用；当前支持压力基与密度基求解器，并支持 Phase-lag 方法。
aliases: [Wet Steam, 湿蒸汽模型, 非平衡湿蒸汽, Non-equilibrium Wet Steam, 汽轮机湿蒸汽]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.6（整节）
    lines: "#L59962-#L59987"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湿蒸汽模型设置与求解策略]]", "[[FluentPhase-lag方法-适用用例与官方支持模型]]", "[[FluentGTI节距变化模型-PS-NPS-MP适用范围]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非平衡湿蒸汽模型-支持求解器与相滞方法

## 定义与用途

湿蒸汽建模对汽轮机分析与设计很重要：汽轮机出口湿度增加会严重侵蚀低压级叶片，并降低湿蒸汽区运行级的效率（§14.6 #L59964）。启用路径：`Physics → Models → Multiphase`，在 Multiphase Model 对话框选 **Wet Steam**（#L59966、#L59976）。

## 支持矩阵

| 项目 | 手册当前明确支持的范围 |
|---|---|
| 求解器 | Pressure-based solver 与 Density-based solver |
| 瞬态加速/边界方法 | Phase-lag Method |
| 所用模型 | Non-equilibrium Wet Steam Model |

（#L59970-#L59974）

## 适用范围与边界

- 本页只记录 §14.6 的模型兼容性与启用入口；液滴生长公式、状态方程、边界初始化、收敛策略及用户自定义湿蒸汽物性见 [[Fluent湿蒸汽模型设置与求解策略]]（该页来自 §26.7/§26.8.2.4，不覆盖 §14.6 整节）。
- Phase-lag 官方支持模型列表包含 Non-Equilibrium Condensation (Wet Steam)；但 Phase-lag 仅用于瞬态模拟，并有其专用前提与谱设置（见 [[FluentPhase-lag方法-适用用例与官方支持模型]]）。
- GTI 对多相模型一般不支持，但 Wet Steam 是例外；见 [[FluentGTI节距变化模型-PS-NPS-MP适用范围]]。
- 图 14.17/14.18 只是压力基与密度基下 Wet Steam 选中的界面截图，未提供额外判据。

## 相关

- [[Fluent湿蒸汽模型设置与求解策略]]
- [[FluentPhase-lag方法-适用用例与官方支持模型]]
- [[FluentGTI节距变化模型-PS-NPS-MP适用范围]]
- [[Ansys Fluent User's Guide]]
