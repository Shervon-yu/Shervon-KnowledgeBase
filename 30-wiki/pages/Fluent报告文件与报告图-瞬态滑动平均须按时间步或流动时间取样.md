---
type: concept
title: Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样
question: Fluent 瞬态算例中带 Average Over 的报告文件或报告图，Get Data Every 应选择什么取样方式才不会拿到瞬时值？
description: §41.2.2.1–§41.2.2.2：瞬态且报告定义带 Average Over 时，Report File 的 Get Data Every 必须选 time-step 或 flow-time，否则写入的是瞬时值而不是滑动平均值；Report Plot 勾选 Plot Instantaneous Values 可单独画瞬时值。
aliases: [Get Data Every, Plot Instantaneous Values, 瞬态报告平均取样, Report File Average Over]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.2.1 Creating Report Files
  lines: "#L117332-#L117334"
- book: Ansys Fluent User's Guide
  section: §41.2.2.2 Creating Report Plots
  lines: "#L117378-#L117380"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent报告定义-Average Over滑动平均口径]]", "[[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]", "[[Fluent移动平均监视器-事后调整AverageOver的前提]]", "[[Fluent报告图-新会话默认仅显示1000个历史点]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样

## 单点断言

当报告文件所用的报告定义带有 **Average Over > 1** 且在**瞬态**计算中运行时，**Report Files 的 Get Data Every 必须设为 time-step 或 flow-time**；若选迭代数（iteration）等其它取样方式，写进文件的是报告定义的**瞬时值**而不是滑动平均值（§41.2.2.1 #L117332-#L117334）。

## 依据与行为

- **Report File** 记录的是报告定义的值；带 Average Over 时，写入文件的是平滑后的平均值。手册在 Report Files 的说明中明确：瞬态情况下有 Average Over 时，Get Data Every 必须使用 time-step 或 flow-time，否则文件记录的是瞬时值（§41.2.2.1 #L117332-#L117334）。
- **Report Plot** 默认绘制报告定义的平均值；若还要在同一张图中单独看到瞬时值，可在创建/编辑报告图时勾选 **Plot Instantaneous Values**（§41.2.2.2 #L117378-#L117380）。该勾选只影响图上是否叠加瞬时值曲线，不改变报告文件写入口径。
- 要让 Report Plot 或 Report File 使用瞬时值，报告定义本身必须保留瞬时值：对应的 Retain Instantaneous Values 选项及启用条件见 [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]。

## 常见陷阱与核对

| 现象 | 可能原因 | 核对动作 |
|---|---|---|
| 瞬态报告文件曲线随每次迭代剧烈波动，看不到预期滑动平均 | Get Data Every 没选 time-step/flow-time，写入的是瞬时值 | 打开 Report Files 编辑该文件，检查 Get Data Every（§41.2.2.1 #L117332-#L117334） |
| 报告图上只有一条平均曲线，没有瞬时值 | 未勾选 Plot Instantaneous Values | 编辑报告图，勾选 Plot Instantaneous Values（§41.2.2.2 #L117378-#L117380） |
| 事后想改 Average Over 看不同显示区间 | 受到初始窗口和 Retain 设置约束 | 见 [[Fluent移动平均监视器-事后调整AverageOver的前提]] |

## 相关

- [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]
- [[Fluent报告图-新会话默认仅显示1000个历史点]]
- [[Fluent移动平均监视器-事后调整AverageOver的前提]]
- [[Fluent报告历史-ClearData删文件与清内存的区别]]
