---
type: concept
title: Fluent通量报告-压力功与黏性功适用条件
question: Fluent Flux Report 的 Pressure Work Rate 与 Viscous Work Rate 两个报告项各自的物理口径、启用条件与读入已有结果后的行为是什么？
description: 依据 §52.2.48：Pressure Work Rate 为流体相对相邻固体法向运动的压力能量传递（仅流体侧），需能量方程+absolute velocity formulation+Frame/Mesh Motion；Viscous Work Rate 为黏性应力与速度乘积在外边界积分，需能量方程+pressure-based；读入后黏性功为 0，须至少迭代一次或一个时间步。
aliases: [Pressure Work Rate, Viscous Work Rate, Flux Report, pressure work, viscous work]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.48（Flux Report，Pressure/Viscous Work Rate）
    lines: "#L163036-#L163042"
related:
  - "[[Fluent移动固体壁面传热通量报告含对流项]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Fluent报告定义-多区域与表面默认合并口径]]"
  - "[[FluentFluxReports-报告项启用条件速查]]"
  - "[[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent通量报告-压力功与黏性功适用条件

《Ansys Fluent User's Guide》§52.2.48（#L163036-#L163042）说明 Flux Report 中 Pressure Work Rate 与 Viscous Work Rate 两个报告项的物理含义、可用条件及读入已有结果后的行为。本页为 **P-04 查表页**：按报告项名（键）查其口径与条件；读入数据后黏性功为零的单点规则已另见 B32 的 P-01 页，本页将该行为保留为报告项键值的一列并互相链接。

## 查询对象与口径

- 查询键（Flux Report 报告项名）：`Pressure Work Rate`、`Viscous Work Rate`（§52.2.48）。
- 值：物理口径、必须启用的模型/求解器等前置条件、读入已有 case/data 后的行为、理论出处。
- 口径：两者都是对所选边界区域计算的功速率；能量方程是共同前提，但其余启用条件不对称（详见键值表）。本页不重建 Theory Guide 式 25.1、25.2，也不给数值算例。

## 键值表

| 报告项（键） | 物理口径 | 启用条件 | 读入已有 case/data 后 | 出处 |
|:---|:---|:---|:---|:---|
| **Pressure Work Rate** | 对所选边界区域计算的压力功速率：在流体区相对相邻固体区发生法向运动时，由压力引起的能量传递（Theory Guide 式 25.1）；该压力功只作用在**流体侧**，不在固体侧 | ①**能量方程必须启用**；②**必须选择 absolute velocity formulation**；③必须在 Fluid 对话框启用 **Frame Motion 和/或 Mesh Motion**。手册此条未提额外求解器限制 | 手册此条未说重置为零；本页不推断清零 | §52.2.48 #L163038 |
| **Viscous Work Rate** | 对所选边界区域计算的黏性功速率：等于黏性应力与速度的乘积在计算域外边界的积分，边界法向指向域内（Theory Guide 式 25.2） | ①**能量方程必须启用**；②**必须选择 pressure-based solver**。手册此条未提速度形式或 Frame/Mesh Motion 要求 | **读入后黏性功为 0**；必须至少运行一次迭代或一个时间步才能获得该值（该单点断言另见 [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]） | §52.2.48 #L163042 |

## 未定项与边界

- **两者可用条件不对称**：Pressure Work Rate 要求能量方程 + absolute velocity formulation + Frame Motion 和/或 Mesh Motion（#L163038）；Viscous Work Rate 要求能量方程 + pressure-based solver（#L163042）。不要给黏性功添加原文未写出的速度形式或动网格条件，也不要给压力功删减条件或添加原文未写出的求解器限制。
- Pressure Work Rate 为**仅流体侧**而不是固体侧（#L163038），不要把它归到固体壁面的压力功上。
- 读入 case/data 后黏性功清零、需再迭代/时间步，是 **Viscous Work Rate** 条款；原文没有对 Pressure Work Rate 作同样“清零”说明，本页不推断。该副作用为 P-01 单点，已由 B32 页单独承载；本页只在 Viscous 行保留其位置并链接，不另立结论。
- 本页不重建 Theory Guide 式 25.1、25.2；Flux Report 的多区域合并、Average Over 等输出口径见 [[Fluent报告定义-多区域与表面默认合并口径]]；B32 的 Flux Reports 总表见 [[FluentFluxReports-报告项启用条件速查]]。

## 相关

- [[Fluent移动固体壁面传热通量报告含对流项]]：瞬态通量与移动壁面通量的已知口径边界。
- [[Fluent求解模式与分析能力范围]]：能量方程、压力/密度基与速度形式等求解能力背景。
- [[Fluent报告定义-多区域与表面默认合并口径]]：Flux 等八类报告定义的区域/表面合并口径。
- [[FluentFluxReports-报告项启用条件速查]]：B32 建的 Flux Reports 报告项含义与启用条件总表。
- [[Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步]]：B32 建的 Viscous Work Rate 初始化副作用 P-01 单点页。
- [[Ansys Fluent User's Guide]]
