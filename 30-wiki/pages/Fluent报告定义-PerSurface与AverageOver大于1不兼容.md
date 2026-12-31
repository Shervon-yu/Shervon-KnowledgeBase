---
type: concept
title: Fluent报告定义-PerSurface与AverageOver大于1不兼容
question: 为什么 Fluent 报告定义同时启用 Per Surface（或 Per Zone）与 Average Over 大于 1 时只能得到无效的合并净值？
description: §41.2、§41.3：Per Surface/Per Zone 与 Average Over>1 不兼容；多选只生成一个合并净值，不能拆出逐面或逐区滑动平均值，需为每个面/区单独建报告定义。Average Over>1 的输出参数为无效净值。
aliases: [Per Surface Average Over, Per Zone 不兼容, 报告定义滑动平均净值, 多选报告定义合并]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.1 Creating Report Definitions
  lines: "#L116788-#L116794"
- book: Ansys Fluent User's Guide
  section: §41.3 Creating Output Parameters
  lines: "#L117532-#L117542"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent报告定义-Average Over滑动平均口径]]", "[[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]", "[[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]", "[[Fluent移动平均监视器-事后调整AverageOver的前提]]", "[[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]", "[[Fluent报告定义-多区域与表面默认合并口径]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent报告定义-PerSurface与AverageOver大于1不兼容

## 单点断言

在 Fluent 报告定义中，**Per Surface（逐表面）或 Per Zone（逐区域）与 Average Over > 1 不兼容**：勾选 Per Surface/Per Zone 后，每个表面或区域必须有各自独立的报告定义；如果多选还指望得到逐面/逐区的滑动平均值，只能得到合并净值，它不反映 Average Over（§41.2.1 #L116788-#L116794，§41.3 #L117542）。

## 原文要点

- **Per Surface / Per Zone 的作用**：让报告定义分别对每一个被选中的表面/区域计算，而不是把多个选择合并成一个值（§41.2.1）。
- **多选的默认后果**：报告定义对话框会为所有选中项产生合并结果；勾选 Per Surface/Per Zone 可拆成独立项，但与 Average Over > 1 不能同时满足（§41.2.1 #L116788-#L116794）。
- **Average Over**：默认值为 1；大于 1 时表示最近 N 次迭代或时间步的滑动平均（具体口径见 [[Fluent报告定义-Average Over滑动平均口径]]）。滑动平均要求每个报告项各自有一段历史序列，因此不能与会把多个选择合并成一个净值的 Per Surface/Per Zone 共存（§41.3 #L117542）。
- **输出参数侧的同一条限制**：创建 Output Parameter 时，Per Surface/Per Zone 多选仍只生成一个合并输出参数；Average Over 必须为 1，否则该输出参数是无效的净值（§41.3 #L117542），另见 [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]。

## 正确做法

1. 需要逐面或逐区的报告值时，**为每个表面/区域单独创建报告定义**（不要靠一次对话框多选后勾选 Per Surface/Per Zone 再叠加 Average Over）（§41.2.1 #L116788-#L116794）。
2. 每个单独的报告定义再分别设置 Average Over、Retain Instantaneous Values 等滑动平均选项；窗口口径与保留瞬时值条件见相关页。
3. 若要汇总成单个净平均，可另建一个合并定义并仅对其设置 Average Over；但该合并值不能替代逐面/逐区值（§41.3 #L117542）。

## 适用范围与边界

- 本页只限定 **报告定义/输出参数** 中 Per Surface/Per Zone 与 Average Over 的组合；Report Plot 的 1000 点显示上限见 [[Fluent报告图-新会话默认仅显示1000个历史点]]，它与这里的“合并净值”是不同问题。
- 平均窗口的默认值、样本不足时的处理见 [[Fluent报告定义-Average Over滑动平均口径]]；保留瞬时值的启用条件见 [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]；多区域/表面默认是否合并见 [[Fluent报告定义-多区域与表面默认合并口径]]。

## 相关

- [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]
- [[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]
- [[Fluent移动平均监视器-事后调整AverageOver的前提]]
