---
type: concept
title: Fluent辐射更新频率-稳态与瞬态间隔默认值
question: 稳态与瞬态辐射计算中 Update Radiation Based On、Iteration Interval、Time Step Interval、Time Interval 的默认值和语义是什么？
description: 依据 §16.3.9.6，DTRM/S2S/DO/MC 稳态只能按 iteration，默认 Iteration Interval 10；压力基求解器 S2S 且先关能量解流场时应降到 1 或 2；瞬态可按 time-step（Time Step Interval 默认 1，
aliases: [Update Radiation Based On, Iteration Interval 默认10, Time Step Interval, flow-time 辐射更新, Time Steps per Solar Load Update 区别]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.9.6 Iteration Parameters For Radiation Solve Frequency
    lines: "#L65712-#L65740"
related:
  - "[[Fluent辐射解策略-各模型参数默认值速查]]"
  - "[[Fluent辐射残差与临时关闭-各模型口径速查]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# Fluent辐射更新频率-稳态与瞬态间隔默认值

## 查询表

适用模型：DTRM、S2S、DO、MC；控制连续相求解过程中辐射场更新频率（§16.3.9.6，`#L65714`）。

| 仿真类型 | 选项 | 默认值 | 语义 | 出处 |
|:---|:---|:---|:---|:---|
| 稳态 | `Update Radiation Based On` | 只能为 `iteration` | — | `#L65718` |
| 稳态 | `Iteration Interval` | **10** | 每 10 次解迭代算一次辐射；增大可加快计算但可能拖慢整体收敛 | `#L65718` |
| 稳态（特例） | 压力基求解器 + S2S，且先关能量方程解流场 | 把 Iteration Interval 从 10 **降到 1 或 2** | 保证 radiosity 收敛；保持 10 可能流动与能量残差已收敛而提前终止，radiosity 尚未收敛 | `#L65726` |
| 瞬态 | `Update Radiation Based On` | 可选 `time-step` 或 `flow-time` | — | `#L65732` |
| 瞬态，按 time-step | `Time Step Interval` | **1** | 数字为 2 表示每隔一个时间步更新辐射场 | `#L65738` |
| 瞬态，按 time-step | `Iteration Interval` | **0** | 0 表示在该时间步的**首次迭代之后**更新辐射场 | `#L65738` |
| 瞬态，按 flow-time | `Time Interval`（秒） | **1 s** | 每 1 s 流动时间更新一次辐射场 | `#L65740` |
| 瞬态，按 flow-time | `Iteration Interval` | **0** | 0 表示**只按 Time Interval 条件**更新；取 5 表示时间步内每 5 次迭代更新一次 | `#L65740` |

## 边界

- 原文对 time-step 的 Iteration Interval=5 解释为"每个 timestep 内每 5 次迭代更新辐射场"；对 flow-time 的 Iteration Interval=5 同样说明为每 5 次迭代更新，但需同时满足 Time Interval 条件（`#L65738-#L65740`）。
- 该频率不是 P-1 的迭代参数；P-1 每次迭代更新残差（见 [[Fluent辐射残差与临时关闭-各模型口径速查]]）。
- 太阳负荷的更新频率 `Time Steps per Solar Load Update` 是另一参数，见太阳负荷页面。

## 相关

- [[Fluent辐射解策略-各模型参数默认值速查]]
- [[Fluent辐射残差与临时关闭-各模型口径速查]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
