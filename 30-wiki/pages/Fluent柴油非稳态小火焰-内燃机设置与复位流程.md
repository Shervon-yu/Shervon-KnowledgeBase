---
type: concept
title: Fluent柴油非稳态小火焰-内燃机设置与复位流程
question: 在内燃机中启用 Diesel Unsteady Flamelet 需满足哪些条件、如何设置小火焰数、起始时刻与多循环复位事件？
description: 柴油非稳态小火焰仅用于满足压燃条件的内燃机：先设瞬态与动网格并开 DPM 相互作用，导入机制定义流组成，再设网格点数、小火焰数和起始角并定义柴油小火焰复位与惰性 EGR 重置事件。
aliases: [Diesel Unsteady Flamelet, 柴油非稳态小火焰, 柴油小火焰复位, 多循环小火焰]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.3.6
    lines: "#L72905-#L73002"
related: ["[[Fluent非预混燃烧-化学模型选型对照]]", "[[Fluent非稳态扩散小火焰-启用前提与初始化规则]]", "[[Fluent惰性EGR重置-质量分数与混合分数更新规则]]", "[[Fluent非预混燃烧-模型启用与求解全流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent柴油非稳态小火焰-内燃机设置与复位流程

> 覆盖：§20.1.3.6–§20.1.3.7（#L72905-#L73002）

## 适用前提（必须同时满足）

Diesel Unsteady Flamelet 仅适用于满足压燃条件的内燃机，不满足时不应选用（#L72905-#L72915）：

1. General 中启用 **Transient**；
2. 启用 **In-Cylinder** 动网格（Dynamics Mesh → In-Cylinder）；
3. DPM 中启用 **Interaction with Continuous Phase**。

## 设置步骤

1. **选择化学模型**：Species Model → Chemistry 选 **Diesel Unsteady Flamelet**（#L72915-#L72923）。
2. **导入 CHEMKIN 机制**（如尚未导入）：Import CHEMKIN Mechanism...，可选含污染物（NOx、碳烟等）反应；导入后 Fluent 用该机制构造柴油小火焰化学（#L72915-#L72923）。
3. **定义流组成**：在 Boundary 页给出燃料、氧化剂及（存在时）次要流的组分；再在 Boundary Conditions 中按内燃机喷射/进气设置各边界（#L72923-#L72929）。
4. **设置小火焰参数**：Flamelet 页设置：
   - **Number of Grid Points**：一维小火焰解的混合物分数网格点数；
   - **Number of Unsteady Flamelets**：要跟踪的未燃小火焰数；
   - 选 **Set Flamelet Parameters**：为每个未燃小火焰指定起始时间（以秒或曲轴转角输入；第一个小火焰自动先启用，Fluent 先只用第一个，后续小火焰在指定时刻自动引入）（#L72929-#L72940）。
5. **可选初态**：勾选 **Burnt Initial Flamelet**，使每个小火焰由化学平衡已燃态初始化；仅用于 case 初始化，适合内燃机残余气体（#L72940-#L72946）。
6. **可选流体区范围**：用 **Set Flamelet Fluid Zones** 选用于计算区域平均压力与标量耗散的小火焰流体区；不选则用全部流体域；内燃机建议只选气缸，不选进排气道（#L72946-#L72960）。
7. **执行计算**：柴油小火焰在每个时间步求解，故 **Calculate Flamelets** 为灰色不可用；PDF 表也在每个时间步计算，**Calculate PDF Table** 不可用（#L72960-#L72966）。
8. **多循环复位**：为每个循环末端定义 **Diesel Unsteady Flamelet Reset** 事件（通常在上止点/进气门开启前的曲轴转角）；若启用 Inert EGR 追踪，还要定义 **Inert EGR Reset** 事件（#L72967-#L73002）。

## 内燃机推荐设置

- 至少 **2 个未燃小火焰**：第一个模拟上一循环滞留的已燃气体，第二个在燃油喷射曲轴角开始；分次喷射（split injection）应设 **≥3 个**小火焰（#L72967-#L72987）。
- 建议启用 **Burnt Initial Flamelet**：默认 MIXED-BUT-UNBURNT 初态未考虑残余已燃气，已燃初态更真实（#L72987-#L73002）。
- 多循环运行必须设置复位事件：柴油小火焰复位在每个循环末删除全部小火焰并引入一个状态为复位前所有小火焰概率加权平均的新小火焰；Inert EGR Reset 把所选区域已燃气转为惰性、删全部小火焰并引入一个新的未燃小火焰（#L72967-#L73002）。

## 复位事件设置规则

- 位置：General → Dynamic Mesh → Events；事件类型选 **Diesel Unsteady Flamelet Reset** 或 **Inert EGR Reset**；输入发生时刻（曲轴转角，通常进气门开启前）及参与流体区（通常仅燃烧室不含进排气道）（#L72967-#L73002）。
- **Diesel Unsteady Flamelet Reset 仅在 Number of Unsteady Flamelets 大于 1 时可用**（#L72995-#L73002）。

## 边界

- 柴油小火焰模型面向压燃式内燃机；不满足三条前提时不可用，应改用平衡、稳态或非稳态扩散小火焰（§20.1.2–§20.1.3 #L72813-#L73002）。

## 相关

- [[Fluent非预混燃烧-化学模型选型对照]]
- [[Fluent惰性EGR重置-质量分数与混合分数更新规则]]
- [[Fluent惰性Inert模型-启用与初始化流程]]
- [[Fluent非预混燃烧-模型启用与求解全流程]]
