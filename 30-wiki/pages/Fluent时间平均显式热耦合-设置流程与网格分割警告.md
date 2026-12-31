---
type: howto
title: Fluent时间平均显式热耦合-设置流程与网格分割警告
question: 如何为瞬态共轭传热的耦合壁面启用 Time Averaged Explicit Thermal Coupling，纳期与移动平均怎么设？
description: 依据 §16.2.2.5.3，在 Explicit Thermal Coupling 对话框把 Coupled Wall 加入 Selected For Time-Averaged Coupling（会拆分壁面对、改变网格，先存 cas/dat），再设每个耦合迭代的时间步数与可选 Moving Average/Average Over；
aliases: [时间平均显式热耦合, Time Averaged Explicit Thermal Coupling, Explicit Thermal Coupling 对话框, 移动平均耦合]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.2.5.3 Time Averaged Explicit Thermal Coupling
    lines: "#L64307-#L64345"
related:
  - "[[Fluent松弛耦合CHT-耦合方法与频率设置流程]]"
  - "[[Fluent时间平均显式热耦合-移位平均口径]]"
  - "[[Fluent导热与对流传热求解设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent时间平均显式热耦合-设置流程与网格分割警告

## 前提与定位

- 用于**瞬态共轭传热**：流体与固体能量方程**同时**求解、但两个域通常按不同时间步推进；每个耦合周期包含若干时间步，在周期末交换热边界量，采用成熟的 Dirichlet–Neumann 显式热耦合（`#L64309-#L64311`）。
- 与松弛耦合 CHT 的区别：松弛耦合在不需要时不求解固体；本方法每个流体时间步都解固体能量（`#L64309`）。

## 步骤

1. 打开 `Physics → Model Specific → Explicit Thermal Coupling...`（`#L64313-#L64317`）。
2. 在 **Coupled Wall** 下选择要改为显式时间平均耦合的壁面对，点击 `Add>>`。弹出提示：该操作会**拆分所选壁面对（从而改变网格）**；若想保留当前数据，继续前应先保存 `.cas` 与 `.dat`；所选壁面出现在 `Selected For Time-Averaged Coupling` 下（`#L64325-#L64329`）。
3. 在 **Coupling Controls** 指定 `Number of time steps per coupling iteration`（显式耦合的每次耦合迭代包含多少个时间步）（`#L64331`）。
4. （可选）勾选 `Moving Average` 并指定 `Average Over`：Fluent 仍按 Number of time steps per coupling iteration 的频率做耦合，但使用此前 Average Over 个时间步平均后的数据（`#L64333`）。平均窗口含义见 [[Fluent时间平均显式热耦合-移位平均口径]]。
5. 点击 `OK` 关闭对话框（`#L64339`）；启用后 Fluent 会为各耦合壁自动创建所需的非稳态统计数据集（`#L64337`）。

## 边界与限制

- **网格替换后**必须重新定义瞬态显式热耦合壁面（`#L64343`）。
- 某耦合壁已选时间平均显式热耦合时，松弛耦合 CHT 会被禁用（`#L64231`）。

## 相关

- [[Fluent松弛耦合CHT-耦合方法与频率设置流程]]
- [[Fluent时间平均显式热耦合-移位平均口径]]
- [[Fluent导热与对流传热求解设置流程]]
