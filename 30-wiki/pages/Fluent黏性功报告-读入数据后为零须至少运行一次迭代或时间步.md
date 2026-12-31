---
type: concept
title: Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步
question: Fluent 的 Flux Reports 读入已有 case 与 data 后 Viscous Work Rate 为零时，需要满足什么重算条件才能得到该项数值？
description: 依据 §51.20.1，读入 case 和 data 文件后 Viscous Work Rate 为 0，必须至少运行一次迭代或一个时间步才能获得该值；该项要求能量方程开启且 pressure-based 求解器，按 Theory Guide 式 25.2 在外边界积分。
aliases: [Viscous Work Rate, Fluent黏性功, Flux Reports viscous work, 黏性功率为零]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.20 Reports Task Page
    lines: "#L157295-#L158356"
  - book: Ansys Fluent User's Guide
    section: §51.20.1 Flux Reports Dialog Box
    lines: "#L157375-#L157447"
related:
  - "[[FluentFluxReports-报告项启用条件速查]]"
  - "[[Fluent通量报告-压力功与黏性功适用条件]]"
  - "[[Fluent移动固体壁面传热通量报告含对流项]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent黏性功报告-读入数据后为零须至少运行一次迭代或时间步

## 单点断言

Flux Reports 读入已有 case 和 data 文件后，**Viscous Work Rate 的值为 0**；要得到该值，**必须至少运行一次迭代或一个时间步**（§51.20.1，`#L157413`）。

## 依据

- **读入后的状态**：原文明确“读入 case 和 data 文件后，黏性功率为 0；必须至少运行一次迭代或一个时间步才能获得其值”（`#L157413`）。
- **定义与口径**：Viscous Work Rate 是黏性应力与速度乘积在区域外边界的积分，边界法向指向域内（Theory Guide 式 25.2）（`#L157411-#L157413`）。
- **可用前提**：能量方程开启，且使用 pressure-based 求解器（`#L157411-#L157413`）；Fluid 对话框中启用 Frame Motion 和/或 Mesh Motion 的要求只写在 Pressure Work Rate 条目，不扩到本项（对照 `#L157405-#L157409`）。
- **位置**：Results 中每个边界列出各报告项，下方为各区域之和，Compute 更新 Net Results（`#L157431-#L157441`）；报告项全表见 [[FluentFluxReports-报告项启用条件速查]]。

## 适用范围与边界

- 读入 case/data 本身不等价于得到黏性功；最少推进“一次迭代或一个时间步”是获得该值的必要条件（`#L157413`）。原文没有保证推进后数值一定非零（若物理积分本身为零仍可能为零），本页只断言“至少运行一次迭代或一个时间步才能得到其值”。
- 原文没有说明内部清零机制，本页不补写实现原因。
- 此“读入后为 0”的口径只写在 Viscous Work Rate 条目；**不要推广到 Pressure Work Rate**，后者没有同样说明（`#L157405-#L157413`）。
- 与 §52.2.48 的同一主题页对照见 [[Fluent通量报告-压力功与黏性功适用条件]]。

## 相关

- [[FluentFluxReports-报告项启用条件速查]]
- [[Fluent通量报告-压力功与黏性功适用条件]]
- [[Fluent移动固体壁面传热通量报告含对流项]]
- [[Fluent求解模式与分析能力范围]]
- [[Ansys Fluent User's Guide]]
