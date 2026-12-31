---
type: concept
title: Fluent表达式报告定义-花括号引用对象须写显示名
question: Fluent 表达式报告定义用花括号 {} 引用已定义对象时，为什么要写对象的显示名，自动补全有什么变化？
description: §41.2.1.9：表达式报告定义可组合多个报告定义或对单个报告定义施加数学/归约函数；用花括号 {} 指定已定义对象（如报告定义或 cell register）名称时自动建议被禁用，必须填写该对象的显示名。
aliases: [Expression Report Definition, 表达式报告定义, 花括号显示名, report definition expression]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2.1.9 Expression Report Definition
  lines: "#L117264-#L117290"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentUDF报告定义-DEFINE_REPORT_DEFINITION_FN的返回值与用途]]", "[[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]", "[[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]", "[[Fluent场变量分类-22类变量表与缩写标志速查]]", "[[Fluent场变量定义-字母序条目与命名族速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表达式报告定义-花括号引用对象须写显示名

## 单点断言

在 Fluent 表达式报告定义中，用花括号 **`{}`** 指定一个已定义对象的名称（例如报告定义、cell register）时，**自动建议（automatic suggestions）会被禁用，必须填写该对象的 display name（显示名）**（§41.2.1.9 #L117286）。

## 表达式报告定义是什么

- 可以从**报告定义**构造表达式：把多个报告定义用数学运算符组合成一个新报告定义，并把它写出或绘图（§41.2.1.9 #L117266）。
- 手册示例：用入口与出口的面积加权压力之差，建立**压降**报告定义（§41.2.1.9 #L117266）。
- 也可用表达式函数（数学函数或 reduction operation 等）**修改单个报告定义**（§41.2.1.9 #L117266）。
- 入口：**Solution → Reports → Definitions → New → Expression**（§41.2.1.9 #L117270）。
- 创建的报告定义也可以成为表达式报告定义或其他表达式的输入（§41.2.1.9 #L117280-#L117282）。

## 创建要点（#L117278-#L117290）

1. 先创建要用于表达式的 Report Definition(s)（#L117280）。
2. 在 Definition 输入框右侧的下拉列表中选取报告定义、其他变量和函数来构造表达式；也可以直接在 Definition 框输入表达式，下拉只是便捷方式（#L117282）。
3. **引用对象的花括号规则**：用 `{}` 指定已定义对象（report definition、cell register 等）名称时，自动建议关闭，必须写对象**显示名**（#L117286）。
4. 点 **OK** 创建表达式报告定义（#L117288）；表达式语言细节见 Fluent Expressions Language 文档（#L117290）。

## 与自定义场函数表达式的关系

- 自定义场函数使用场函数列表和计算器构造表达式，不依赖花括号引用报告定义；若其定义引用了报告定义，则不能导出到文件（见 [[Fluent自定义场函数-SI单位口径与面值限制]]、[[Fluent自定义场函数-创建步骤与管理操作]]）。
- 本页只限定表达式报告定义的对象引用写法；报告定义与 Average Over 的兼容性见 [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]。

## 相关

- [[FluentUDF报告定义-DEFINE_REPORT_DEFINITION_FN的返回值与用途]]
- [[Fluent自定义场函数-创建步骤与管理操作]]
- [[Fluent自定义场函数-SI单位口径与面值限制]]
