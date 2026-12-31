---
type: concept
title: Fluent宏观颗粒模型MPM-颗粒跟踪参数速查
question: Fluent 宏观颗粒模型（MPM）颗粒跟踪页有哪些参数，双向耦合、子时间步、欠松弛与传热如何设置？
description: MPM 颗粒跟踪页参数一览：Particle Zones、双向耦合、颗粒子时间步、速度欠松弛默认 1、Solve Heat Transfer 及每颗粒时间步不跨网格单元的约束。
aliases: ["MPM颗粒跟踪", "MPM Particle Tracking"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §25.4.1
    lines: "#L84434-#L84463"
related: ["[[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]]", "[[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]", "[[Fluent宏观颗粒模型MPM-曳力模型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宏观颗粒模型MPM-颗粒跟踪参数速查

> 覆盖：《Ansys Fluent User's Guide》§25.4.1（#L84434-#L84463）。页型：P-04 查表页。

## 查询对象与口径
查询对象为 MPM 对话框 Particle Tracking 标签的各控件、取值与行为。

## 键值表


### 颗粒跟踪参数（§25.4.1）

| 设置项 | 含义 / 默认值与要求 |
|:--|:--|
| Particle Zones | 可用于 MPM 的单元区域列表（`#L84440`） |
| Enable Interaction with Continuous Phase | 选中则开启颗粒与流体的双向耦合（two-way coupling）（`#L84444`） |
| Particle Sub-Timesteps within each Flow Timestep | 每个流动时间步内用于颗粒跟踪的子时间步数（`#L84448`） |
| Under-Relaxation Factor to Velocities in Touched Cells | 对颗粒所触及单元内速度的欠松弛因子，默认 **1**（`#L84452`） |
| Solve Heat Transfer | 启用能量方程；启用后必须在 Create/Modify Injection 中为颗粒材料指定 Initial Temperature 与 Specific Heat（`#L84458`） |

- **时间步判据**：颗粒时间步应保证一个时间步内颗粒不跨越超过一个 CFD 网格单元（`#L84462`）。该要求与曳力模型中颗粒子时间步约为动量松弛时间四分之一的约束配套，见 [[Fluent宏观颗粒模型MPM-曳力模型选择]]。

## 相关
- [[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]]
- [[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]
- [[Fluent宏观颗粒模型MPM-曳力模型选择]]
- [[Ansys Fluent User's Guide]]
