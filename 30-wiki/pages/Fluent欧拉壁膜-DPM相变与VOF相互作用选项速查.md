---
type: concept
title: Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查
question: Fluent 欧拉壁膜的 DPM Interaction 与 Phase Interaction 标签各有哪些选项，Source Smoothing 默认值、Edge Separation/Particle Stripping 参数、Phase Change/Phase Accretion 条件及 VOF Coupling 的 Transition Base 分别是什么？
description: 用户指南 §29.3：DPM Interaction 的 Particle Splashing、Source Smoothing、Edge Separation、Particle Stripping，以及 Phase Interaction 的 Phase Change、Phase Accretion、VOF Coupling 与 Solve Wall Film 选项表。
aliases: [Particle Splashing EWF, Source Smoothing, Phase Accretion, VOF Coupling Transition Base, ewf-strip-sep-injection, 欧拉壁膜DPM相互作用]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.3
    lines: "#L94082-#L94281"
related:
  - "[[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]"
  - "[[Fluent欧拉壁膜-膜壁边界与初始条件速查]]"
  - "[[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]"
  - "[[Fluent欧拉壁膜-相变模型与接触角参数速查]]"
  - "[[Fluent欧拉壁膜-DPM撞击模型与参数速查]]"
  - "[[Fluent欧拉壁膜-VOF转捩方向与阈值判据]]"
  - "[[Fluent欧拉壁膜-与VOF耦合的启用流程]]"
  - "[[FluentEulerian模型相定义与相间作用力]]"
  - "[[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查

> 覆盖：《Ansys Fluent User's Guide》§29.3（#L94082-#L94281）

## 定义

在 Eulerian Wall Film 对话框的 Model Options and Setup 标签中，**DPM Interaction** 标签仅在启用 DPM Coupling 时可用，定义离散相与液膜的相互作用；**Phase Interaction** 标签仅在启用 Phase Coupling 时可用，定义液膜与 Eulerian/Mixture 多相流或组分输运的相互作用（《Ansys Fluent User's Guide》§29.3，#L94196、#L94244-#L94252）。

## DPM Interaction 标签（DPM Coupling 启用时）

| 选项 | 作用 | 需指定/默认 | 出处 |
|---|---|---|---|
| Particle Splashing | 启用颗粒飞溅 | 启用后可在 Wall 对话框 Wall Film 标签指定 splashing 选项 | §29.3，#L94200-#L94202 |
| Source Smoothing | 对离散相撞击源项施加平滑，减小斑点状源分布影响 | **默认 smoothing level = 2，smoothing factor = 0.5**；可用 `define/models/eulerian-wallfilm/model-options` 调整 | §29.3，#L94204-#L94206 |
| Edge Separation | 启用边缘分离 | 需设 Separation Parameters 组：Critical Weber Number、Critical Angle、Separation Model、Random Separation（启用后新脱膜颗粒的注入位置在发生分离的边缘上随机选取） | §29.3，#L94208-#L94218 |
| Particle Stripping | 启用颗粒剥离 | 需设 Stripping Parameters 组：Critical Shear Stress、Diameter Coefficient、Mass Coefficient | §29.3，#L94222-#L94228 |

DPM 耦合另有三条注射门槛（至少一条注射、注射与膜材料物性一致、注射名须含膜材料名加连字符后缀；以及启 Edge Separation/Particle Stripping 时自动建 `ewf-strip-sep-injection` 与 `film_material_name-pcle`），见 [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]（#L94234-#L94242）。

## Phase Interaction 标签（Phase Coupling 启用时）

| 选项 | 作用 | 可用条件 / 参数 | 出处 |
|---|---|---|---|
| Phase Change | 选择 Film Vapor Material，计入液膜与气相组分相变 | 仅在 species 模型启用时可用；选中后可在 Wall 对话框 Wall Film 标签设相变参数 | §29.3，#L94254-#L94262 |
| Phase Accretion | 计算壁面二次相收集效率 | 仅当 Eulerian 或带 Slip Velocity 的 Mixture 多相模型启用时可用；需设 Phase Concentration 与 Phase Velocity | §29.3，#L94265-#L94266 |
| VOF Coupling | 选择 EWF/VOF 模型转捩判据（Transition Base） | Volume Fraction = 膜液体积与相邻单元膜壁体积之比；Height Fraction = 膜半厚度与相邻单元中心高度之比 | §29.3，#L94268-#L94272 |
| Solve Wall Film | 在气相求解期间跳过壁膜求解，但保持变量与设置处于激活状态 | 壁膜不能未初始化就求解：须先点 Initialize 按钮初始化膜变量并准备求解器 | §29.3，#L94274、#L94276-#L94278 |

**附加限制**：Phase Change 下为目标膜材料选择的 secondary phase 不能是 species mixture（#L94258）。TUI `define/models/eulerian-wallfilm/model-options` 还可定义设置与离散格式（#L94280）。

## 适用范围与边界

- DPM Interaction 标签只在 DPM Coupling 启用时出现；Phase Interaction 标签只在 Phase Coupling 启用时出现（#L94126、#L94130）。
- Phase Change 仅在 species 模型启用时可用；Phase Accretion 仅在 Eulerian 或带滑移速度的 Mixture 可用；两者条件不同，不能互相替代（#L94262、#L94264）。
- DPM 撞击模型参数与相变/接触角参数分别见关联页；本页只给选项映射。

## 相关

- [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]：DPM Coupling/Phase Coupling 的总开关与可用条件。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：Wall Film 标签的边界、源项与相互作用入口。
- [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]：DPM 耦合的注射命名、物性与自动注射。
- [[Fluent欧拉壁膜-相变模型与接触角参数速查]]：Phase Change 模型与接触角。
- [[Fluent欧拉壁膜-DPM撞击模型与参数速查]]：Particle Splashing 等撞击模型参数。
- [[Fluent欧拉壁膜-VOF转捩方向与阈值判据]]：VOF Coupling 的转捩规则。
- [[Fluent欧拉壁膜-与VOF耦合的启用流程]]：VOF 耦合启用步骤。
- [[FluentEulerian模型相定义与相间作用力]]：Eulerian 多相相间作用背景。
- [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]：VOF/Mixture/Eulerian 求解策略背景。
- [[Ansys Fluent User's Guide]]：出处原书。
