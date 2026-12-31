---
type: concept
title: FluentDPM-Madabhushi破碎推荐常数
question: Fluent DPM 的 Madabhushi 破碎模型中 B0、B1 与 C0（column breakup time constant）手册推荐取多少，其余列出的常数是否给推荐值？
description: 依据 §52.2.110：Madabhushi 破碎模型中 B0 推荐 2.44（Theory Guide 式12.435 常数）、B1 推荐 10（式12.437 常数）、C0（column breakup time constant）推荐 3.44；Jet Diameter、Ligament Factor 与 Column Drag Cd 为需指定的常数或几何量，源文未给推荐数值，不补数字。
aliases: [Madabhushi breakup model, B0, B1, C0, column breakup time constant, DPM breakup]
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
  - "[[FluentDPM-Madabhushi破碎-适用注入类型限制]]"
  - "[[Fluent多相流模型设置流程与体积分数格式]]"
  - "[[Fluent非线性瞬态统计量不是真实统计]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentDPM-Madabhushi破碎推荐常数

《Ansys Fluent User's Guide》§52.2.110（#L167870-#L167894）给出离散相注入的 Madabhushi 破碎模型所需常数、手册推荐值与其定义口径。本页为 **P-04 查表页**：按常数名（键）查手册推荐值与定义；该模型仅适用哪些注入类型是另一单点约束，见 [[FluentDPM-Madabhushi破碎-适用注入类型限制]]。

## 查询对象与口径

- 查询键（常数名）：`B0`、`B1`、`C0`、`Jet Diameter`、`Ligament Factor`、`Column Drag Cd`；其中前三项手册给出推荐值，后三项在抽录中无推荐数值。
- 背景：**Madabhushi** 是 Set Injection Properties 对话框 Breakup 模型的一个可选项（#L167870-#L167872）；手册列出的 B0、B1、Jet Diameter、Ligament Factor、C0、Column Drag Cd 均为该模型必须指定的常数（#L167874-#L167894）。
- 口径：推荐值（recommended）不是软件强制范围或唯一可用值；B0、B1 对应 Theory Guide 式 12.435、12.437 中的常数，C0 是 column breakup time constant。

## 键值表

| 常数（键） | 手册定义 | 手册推荐值 | 出处 |
|:---|:---|:---|:---|
| **B0** | Theory Guide 式 12.435 中的常数 $B_0$ | **2.44** | §52.2.110 #L167876-#L167878 |
| **B1** | Theory Guide 式 12.437 中的常数 $B_1$ | **10** | §52.2.110 #L167880-#L167882 |
| **C0** | column breakup time constant（液柱破碎时间常数） | **3.44**（手册：the value recommended for the Madabhushi breakup model is 3.44） | §52.2.110 #L167892-#L167894 |
| **Jet Diameter** | 喷嘴出口直径 | 源文未给推荐数值，本页不补 | §52.2.110 #L167884-#L167898 |
| **Ligament Factor** | 调整液柱破碎产生的子液滴直径 | 源文未给推荐数值，本页不补 | §52.2.110 #L167884-#L167898 |
| **Column Drag Cd** | 液柱内液滴阻力常数 | 源文未给推荐数值，本页不补 | §52.2.110 #L167884-#L167898 |

## 未定项与边界

- 表中的 2.44、10、3.44 是**推荐值**，不是软件强制范围或唯一可用值；其余三个常数/几何量在抽录中没有配套推荐数值，本页不补数字。
- **不要把 Ligament Factor 的“调整子液滴直径”说明误配给 C0**：源文 #L167888-#L167894 的标签顺序依次是 Ligament Factor、C0；C0 的定义是 column breakup time constant（#L167894）。
- 适用注入类型（single、group、cone；solid cone 推荐）是模型可用性的硬约束，已拆至 [[FluentDPM-Madabhushi破碎-适用注入类型限制]]，本页不重复展开；不要把它与常数取值混为同一断言。
- 本页不重建 Theory Guide 式 12.435 或 12.437 的形式，也不把 C0 与其他破碎模型（如 TAB、KHRT 等）的常数混用。

## 相关

- [[FluentDPM-Madabhushi破碎-适用注入类型限制]]：Madabhushi 仅可用于 single、group、cone 注入，solid cone 为推荐类型。
- [[Fluent多相流模型设置流程与体积分数格式]]：DPM 注入与多相流设置流程背景。
- [[Fluent非线性瞬态统计量不是真实统计]]：离散相/瞬态相关报告口径。
- [[Ansys Fluent User's Guide]]
