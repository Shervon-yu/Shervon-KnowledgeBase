---
type: concept
title: Fluent输出参数-CreateOutputParameter多选仅生成一个合并值
question: Fluent 中多选报告定义或多个表面/区域后创建输出参数，会得到多少个输出参数，它代表什么值？
description: §41.2.1、§41.3：在 Report Definitions 或 Output Parameters 下多选项目后 Create Output Parameter 只生成一个输出参数，值为所选各项的合并净值；若含 Per Surface/Per Zone 或 Average Over>1，得到的是无效净值，须逐项单独创建。
aliases: [Create Output Parameter, 输出参数合并净值, 多选输出参数, Output Parameters Create]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.1 Creating Report Definitions
  lines: "#L116816-#L116820"
- book: Ansys Fluent User's Guide
  section: §41.3 Creating Output Parameters
  lines: "#L117532-#L117538"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]", "[[Fluent输出参数-保存方式与覆盖同类型限制]]", "[[Fluent报告定义-多区域与表面默认合并口径]]", "[[Fluent输入输出参数-默认命名与删除后不复用规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent输出参数-CreateOutputParameter多选仅生成一个合并值

## 单点断言

在 Fluent 的报告定义或 Output Parameters 列表中**多选后再点 Create Output Parameter，只生成一个输出参数**，其数值是所选各报告项的**合并净值**，而不是每个选择各得一个参数（§41.2.1 #L116816-#L116820，§41.3 #L117532-#L117538）。

## 手册依据

| 入口/操作 | Fluent 行为 | 出处 |
|---|---|---|
| Report Definitions 中多选 → Create Output Parameter | 生成单个输出参数；值为多选报告的合并净值 | §41.2.1 #L116816-#L116820 |
| Output Parameters 任务页多选 → Create Output Parameter | 同样只生成一个合并净值的输出参数 | §41.3 #L117532-#L117538 |
| 输出参数 Sources 列 | 可来自所有报告类型与 Named Expressions；并非每个来源都适合合并多选 | §41.3 #L117532-#L117538 |

- 想得到每个表面/区域各一个输出参数，必须**逐个创建**，不能依赖多选批量生成（§41.3 #L117532-#L117538）。
- 若报告涉及 Per Surface/Per Zone 多选，或 Average Over > 1，结果只给出一个不反映滑动平均的无效净值；限制详见 [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]（§41.3 #L117542）。
- 多选合并口径的更多背景见 [[Fluent报告定义-多区域与表面默认合并口径]]；输出参数的保存方式、**同名覆盖限制**不在本页，见 [[Fluent输出参数-保存方式与覆盖同类型限制]]。

## 操作判据

1. 先明确你要一个总值还是逐项值：一个总值→多选后创建一个输出参数；逐项值→对每个报告定义/区域单独 Create Output Parameter（§41.2.1 #L116816-#L116820）。
2. 创建后检查 Output Parameters 列表条目数是否等于你需要的逐项数；若只有一个而你需要 N 个，说明被合并了（§41.3 #L117532-#L117538）。
3. 输出参数创建后的命名、删除与复用规则见 [[Fluent输入输出参数-默认命名与删除后不复用规则]]；本页不涉及。

## 相关

- [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]
- [[Fluent输出参数-保存方式与覆盖同类型限制]]
- [[Fluent求解摘要报告-两种输入摘要的内容与输出速查]]
