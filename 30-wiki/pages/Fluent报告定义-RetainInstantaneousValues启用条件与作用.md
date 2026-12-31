---
type: concept
title: Fluent报告定义-RetainInstantaneousValues启用条件与作用
question: Fluent 报告定义中的 Retain Instantaneous Values 何时出现或可用，启用后对报告文件与报告图有什么作用？
description: 依据 §52.2.31 等 11 个报告定义条目：Retain Instantaneous Values 仅在 Average Over >1 时出现/可用；Face Count 中它启用关联报告文件或报告图的瞬时值保留；其余条目中，创建新报告定义时启用可把全部瞬时值写入新建报告文件并让新报告图启用 Plot Instantaneous Values。
aliases: [Retain Instantaneous Values, Plot Instantaneous Values, 瞬时值保留, report plot instantaneous values]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.31（Discrete Phase Report）
    lines: "#L161714-#L161726"
  - book: Ansys Fluent User's Guide
    section: §52.2.33（Drag Report）
    lines: "#L161926-#L161940"
  - book: Ansys Fluent User's Guide
    section: §52.2.44（Expression Report）
    lines: "#L162734-#L162746"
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
    section: §52.2.132（User Defined Report Definition）
    lines: "#L169190-#L169200"
  - book: Ansys Fluent User's Guide
    section: §52.2.135（Volume Report Definition）
    lines: "#L169462-#L169478"
related:
  - "[[Fluent报告定义-多区域与表面默认合并口径]]"
  - "[[Fluent报告定义-Average Over滑动平均口径]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent非线性瞬态统计量不是真实统计]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent报告定义-RetainInstantaneousValues启用条件与作用

《Ansys Fluent User's Guide》§52.2 的 11 个报告定义条目给出 `Retain Instantaneous Values` 的可用条件与两类措辞的作用。本页为 **P-01 断言页**，只收这一个瞬时值保留选项的单点结论；Average Over 的窗口口径见 [[Fluent报告定义-Average Over滑动平均口径]]，区域合并见 [[Fluent报告定义-多区域与表面默认合并口径]]。

## 单点断言

**`Retain Instantaneous Values` 仅在 `Average Over >1` 时出现或可用；启用后，Face Count 条目把它定义为在关联的任一报告文件定义或报告图定义中保留瞬时值，其余上述报告定义条目则限定在创建新报告定义时启用——Fluent 确保所有瞬时值写入正在为该定义新建的报告文件，并使新报告图启用 `Plot Instantaneous Values`。**

## 依据

### 1. 可用条件：仅 Average Over >1

- Face Count 条目明确写明该选项仅在 **Average Over >1** 时可用（§52.2.46 #L162910-#L162912）。
- 下列条目均写明该选项在 **Average Over >1** 时出现：Discrete Phase（#L161724-#L161726）、Drag（#L161938-#L161940）、Force（#L163150-#L163152）、Lift（#L163894-#L163896）、Moment（#L165090-#L165092）、Flux（#L163070-#L163072）、Surface Report（#L168216-#L168218）、Volume Report（#L169476-#L169478）、User Defined（#L169198-#L169200）、Expression（#L162744-#L162746）。

### 2. 启用后的作用：Face Count 与其余条目两种措辞

| 报告定义（键） | 启用后的作用（原文口径） | 出处 |
|:---|:---|:---|
| Face Count | 在与此报告定义关联的任一 report file definition 或 report plot definition 中启用瞬时值保留 | §52.2.46（#L162912） |
| Discrete Phase | 若在**创建新的报告定义**时启用，Fluent 确保全部瞬时值存入正在为该定义新建的报告文件，并使新报告图启用 **Plot Instantaneous Values** | §52.2.31（#L161724-#L161726） |
| Drag | 同上（创建新报告定义时启用） | §52.2.33（#L161938-#L161940） |
| Expression | 同上（创建新报告定义时启用） | §52.2.44（#L162744-#L162746） |
| Flux | 同上（创建新报告定义时启用） | §52.2.48（#L163070-#L163072） |
| Force | 同上（创建新报告定义时启用） | §52.2.49（#L163150-#L163152） |
| Lift | 同上（创建新报告定义时启用） | §52.2.65（#L163894-#L163896） |
| Moment | 同上（创建新报告定义时启用） | §52.2.79（#L165090-#L165092） |
| Surface Report | 同上（创建新报告定义时启用） | §52.2.116（#L168216-#L168218） |
| User Defined | 同上（创建新报告定义时启用） | §52.2.132（#L169198-#L169200） |
| Volume Report | 同上（创建新报告定义时启用） | §52.2.135（#L169476-#L169478） |

### 3. 与默认 Average Over 的关系

- Average Over 默认值为 **1**；Face Count 条目直接解释默认 1 为不平均、仅输出当前值（§52.2.46 #L162902-#L162904）。
- 因而默认 Average Over=1 时不满足 `>1` 的出现/可用条件；只有把 Average Over 设为大于 1 才出现或可用该选项。

## 适用范围与边界

- 对 Discrete Phase、Drag、Expression、Flux、Force、Lift、Moment、Surface Report、User Defined、Volume Report 这十条，原文措辞限定于**创建新的报告定义**时启用；本页不外推到既有报告文件或既有报告图的追溯改写。
- Face Count 条目的措辞对象是“与此报告定义关联的任一 report file definition 或 report plot definition”，不同于其余条目的“新建报告定义”表述；原文没有说明对既有文件的追溯行为。
- 本页只收 `Retain Instantaneous Values` 的可用条件与作用；不涵盖采样频率、写文件频率，也不涵盖 Fluent 瞬态统计（Mean/RMS 等）的先统计后求值方法（后者见 [[Fluent非线性瞬态统计量不是真实统计]]）。

## 相关

- [[Fluent报告定义-多区域与表面默认合并口径]]：同一批报告定义默认把所选区域/表面合并为一个值。
- [[Fluent报告定义-Average Over滑动平均口径]]：Average Over 默认 1 与 N>1 的滑动平均口径。
- [[Fluent后处理报告与图形对象已知限制]]：报告文件、XY 图与后处理对象的已知缺陷。
- [[Fluent非线性瞬态统计量不是真实统计]]：瞬态 Mean/RMS 统计口径，区别于报告输出的滑动平均。
- [[Ansys Fluent User's Guide]]
