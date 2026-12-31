---
type: concept
title: Fluent二次曲面-输入必须使用SI单位
question: Fluent Quadric Surface 对话框对二次曲面函数各输入项使用什么单位制，能否随 case 单位切换？
description: 依据 §52.2.95（#L166640）：Quadric Surface 对话框二次曲面函数的所有输入必须使用 SI 单位；手册未说明可随 case 单位制切换，本页不推断其他单位输入。
aliases: [Quadric Surface SI units, 二次曲面单位, SI 单位, Quadric input units]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.95（Quadric Surface Dialog Box）
    lines: "#L166636-#L166712"
related:
  - "[[Fluent二次曲面-Type对应方程与系数写法速查]]"
  - "[[Fluent云图与矢量图-范围显示规则]]"
  - "[[Fluent界面显示与图形驱动已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent二次曲面-输入必须使用SI单位

《Ansys Fluent User's Guide》§52.2.95（#L166636-#L166712）对 Quadric Surface 对话框的输入单位给出硬约束。本页为 **P-01 断言页**，只收单位口径这一单点结论；各 Type 的方程与系数写法见 [[Fluent二次曲面-Type对应方程与系数写法速查]]。

## 单点断言

**Quadric Surface 对话框中二次曲面函数的输入必须使用 SI 单位；该要求适用于对话框中的方程系数、坐标、距离/半径等各项输入，手册未说明可随 case 单位制切换。**

## 依据

- 手册在该条目开头以 **Important** 注明：“Note that your inputs for the quadric function must be in SI units.”（§52.2.95 #L166638-#L166640）。
- 同节随后列出的 Line/Plane 系数与到原点距离、Circle/Sphere 球心坐标与半径、Type 以及 Quadric Function 的各输入项都处于该约束之下（#L166648-#L166702）；对应方程与写法见 [[Fluent二次曲面-Type对应方程与系数写法速查]]。

## 适用范围与边界

- 这是 Quadric Surface 对话框的输入约束；手册本段没有说明可随 case 单位制切换，本页不推断可输入其他单位。
- 本页只收单位硬约束，不重复各 Type 的方程、系数与 Update 行为（见姐妹页），也不涉及生成曲面在云图/边界条件中的用法。
- 源 Markdown 的通用 Quadric 方程有 OCR 缺项；该缺项属方程写法问题，不改变本页的单位硬约束，也不在本页重建。

## 相关

- [[Fluent二次曲面-Type对应方程与系数写法速查]]：Line/Plane、Circle/Sphere 与 Quadric 的方程、系数写法与 Update 行为。
- [[Fluent云图与矢量图-范围显示规则]]：在二次曲面上显示云图/矢量时的显示范围规则。
- [[Fluent界面显示与图形驱动已知限制]]：界面显示与图形驱动方面的已知限制。
- [[Ansys Fluent User's Guide]]
