---
type: concept
title: Fluent参数化研究-参数化报告条件格式与命名表达式
question: 参数化报告的设计点表条件格式有哪些样式与按值选项？为什么参数化报告的 Named Expressions 表不包含被用作输入参数的表达式，而单点报告包含？
description: 依据用户指南 §46.8.2.2：设计点表条件格式 Active 开关，Solid 按 Z-Score 或 Value Range（Above Minimum/Below Maximum/Between Min and Max），Gradient 按 Z-Score 或 Magnitude，Color 红绿蓝；参数化报告 Named Expressions 排除输入参数表达式，单点报告包含。
aliases: [Fluent parametric report conditional formatting, Fluent parametric report Named Expressions, Fluent Design Point Table coloring]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.8.2.2
    lines: "#L126455-#L126564"
  - book: Ansys Fluent User's Guide
    section: §46.8.2.2
    lines: "#L126525-#L126564"
related:
  - "[[Fluent参数化研究报告-单点与参数化报告]]"
  - "[[Fluent参数化研究-设计点报告设置须早于更新]]"
  - "[[Fluent参数化研究-报告图像滑块与导出交互差异]]"
  - "[[Fluent参数化研究-界面控件与状态]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-参数化报告条件格式与命名表达式

> 覆盖：《Ansys Fluent User's Guide》§46.8.2.2 Overview of Parametric Report Settings（`#L126455-#L126564`），条件格式约 `#L126525-#L126557`、命名表达表达式 `#L126559-#L126563`。

## 断言一：设计点表条件格式分支

| 项 | 可选值/规则 |
|:---|:---|
| Active | 勾选才把条件着色与样式设置纳入报告；取消则不应用 |
| Coloring Style = Solid | Color By：`Z-Score` 或 `Value Range`；Value Range 下再选 `Above Minimum Value`、`Below Maximum Value`、`Between Minimum and Maximum` |
| Coloring Style = Gradient | Color By：`Z-Score` 或 `Magnitude` |
| Color | Red / Green / Blue |

条件格式针对**输出参数**在报告设计点表中的呈现方式（`#L126527`）；设计点表列/CSV 规则见 [[Fluent参数化研究-设计点表与CSV导入导出]]。

## 断言二：Named Expressions 的包含差异

| 报告类型 | 是否包含“被用作输入参数的命名表达式” | 原因/规则 |
|:---|:---|:---|
| **Parametric Report（参数化报告）** | **不包含** | 这类表达式的定义取决于生成时当前 DP 的输入值；在跨设计点报告中显示静态值会误导（`#L126559`） |
| **单个 Design Point Report** | **包含** | 在单点/case 上下文里其定义是静态且合理的（`#L126563`） |

输入参数值本身仍完整出现在参数化报告的设计点表中。这是设计选择，不是缺失。

## 适用范围与边界

- 条件格式只改报告表格的显示样式，不改设计点数据。
- 命名表达式的排除规则只针对“被用作输入参数”的表达式；其他命名表达式按设计点报告/参数化报告设置纳入。

## 相关

- [[Fluent参数化研究报告-单点与参数化报告]]：两类报告章节与设置。
- [[Fluent参数化研究-设计点报告设置须早于更新]]：报告设置时序。
- [[Fluent参数化研究-报告图像滑块与导出交互差异]]：滑块模式与导出差异。
- [[Fluent参数化研究-界面控件与状态]]：状态与对比图。
- [[Ansys Fluent User's Guide]]：本页出处章。
