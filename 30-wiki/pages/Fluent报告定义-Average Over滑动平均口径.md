---
type: concept
title: Fluent报告定义-Average Over滑动平均口径
question: Fluent 报告定义的 Average Over 控件取默认值 1 或更大的正整数 N 时，报告输出分别是什么口径？
description: 依据 §52.2.31、§52.2.33、§52.2.44、§52.2.46、§52.2.48、§52.2.49、§52.2.65、§52.2.79、§52.2.116、§52.2.132、§52.2.135：Average Over 默认 1，表示不平均、仅当前值；N>1 时输出最近 N 次迭代或时间步的滑动平均，样本不足时对已有样本取平均。
aliases: [Average Over, 滑动平均, report averaging window, Face Count average, no averaging]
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
  - "[[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]"
  - "[[Fluent非线性瞬态统计量不是真实统计]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent报告与监视-41.2报告定义类型与报告文件图总览]]"
supersedes: []
updated: 2026-12-31
---

# Fluent报告定义-Average Over滑动平均口径

《Ansys Fluent User's Guide》§52.2 的 11 个报告定义条目对 `Average Over` 给出同一时间窗口口径。本页为 **P-01 断言页**，只收这一个参数的单点结论；所选区域/表面的合并见 [[Fluent报告定义-多区域与表面默认合并口径]]，Retain Instantaneous Values 见 [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]。

## 单点断言

**报告定义的 `Average Over` 默认值为 1，此时不平均、仅输出当前迭代/时间步的当前值；取正整数 $N>1$ 时，报告输出最近 $N$ 次迭代（稳态）或最近 $N$ 个时间步（瞬态）上的滑动平均，当前样本数不足 $N$ 时对已有样本取平均。**

## 依据

### 默认值 1：no averaging、仅当前值

- Face Count 条目明确写明默认 **1** 表示 **no averaging，仅当前 face count**；更大值得到 running average（§52.2.46 #L162902-#L162904）。
- 其余条目把 Average Over 的默认值与窗口为 1 的含义统一按上述口径表述；Force、Drag 的字段名把稳态/瞬态分别写作 `Iterations` / `Time-Steps`（§52.2.49 #L163142、§52.2.33 #L161930）。

### 窗口长度为正整数 N：最近 N 次迭代/时间步的滑动平均

以下条目给出相同口径：输入正整数 $N$，$N>1$ 时输出最近 $N$ 次迭代（稳态）或最近 $N$ 个时间步（瞬态）上的滑动平均；若当前迭代/时间步数小于窗口长度 $N$，则对已有样本取平均。

| 报告定义 | 原文可核细节 | 出处 |
|:---|:---|:---|
| Discrete Phase | 打印/绘图/写出的值为最近若干次迭代或时间步上的滑动平均；样本不足取已有值 | §52.2.31（#L161714-#L161722） |
| Drag | `Average Over (Iterations / Time-Steps)` | §52.2.33（#L161930-#L161936） |
| Expression | 最近若干次迭代或时间步上的滑动平均；样本不足取已有值 | §52.2.44（#L162736-#L162742） |
| Face Count | 默认 1 为 no averaging、仅当前 face count；更大值得到 running average | §52.2.46（#L162902-#L162904） |
| Flux | 最近若干次迭代或时间步上的滑动平均；样本不足取已有值 | §52.2.48（#L163060-#L163068） |
| Force | `Average Over (Iterations / Time-Steps)` | §52.2.49（#L163142-#L163148） |
| Lift | 最近若干次迭代或时间步上的滑动平均；样本不足取已有值 | §52.2.65（#L163884-#L163888） |
| Moment | 最近若干次迭代或时间步上的滑动平均；样本不足取已有值 | §52.2.79（#L165082-#L165088） |
| Surface Report | 最近若干次迭代或时间步上的滑动平均；样本不足取已有值 | §52.2.116（#L168206-#L168212） |
| User Defined | 最近若干次迭代或时间步上的滑动平均；样本不足取已有值 | §52.2.132（#L169190-#L169196） |
| Volume Report | 最近若干次迭代或时间步上的滑动平均；样本不足取已有值 | §52.2.135（#L169466-#L169472） |

> 手册该段在部分条目中用于窗口长度的数学符号在源 Markdown 抽录里缺失；本页只采用文字可核的“最近若干次、窗口长度为输入值 $N$、不足时对已有值平均”，不补写丢失符号。

## 适用范围与边界

- 本页只覆盖报告定义的 `Average Over` 输出层滑动平均口径；不涵盖采样频率、写文件频率，也不涵盖 Fluent 瞬态统计（Mean/RMS 等）的先统计后求值方法（后者见 [[Fluent非线性瞬态统计量不是真实统计]]）。
- $N=1$ 是**不平均**，不是“对 1 次迭代求平均”；Face Count 条目直接解释为 no averaging、仅输出当前值。
- Average Over 的字段在稳态为 Iterations、瞬态为 Time-Steps（Force #L163142、Drag #L161930 等）；Surface/Volume 等条目统称 iterations/time steps（#L168212、#L169472）。
- 各条目的窗口符号在源 Markdown 中有缺字，本页以文字口径复述，不复原不可见符号。

## 相关

- [[Fluent报告定义-多区域与表面默认合并口径]]：同一批报告定义默认把所选区域/表面合并为一个值。
- [[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]：仅当 Average Over >1 时出现/可用的瞬时值保留选项。
- [[Fluent非线性瞬态统计量不是真实统计]]：瞬态 Mean/RMS 统计口径，区别于报告输出的滑动平均。
- [[Fluent后处理报告与图形对象已知限制]]：报告文件、XY 图与后处理对象的已知缺陷。
- [[Ansys Fluent User's Guide]]
