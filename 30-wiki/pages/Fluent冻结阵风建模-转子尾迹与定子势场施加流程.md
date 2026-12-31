---
type: concept
title: Fluent冻结阵风建模-转子尾迹与定子势场施加流程
question: Fluent 的冻结阵风/入口扰动建模如何把转子尾迹施加到定子或把定子尾迹施加到转子，两种配置最后一步分别怎样处理参考系？
description: §14.2：冻结阵风把相邻排尾迹或势场作为单排边界剖面。配置 A 为转子尾迹施加到定子，profile 须链接随转子旋转的参考系；配置 B 为定子尾迹施加到转子，用标准 Mesh Motion 描述转子相对静止尾迹的转动。
aliases: [Frozen Gust, Inlet Disturbance Flow Modeling, 冻结阵风, 入口扰动, 叶排干扰]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.2（整节）
    lines: "#L58432-#L58467"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]", "[[FluentGTI节距变化模型-PS-NPS-MP适用范围]]", "[[Fluent单参考系MRF设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent冻结阵风建模-转子尾迹与定子势场施加流程

## 定义

冻结阵风（frozen gust）/入口扰动流建模用于降低涡轮机械叶排耦合（转子/静子干涉）仿真成本：从上游排的尾迹通常由稳态模拟获得，再作为入口剖面施加到下游叶排；也可把下游排的势场施加到上游排。这样把叶排干扰问题降为带给定入口/出口剖面的单排问题（§14.2 #L58432-#L58436）。

## 两种配置

- **配置 A**：转子尾迹施加到定子排（wake from a rotor imposed on stator row）。
- **配置 B**：定子尾迹施加到转子排（wake from a stator imposed on rotor row）。
（#L58436-#L58440；Figure 14.3）

## 建模流程

1. 用混合平面或冻结转子方法，对关注的转子/定子配置做稳态模拟（#L58448）。
2. 从相邻排提取尾迹剖面：上游排尾迹或下游排势场（#L58450）。
3. 用 Replicate Profile 对话框把尾迹剖面扩展到整圈（#L58452）。
4. 把扩展后的剖面施加到关注边界，通常是转子或定子的入口（#L58454）。
5. 按配置处理参考系/运动（见下）。

## 配置 A/B 的最后一步判据

- **配置 A（转子尾迹→定子通道）**：profile 必须链接到一个随转子一起旋转的参考系（#L58458-#L58460）。
- **配置 B（定子尾迹→转子通道）**：用 Fluent 标准 **Mesh Motion** 描述转子相对静止定子尾迹的运动，在流体 cell zone 条件中指定转子转动与旋转轴（#L58462-#L58466）。

## 适用范围与边界

- 该策略把原叶排耦合问题化为单排边界剖面问题，计算成本降低；入口剖面来自预先的稳态模拟而非在单排中同时解析真实叶排干涉。
- 两种配置的关键差异是运动参考系归属：A 让 profile 随转子旋转，B 让转子网格在静止尾迹中运动；不可混用（#L58458-#L58466）。
- 本页只覆盖 §14.2（36 行）；GTI 的 Pitch-Scale / No Pitch-Scale / Mixing Plane 见 [[FluentGTI节距变化模型-PS-NPS-MP适用范围]]。

## 相关

- [[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]
- [[FluentGTI节距变化模型-PS-NPS-MP适用范围]]
- [[Fluent单参考系MRF设置]]
- [[Ansys Fluent User's Guide]]
