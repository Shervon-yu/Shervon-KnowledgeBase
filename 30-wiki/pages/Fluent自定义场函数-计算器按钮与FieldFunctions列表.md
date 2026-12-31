---
type: concept
title: Fluent自定义场函数-计算器按钮与FieldFunctions列表
question: 自定义场函数计算器的 CE/C、DEL、INV、ABS、ln/log10 等按钮各做什么，Field Functions 列表与 Select 又怎样把变量写入定义？
description: §42.5.1.1–2：CE/C 清空 Definition 与函数名，DEL 从末尾删除；INV 后点 sin/cos/tan 得反三角函数；ABS 取绝对值，ln/log10 对正数计算、非正数结果为零；PI/e 为常数。Field Functions 列表含 report definitions，点 Select 插入符号；用 report definition 的定义不能导出。
aliases: [CFF Calculator buttons, Field Function Calculator, 自定义场函数计算器按钮, Field Functions List]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §42.5.1.1 Using the Calculator Buttons; §42.5.1.2 Using the Field Functions List
  lines: "#L122294-#L122320"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent自定义场函数-创建步骤与管理操作]]", "[[Fluent自定义场函数-常数SI单位与上下限]]", "[[Fluent表达式报告定义-花括号引用对象须写显示名]]", "[[Fluent场变量分类-22类变量表与缩写标志速查]]", "[[Fluent场变量定义-字母序条目与命名族速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自定义场函数-计算器按钮与FieldFunctions列表

## 计算器按钮（§42.5.1.1 #L122294-#L122308）

点击计算器按钮时，相应符号出现在 **Definition** 文本框中；Definition 框**不能直接编辑**，只能通过按钮/Select 录入、用 DEL 从末尾删（§42.5.1 #L122268）。除加、减、乘、除、平方根等常规运算按钮含义与普通计算器相同外，注意下列按钮：

| 按钮 | 作用/口径 | 出处 |
|---|---|---|
| **CE/C** | 清空**整个 Definition**，并且若已输入 **New Function Name 也一并清除** | #L122298 |
| **DEL** | 仅删除 Definition 中**最后一个已录入项/字符**，可连续使用从末尾逐字符删 | #L122298（#L122268 同） |
| **INV** | 先点 INV，再点 **sin / cos / tan**，得到反三角函数 **arcsin / arccos / arctan** | #L122300 |
| **ABS** | 对紧随其后的数取**绝对值** | #L122302 |
| **ln** | 自然对数 | #L122302 |
| **log10** | 以 10 为底的常用对数 | #L122302 |
| **PI** | 圆周率 π 常量按钮（OCR 丢失符号，见原书图 42.3） | #L122308 |
| **e** | 自然对数底 e（约 2.718…）常量按钮（OCR 丢失数值） | #L122308 |

- **对数定义域处理**：`ln` 与 `log10` 仅对**大于 0** 的数值按定义计算；对 **小于或等于 0** 的输入，结果被置为 **0**（#L122306）。这是 Fluent 的数值约定，不是数学上的对数定义域扩展。

## Field Functions 列表与 Select（§42.5.1.2 #L122310-#L122320）

- 可在定义中使用的对象（#L122312）：
  1. 求解器定义的全部场函数（见手册按字母排序的 Field Variables 列表）；
  2. 用户自己先前定义的自定义场函数；
  3. 已创建的 **report definitions**。
- **用法**：在 **Field Functions** 下拉列表中选中目标，再点击下方 **Select** 按钮，该对象的符号随即写入 Definition 框（例如选 Static Pressure 会出现 `p`）（#L122312-#L122316）。
- **限制**：若自定义场函数定义中**使用了 report definition**，则该 CFF **不能导出到文件**（#L122318-#L122320）。

## 相关

- [[Fluent自定义场函数-创建步骤与管理操作]]
- [[Fluent自定义场函数-常数SI单位与上下限]]
- [[Fluent自定义场函数-SI单位口径与面值限制]]
- [[Fluent表达式报告定义-花括号引用对象须写显示名]]
