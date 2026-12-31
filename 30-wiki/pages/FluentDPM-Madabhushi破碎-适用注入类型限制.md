---
type: concept
title: FluentDPM-Madabhushi破碎-适用注入类型限制
question: Fluent DPM 的 Madabhushi 破碎模型可用于哪些注入类型，手册推荐哪一种？
description: 依据 §52.2.110（#L167870-#L167872）：Madabhushi 破碎模型仅可用于 single、group 与 cone 注入；手册同时写明推荐 solid cone injection。常数推荐值见姐妹页。
aliases: [Madabhushi injection types, single injection, group injection, cone injection, solid cone recommended]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.110（Set Injection Properties，Breakup 的 Madabhushi）
    lines: "#L167870-#L167894"
related:
  - "[[FluentDPM-Madabhushi破碎推荐常数]]"
  - "[[Fluent多相流模型设置流程与体积分数格式]]"
  - "[[Fluent非线性瞬态统计量不是真实统计]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentDPM-Madabhushi破碎-适用注入类型限制

《Ansys Fluent User's Guide》§52.2.110（#L167870-#L167894）在 Set Injection Properties 的 Breakup 条目中说明 Madabhushi 破碎模型的适用注入类型。本页为 **P-01 断言页**，只收这一模型可用性的单点结论；B0、B1、C0 的推荐值及定义见 [[FluentDPM-Madabhushi破碎推荐常数]]。

## 单点断言

**Madabhushi 破碎模型仅可用于 single、group、cone 三类注入；手册明确推荐使用 solid cone injection。**

## 依据

- Set Injection Properties 对话框 Breakup 模型的可选项包括 **Madabhushi**（§52.2.110 #L167870-#L167872）。
- 该条目原文写明：模型仅可用于 **single**、**group**、**cone** 注入（cone 后括注 solid cone），并写明 **“solid cone injection is recommended”**（#L167872）。
- “仅可用于”给出了模型可用性的硬边界：未列出的其他注入类型不在 Madabhushi 模型的可用范围。

## 适用范围与边界

- 本页只收“哪些注入类型可用、推荐哪一种”这一单点；推荐 solid cone 不等于 single、group 不可用——三者都在“仅可用于”的清单内（#L167872）。
- 本页不重复 Madabhushi 的常数推荐值（B0、B1、C0、Jet Diameter、Ligament Factor、Column Drag Cd）及其定义，见 [[FluentDPM-Madabhushi破碎推荐常数]]；也不讨论这两个常数的 Theory Guide 公式。
- 不要将其他 DPM 破碎模型的适用注入类型限制套到 Madabhushi，也不要把本页的注入类型限制外推到其他模型。
- 本页不涉及 Madabhushi 的破碎机理与实验背景；该条目文字未给出推导，本页不补充。

## 相关

- [[FluentDPM-Madabhushi破碎推荐常数]]：B0=2.44、B1=10、C0=3.44 的推荐值与定义，以及其余常数无推荐值说明。
- [[Fluent多相流模型设置流程与体积分数格式]]：DPM 注入与多相流设置流程背景。
- [[Fluent非线性瞬态统计量不是真实统计]]：离散相/瞬态相关报告口径。
- [[Ansys Fluent User's Guide]]
