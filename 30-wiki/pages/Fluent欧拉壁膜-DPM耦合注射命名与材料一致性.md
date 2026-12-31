---
type: concept
title: Fluent欧拉壁膜-DPM耦合注射命名与材料一致性
question: Fluent 欧拉壁膜启用 DPM Coupling 时，对注射（injection）的数量、材料物性和命名有什么要求，启用 Edge Separation/Particle Stripping 时会自动创建什么名称的注射与材料？
description: 用户指南 §29.3：EWF 启用 DPM Coupling 时至少建一条用于形成壁膜的注射；注射与膜材料物性须相同，注射名须含膜材料名加连字符后缀；启用分离/剥离时自动创建 ewf-strip-sep-injection。
aliases: [ewf-strip-sep-injection, water-liquid-particle, DPM Coupling injection, film_material_name-pcle, 欧拉壁膜注射命名]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.3
    lines: "#L94082-#L94281"
related:
  - "[[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]"
  - "[[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]"
  - "[[Fluent欧拉壁膜-膜壁边界与初始条件速查]]"
  - "[[Fluent欧拉壁膜-DPM撞击模型与参数速查]]"
  - "[[Fluent壁膜凝结-启用步骤与限制]]"
  - "[[Fluent壁膜-初始化patch流程与膜质量公式]]"
  - "[[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-DPM耦合注射命名与材料一致性

> 覆盖：《Ansys Fluent User's Guide》§29.3（#L94082-#L94281）

## 定义

当欧拉壁膜（EWF）启用 DPM Coupling 时，离散相颗粒可撞击并形成/影响壁膜（《Ansys Fluent User's Guide》§29.3，#L94124-#L94126）。此时对用于形成壁膜的注射有如下三项要求（#L94234-#L94242）：

| 要求 | 具体规则 | 出处 |
|---|---|---|
| 注射数量 | 使用 DPM Coupling 时，**至少必须创建一条 injection** 用于形成壁膜（wall film formation） | §29.3，#L94238 |
| 材料物性 | 注射材料（injection material）与膜材料（film material）**必须具有相同的物性** | §29.3，#L94240 |
| 注射命名 | 用于形成壁膜的每条注射的名称，必须包含赋给壁膜的材料名，后接一个以连字符 `-` 分隔的任意后缀；示例：膜材料 `water-liquid` → 合法注射/注射材料名 `water-liquid-particle` | §29.3，#L94240 |

## 自动创建的分离/剥离跟踪注入

当 **Edge Separation** 和/或 **Particle Stripping** 启用时，Fluent 会自动创建一条名为 `ewf-strip-sep-injection` 的注射，并自动赋予名为 `film_material_name-pcle` 的材料，用于跟踪分离（separated）和/或剥离（stripped）的颗粒（#L94242）。

## 做法与边界

- DPM Coupling 选项只在 DPM 模型已启用时可用（#L94126）；因此上述要求只在 DPM 与 EWF 同时使用时触发。
- 注射命名要求只针对“用于形成壁膜的注射”；自动创建的 `ewf-strip-sep-injection` 是 Edge Separation/Particle Stripping 的跟踪用注射，由 Fluent 自动生成，不是用户用于形成壁膜的注射（#L94240、#L94242）。
- 原文未规定后缀必须叫什么名称，只要求“材料名 + 连字符 + 任意后缀”；示例中的 `-particle` 是例子，不是强制后缀（#L94240）。
- 撞击/飞溅模型与参数见 [[Fluent欧拉壁膜-DPM撞击模型与参数速查]]；Particle Splashing/Edge Separation/Particle Stripping 开关位置见 [[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]。

## 相关

- [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]：DPM Coupling 开关与 DPM 模型前提。
- [[Fluent欧拉壁膜-DPM相变与VOF相互作用选项速查]]：Particle Splashing、Edge Separation、Particle Stripping 选项。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：Wall Film 标签的 DPM Interaction 入口。
- [[Fluent欧拉壁膜-DPM撞击模型与参数速查]]：撞击模型与参数。
- [[Fluent壁膜凝结-启用步骤与限制]]：拉格朗日壁膜中的注射/材料要求对照。
- [[Fluent壁膜-初始化patch流程与膜质量公式]]：拉格朗日壁膜初始化对照。
- [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]：LWF 的启用流程对照。
- [[Ansys Fluent User's Guide]]：出处原书。
