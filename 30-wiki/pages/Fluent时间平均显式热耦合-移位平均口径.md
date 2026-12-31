---
type: concept
title: Fluent时间平均显式热耦合-移位平均口径
question: 时间平均显式热耦合勾选 Moving Average 后，Average Over 的移位平均窗口具体怎样随耦合步移动？
description: 依据 §16.2.2.5.3 示例，Moving Average 仍按每 N 个时间步耦合一次，但数据取此前 Average Over 个时间步的滑动窗口：首个耦合在 40 步时用第 1–40 步平均，下一次在 50 步时用第 10–49 步平均。
aliases: [Moving Average 热耦合, Average Over, 时间平均显式耦合移位平均, 滑动平均耦合窗口]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.2.5.3 Time Averaged Explicit Thermal Coupling
    lines: "#L64331-#L64335"
related:
  - "[[Fluent时间平均显式热耦合-设置流程与网格分割警告]]"
  - "[[Fluent导热与对流传热求解设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent时间平均显式热耦合-移位平均口径

## 单点断言

启用 `Moving Average` 后，耦合迭代仍按 `Number of time steps per coupling iteration` 指定的频率发生，但每次使用的是**此前 `Average Over` 个时间步数据的滑动（移位）平均**（§16.2.2.5.3，`#L64333`）。

## 依据（原文示例）

- 原文示例（图 16.7 对话框设置）：**首次耦合迭代发生在第 40 个时间步**，使用前 40 个时间步（1–40）的平均数据；**下一次耦合发生在第 50 个时间步**，使用第 10 至第 49 个时间步的平均数据（`#L64335`）。
- 由该示例可读出：窗口以最新时间步为末端、长度等于 Average Over；耦合间隔与平均窗口长度可以不同（例中耦合间隔 10 步、平均窗口 40 步）。这一句是对示例数值的直接归纳。

## 边界

- Moving Average 是可选设置；不勾选时使用默认的平均口径（见 [[Fluent时间平均显式热耦合-设置流程与网格分割警告]]）。
- 窗口内数据不足时原文未给出外推规则，本页不补推。

## 相关

- [[Fluent时间平均显式热耦合-设置流程与网格分割警告]]
- [[Fluent导热与对流传热求解设置流程]]
