---
type: concept
title: Fluent移动平均监视器-事后调整AverageOver的前提
question: Fluent 计算完成后想调整报告图的 Average Over 来查看不同滑动平均区间，开始计算前必须怎样设置报告定义？
description: §41.2.2.3：Moving Average Monitors 允许求解后修改报告图的 Average Over 只改变显示区间并重新绘图，无需重算；前提是报告定义初始 Average Over≥2 且启用 Retain Instantaneous Values，使瞬时值被保留供不同窗口重算。
aliases: [Moving Average Monitors, 事后调整Average Over, Average Over显示区间, 移动平均监视器]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.2.3 Moving Average Monitors
  lines: "#L117406-#L117468"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent报告定义-Average Over滑动平均口径]]", "[[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]", "[[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]", "[[Fluent报告图-新会话默认仅显示1000个历史点]]", "[[Fluent报告历史-ClearData删文件与清内存的区别]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent移动平均监视器-事后调整AverageOver的前提

## 单点断言

Fluent 的 **Moving Average Monitors** 功能允许在求解完成后修改报告图的 **Average Over**，只改变显示的平均区间并重新绘图，**不需要重跑求解器**；但开始计算前必须把报告定义设为 **Average Over ≥ 2** 并保持 **Retain Instantaneous Values** 启用，让瞬时值被保留下来用于按新窗口重算（§41.2.2.3 #L117406-#L117468）。

## 手册依据与机制

| 环节 | 要求/行为 | 出处 |
|---|---|---|
| 事后调整对象 | 报告图（Report Plot）的 Average Over；改后仅改变滑动平均的**显示区间** | §41.2.2.3 #L117406-#L117468 |
| 初始报告定义 | Average Over 应一开始就设为大于 1（≥2）；默认 1 的报告定义没有滑动平均历史可供重算 | §41.2.2.3；平均口径见 [[Fluent报告定义-Average Over滑动平均口径]] |
| 瞬时值保留 | 保持 **Retain Instantaneous Values** 勾选，使瞬时值数据被保留；该选项在 Average Over > 1 时才出现，启用条件见 [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]] | §41.2.2.3；§41.2.2.1 |
| 报告文件配合 | Report File 需启用 **Write Instantaneous Values**，把瞬时值写入文件，才能事后重新计算不同区间平均 | §41.2.2.3 #L117406-#L117468 |
| 不勾选 Retain 的后果 | 未保留瞬时值则没有原始瞬时序列，改 Average Over 无法重算新窗口平均，只能重跑 | §41.2.2.3 |

## 操作判据

1. **计算前**：在报告定义中把 Average Over 设为大于 1 的窗口，并勾选 Retain Instantaneous Values；若还要事后从文件重算，则在对应 Report File 中启用 Write Instantaneous Values（§41.2.2.3，§41.2.2.1）。
2. **计算后**：在监视器/报告图中修改 Average Over，然后重新绘图；图上显示的是新区间上的滑动平均，求解结果不变（§41.2.2.3 #L117406-#L117468）。
3. **若想同时看瞬时值**：报告图需勾选 Plot Instantaneous Values，见 [[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]。
4. 若显示历史被 1000 点截断，调大 Report Plot Data History Size，见 [[Fluent报告图-新会话默认仅显示1000个历史点]]。

## 相关

- [[Fluent报告定义-Average Over滑动平均口径]]
- [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]
- [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]
