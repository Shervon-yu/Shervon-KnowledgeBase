---
type: concept
title: Fluent报告定义-多区域与表面默认合并口径
question: Fluent 的 Drag、Force、Lift、Moment、Flux、Surface、Volume 与 Face Count 报告定义中，Per Zone/Per Surface 未开启时默认按什么范围合并输出？
description: 依据 §52.2.33、§52.2.46、§52.2.48、§52.2.49、§52.2.65、§52.2.79、§52.2.116、§52.2.135：这 8 类报告定义中 Per Zone/Per Surface 默认关闭，所有所选壁面区、边界区、表面或 cell zones 合并为一个报告值；开启后才逐个区域/表面报告。
aliases: [Per Zone, Per Surface, 合并报告, report definition zone merge, Fluent报告定义-汇总与滑动平均口径]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.33（Drag Report）
    lines: "#L161926-#L161940"
  - book: Ansys Fluent User's Guide
    section: §52.2.46（Face Count Report）
    lines: "#L162898-#L162912"
  - book: Ansys Fluent User's Guide
    section: §52.2.48（Flux Report）
    lines: "#L163056-#L163072"
  - book: Ansys Fluent User's Guide
    section: §52.2.49（Force Report）
    lines: "#L163138-#L163152"
  - book: Ansys Fluent User's Guide
    section: §52.2.65（Lift Report）
    lines: "#L163880-#L163896"
  - book: Ansys Fluent User's Guide
    section: §52.2.79（Moment Report）
    lines: "#L165078-#L165092"
  - book: Ansys Fluent User's Guide
    section: §52.2.116（Surface Report Definition）
    lines: "#L168202-#L168218"
  - book: Ansys Fluent User's Guide
    section: §52.2.135（Volume Report Definition）
    lines: "#L169462-#L169478"
related:
  - "[[Fluent报告定义-Average Over滑动平均口径]]"
  - "[[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]"
  - "[[Fluent残差定义与收敛判据]]"
  - "[[Fluent非线性瞬态统计量不是真实统计]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent报告定义-多区域与表面默认合并口径

《Ansys Fluent User's Guide》§52.2 中 Drag、Force、Lift、Moment、Flux、Surface、Volume 与 Face Count 八类报告定义都用 `Per Zone` / `Per Surface` 控制是否按区域或表面拆分输出。本页为 **P-01 断言页**，只收“所选区域的报告值默认如何合并”这一单点结论；Average Over 见 [[Fluent报告定义-Average Over滑动平均口径]]，Retain Instantaneous Values 见 [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]。

## 单点断言

**在这八类报告定义中，`Per Zone` / `Per Surface` 默认关闭；关闭时所有所选壁面区、边界区、表面或 cell zones 合并后算出一个报告值，开启后才逐个区域/表面分别报告。**

## 依据

| 报告定义 | 默认（Per Zone / Per Surface 关闭） | 开启后 | 出处 |
|:---|:---|:---|:---|
| Drag | 所有所选壁面区的 **total drag 合并**计算并监视 | 逐个区域报告 | §52.2.33（#L161926-#L161928） |
| Force | 所有所选壁面区的 **total force 合并** | 逐个区域报告 | §52.2.49（#L163138-#L163140） |
| Lift | 所有所选壁面区的 **total lift 合并** | 逐个区域报告 | §52.2.65（#L163880-#L163882） |
| Moment | 所有所选壁面区合并为一个 moment 报告 | 逐个区域报告 | §52.2.79（#L165078-#L165080） |
| Flux | 所选边界区的通量**全部合并**为一个值（默认） | 逐边界区分别报告 | §52.2.48（#L163056-#L163058） |
| Surface Report | 所有所选表面**合并**为一个值（默认） | 逐表面分别报告 | §52.2.116（#L168202-#L168204） |
| Volume Report | 所有所选 cell zones **合并**为一个值（默认） | 逐 cell zone 分别报告 | §52.2.135（#L169462-#L169464） |
| Face Count | 给出所有所选表面的 **face count 合计** | 逐个表面区报告各自 face count | §52.2.46（#L162898-#L162900） |

> §52.2.79 的 Moment 条目在源抽录中写作 “total force for all selected walls zones combined”；该句位于 Moment 对话框条目下，应为“total moment”的原文笔误。本页按 Moment 报告口径概述，不改变逐区选项的含义。

## 适用范围与边界

- 默认是**合并（Per Zone/Per Surface 关闭）**，不要因选项名或输出看起来“逐区”而推断默认逐个报告；对 Face Count，原文把默认行为明确描述为所有所选表面的合计。
- 本页只收 Drag、Force、Lift、Moment、Flux、Surface、Volume、Face Count 八类报告定义；Discrete Phase、Expression、User Defined 等条目没有给出 Per Zone/Per Surface 的合并规则，本页不替它们推断。
- Average Over 的滑动平均窗口与 Retain Instantaneous Values 的启用条件/作用已分别拆到 [[Fluent报告定义-Average Over滑动平均口径]] 与 [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]，本页不重复展开。
- 不涵盖采样频率、写文件频率，也不涵盖 Fluent 瞬态统计（Mean/RMS）的先统计后求值方法（见 [[Fluent非线性瞬态统计量不是真实统计]]）。

## 相关

- [[Fluent报告定义-Average Over滑动平均口径]]：同一批报告定义的滑动平均窗口口径。
- [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]：瞬时值保留的可用条件与作用范围。
- [[Fluent残差定义与收敛判据]]：收敛判据与残差监视器的区别。
- [[Fluent非线性瞬态统计量不是真实统计]]：瞬态 Mean/RMS 统计口径，区别于报告输出的滑动平均。
- [[Fluent后处理报告与图形对象已知限制]]：报告文件、XY 图与后处理对象的已知缺陷。
- [[Ansys Fluent User's Guide]]
