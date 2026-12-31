---
type: concept
title: Fluent直方图-控制台报告内容与Print入口
question: Fluent 的 Histogram 除了绘图外，怎样把统计结果打印到控制台，打印报告包含哪些统计信息？
description: §41.10：Histogram 可报告所选变量/函数在全体单元上的分布，内容包括单元数、所选变量或函数的取值范围，以及落入各区间单元的百分比；在 Histogram 对话框中点击 Print 即可把直方图统计打印到控制台而非绘图；图形参数与入口另见既有 XY 图与直方图页面。
aliases: [Histogram Report, 直方图报告, 直方图Print, 控制台直方图]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.10 Histogram Reports
  lines: "#L118138-#L118149"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentXY图与直方图-数据来源与选项速查]]", "[[Fluent报告历史-ClearData删文件与清内存的区别]]", "[[Fluent求解摘要报告-两种输入摘要的内容与输出速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent直方图-控制台报告内容与Print入口

## 单点断言

Fluent 的 **Histogram** 不仅能画直方图，还可把统计报告**打印到控制台**；控制台内容包含：**单元数（number of cells）、所选变量/函数的取值范围（range）、以及每个区间内单元数占总单元数的百分比**（§41.10 #L118138-#L118149）。在 Histogram 对话框中点击 **Print** 而不是 **Plot** 即可输出到控制台（§41.10）。

## 手册依据

| 项目 | 手册口径 | 出处 |
|---|---|---|
| 功能 | Histogram 报告可打印到控制台或绘成直方图 | §41.10 #L118138-#L118149 |
| 报告信息 1 | 单元数量（number of cells） | §41.10 |
| 报告信息 2 | 所选变量或函数的数值范围（range of selected variable/function） | §41.10 |
| 报告信息 3 | 落入每个区间的单元数占总单元数的百分比 | §41.10 |
| 控制台输出方式 | 在 Histogram 对话框中点击 **Print**（而非 Plot） | §41.10 |

## 操作步骤

1. 打开直方图对话框：**Results → Plots → Histogram → Edit...**（§41.10；入口与参数选项另见 [[FluentXY图与直方图-数据来源与选项速查]]）。
2. 选择要统计的变量或函数、分区（bins）设置；若要看分布图，点击 **Plot**；若要控制台文字统计，点击 **Print**（§41.10 #L118138-#L118149）。
3. 从控制台读取单元数、变量范围与各区间百分比；这些是**原始统计量**，不受报告图 1000 点显示历史限制。
4. 需要保留控制台文本时，可用控制台转录/日志功能；这不属于 Histogram 自身的 Report File 机制。

## 适用边界

- 本页只讲 §41.10 的直方图报告统计口径与 Print 入口；Histogram 的绘图选项（变量、分区数、显示格式）在既有页 [[FluentXY图与直方图-数据来源与选项速查]] 中已覆盖，不重复。
- 控制台直方图不是 Report Definition，不会被纳入 Report Files/Report Plots 的自动历史记录（§41.10 与 §41.2.1 是不同入口）。

## 相关

- [[FluentXY图与直方图-数据来源与选项速查]]
- [[Fluent报告历史-ClearData删文件与清内存的区别]]
- [[Fluent求解摘要报告-两种输入摘要的内容与输出速查]]
