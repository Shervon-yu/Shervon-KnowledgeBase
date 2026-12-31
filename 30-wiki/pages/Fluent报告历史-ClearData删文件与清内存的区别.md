---
type: concept
title: Fluent报告历史-ClearData删文件与清内存的区别
question: Fluent 的 Report Files 与 Report Plots 在执行 Clear Data 时分别清除什么，之后新建同名报告文件会怎样？
description: §41.2.2.4：Clear Data 对 Report Files 清除对应的磁盘历史文件并让同名报告文件重新开始记录，对 Report Plots 则清除内存中的绘图历史数据；两者作用对象不同，清之前需确认要保留的历史是否已另存。
aliases: [Clear Data, 清除报告历史, 清空报告文件数据, 清除报告图数据]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.2.4 Clearing File and Plot Histories
  lines: "#L117470-#L117482"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent报告图-新会话默认仅显示1000个历史点]]", "[[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]", "[[Fluent移动平均监视器-事后调整AverageOver的前提]]", "[[Fluent直方图-控制台报告内容与Print入口]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent报告历史-ClearData删文件与清内存的区别

## 单点断言

**Clear Data 对 Report Files 清除的是磁盘上的历史文件，对 Report Plots 清除的是内存中的绘图历史**。因此清 Report File 后，已写到磁盘的旧历史不可再从该文件读回；清 Report Plot 则只是把图上历史清掉（§41.2.2.4 #L117470-#L117482）。

## 两种对象的行为对照

| 菜单入口 | 作用对象 | 清除后效果 | 出处 |
|---|---|---|---|
| Report Files → Clear Data | 报告文件的历史数据（系统管理的磁盘文件） | 旧文件被清除；此后重新创建/记录同名报告文件会从头开始写新文件 | §41.2.2.4 #L117470-#L117482 |
| Report Plots → Clear Data | 报告图的绘图历史（内存中） | 图形历史被清空，求解器结果/其他报告文件不因此被删 | §41.2.2.4 #L117470-#L117482 |

- 手册把二者并列在 Clearing File and Plot Histories 小节说明，目的就是提醒：一个是**文件历史**，一个是**绘图历史**，不要混用（§41.2.2.4 #L117470-#L117482）。
- 需要保留历史时，应在 Clear Data 前确认旧数据是否还有价值；若在迭代/时间推进后重新创建同名 Report File，相当于重新开始记录，不要把它当成在原文件上续写（§41.2.2.4）。

## 与其他监视器设置的区别

- 显示历史点数（默认 1000）不是 Clear Data：它只是图上显示多少点，见 [[Fluent报告图-新会话默认仅显示1000个历史点]]。
- 事后改 Average Over 只改显示窗口，不删除求解结果或历史文件，见 [[Fluent移动平均监视器-事后调整AverageOver的前提]]。
- 清空报告图不会改写 Report File 的 Get Data Every 采样设置，见 [[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]。

## 相关

- [[Fluent报告图-新会话默认仅显示1000个历史点]]
- [[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]
- [[Fluent移动平均监视器-事后调整AverageOver的前提]]
