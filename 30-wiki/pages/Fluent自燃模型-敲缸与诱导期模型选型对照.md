---
type: concept
title: Fluent自燃模型-敲缸与诱导期模型选型对照
question: 在 Fluent 中模拟自燃时应按什么准则选 Knock（敲缸）模型还是 Ignition Delay（着火延迟）模型，二者分别必须配合哪种燃烧模型，以及各自提供哪些相关性选项？
description: 自燃需瞬态；Knock 用于SI敲缸，Ignition Delay 用于柴油机着火；Species Transport 只配 Ignition Delay，Premixed 只配 Knock，Partially Premixed 皆可；Ignition Delay 用 Hardenburg（重型柴油机）或 Generalized；Knock 用 Douaud 或 Generalized。
aliases: [Autoignition models selection, Knock Model, Ignition Delay Model, Hardenburg correlation, Douaud correlation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §21.2
    lines: "#L75262-#L75367"
related: ["[[Fluent自燃模型-相关性参数速查]]", "[[Fluent火花模型-启用与火花设置流程]]", "[[Fluent预混燃烧-启用与求解流程]]", "[[Fluent部分预混-启用与求解流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自燃模型-敲缸与诱导期模型选型对照

> 覆盖：§21.2 Using the Autoignition Models（#L75262-#L75367，含图 21.3 Spark Ignition 模型、图 21.4 Knock Model、图 21.5 Ignition Delay Model 等）

## 选择任务与约束

自燃是**化学反应动力学驱动**现象；Fluent 用两类化学动力学模型捕捉：**Knock 模型**（火花点火发动机敲缸）与 **Ignition Delay 模型**（柴油机着火延迟）。二者仅在**瞬态**公式可用，并须启用相应粒子的输运与燃烧/气体反应模型 #L75264-#L75274。

## 候选模型 × 燃烧模型兼容矩阵

| 燃烧/输运模型 | Knock 模型（敲缸） | Ignition Delay 模型（着火延迟） | 依据 |
|:---|:---|:---|:---|
| **Species Transport** | 不适用 | **可用（唯一可选项）**；须启用 volumetric reactions；需选 Fuel Species | #L75274-#L75280 |
| **Premixed Combustion** | **可用（唯一可选项）** | 不适用 | #L75274-#L75280 |
| **Partially Premixed Combustion** | 可用 | 可用（两者皆可） | #L75274 |

说明：在 Species Transport 与 Partially Premixed 模型下选 Ignition Delay 时会出现 Fuel Species 下拉列表；相关选项见下批参数页 #L75280、#L75290。

## 相关式候选（按机理选择）

| 模型 | 可选相关性 | 适用对象 | 依据 |
|:---|:---|:---|:---|
| Ignition Delay | **Hardenburg** | 重型柴油机自燃延迟常用 | #L75292-#L75306 |
| Ignition Delay | **Generalized**（理论指南式 10.9） | 通用式：可调温度、压力、当量比、辛烷值、转速指数等 | #L75292、#L75308-#L75312 |
| Knock | **Douaud** | 火花点火（SI）发动机敲缸经验式 | #L75320-#L75334 |
| Knock | **Generalized**（理论指南式 10.9） | 通用式 | #L75336-#L75340 |

## 推荐分支与验证

1. **优先按燃烧模型定候选**：用 Species Transport（有限速率/PDF 气相燃烧）模拟柴油自燃 → 只能选 Ignition Delay；用 Premixed C/G 方程模拟 SI 敲缸 → 只能选 Knock；用 Partially Premixed → 按物理问题二选一或并用 #L75274。
2. 问题为**重型柴油机着火延迟**：优先看 **Hardenburg**；须调整温度/压力/当量比以外因素时选 **Generalized** #L75292-#L75312。
3. 问题为 **SI 发动机敲缸**：优先看 **Douaud**；需更通用拟合时选 **Generalized** #L75320-#L75340。
4. 验证：瞬态时间步内检查 Knock/ignition 指标或温度/压力峰值出现时刻是否与实验/文献延迟期一致；模型相关常数来自理论指南对应节，可按标定数据调整（见参数速查页）#L75354-#L75362。

## 边界

- 未用瞬态、或未启用对应反应模型时选项不可用/灰化 #L75264-#L75274。
- 不是所有燃烧模型都同时支持两模型：Species Transport 不能选 Knock；Premixed 不能选 Ignition Delay；Partially Premixed 是唯一两者皆可的 #L75274-#L75280。
- 相关式不是通用物理常数：Hardenburg 偏重型柴油机；Douaud 偏 SI；Generalized 需更多拟合参数，无标定数据时谨慎 #L75292-#L75340。
- 勿把敲缸模型与火花模型混淆：火花模型描述强制点火源（§21.1），自燃模型描述末端气体/压燃的自发化学反应；两者可同时用于 SI 发动机敲缸计算但角色不同 #L75194、#L75262-#L75264。

## 相关

- [[Fluent自燃模型-相关性参数速查]]
- [[Fluent火花模型-启用与火花设置流程]]
- [[Fluent预混燃烧-启用与求解流程]]
- [[Fluent部分预混-启用与求解流程]]
