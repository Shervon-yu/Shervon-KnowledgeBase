---
type: concept
title: Fluent报告图-新会话默认仅显示1000个历史点
question: Fluent 新会话中 Report Plot 默认最多显示多少个历史数据点，在哪里可以调整？
description: §41.2.2.2：新会话的 Report Plot Data History Size 默认为 1000 点，报告图只显示历史中的 1000 个点；可在 Preferences 的 Report Plot Data History Size 中增大该显示点数，避免曲线在高迭代数下被截断显示。
aliases: [Report Plot Data History Size, 报告图1000点, 报告图历史显示点数, Report Plot history]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.2.2 Creating Report Plots
  lines: "#L117382-#L117390"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]", "[[Fluent移动平均监视器-事后调整AverageOver的前提]]", "[[Fluent报告历史-ClearData删文件与清内存的区别]]", "[[FluentXY图与直方图-数据来源与选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent报告图-新会话默认仅显示1000个历史点

## 单点断言

新会话中 Fluent 的 **Report Plot Data History Size 默认为 1000**，即报告图只显示 1000 个历史数据点；长迭代/长时间序列的后段会因显示历史上限而看不到。可在 **Preferences** 里增大 Report Plot Data History Size（§41.2.2.2 #L117382-#L117390）。

## 依据与说明

- 手册在 Creating Report Plots 的注意事项中说明：**new sessions 默认只显示 1000 points**，可在 Preferences 中更改 Report Plot Data History Size（§41.2.2.2 #L117382-#L117390）。
- 这是**报告图显示历史点数**的上限，不是求解器不计算、也不是 Report File 只写 1000 个点；若要把完整历史保存到磁盘另见 Report Files 的写文件口径（§41.2.2.1；完整历史数据与报告文件关系见 [[Fluent报告历史-ClearData删文件与清内存的区别]]）。
- 当图上曲线看起来“只保留最近一段”而报告文件仍在增长时，优先检查该 Preference，而不是重新求解（§41.2.2.2 #L117382-#L117390）。

## 操作建议

1. 长迭代稳态或瞬态滑动平均绘图前，先在 Preferences 把 **Report Plot Data History Size** 调大到覆盖全程所需点数（增大值会占用更多内存/资源，按实际需要设）（§41.2.2.2 #L117386-#L117390）。
2. 报告图的瞬时值叠加由 Plot Instantaneous Values 控制，与 1000 点显示上限是两个不同开关，见 [[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]。
3. 事后改 Average Over 窗口的前提见 [[Fluent移动平均监视器-事后调整AverageOver的前提]]。

## 相关

- [[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]
- [[Fluent报告历史-ClearData删文件与清内存的区别]]
- [[FluentXY图与直方图-数据来源与选项速查]]
