---
type: concept
title: Fluent网格偏斜度-等体积公式与适用单元
question: Fluent 网格 Skewness 的等体积偏差公式是什么，optimal cell size 怎样取，适用于哪些单元、是否为四面体默认方法？
description: 依据 §6.3.3.4：等体积偏斜度 =(optimal cell size − cell size)/optimal cell size；optimal cell size 是与当前单元同外接圆半径的等边单元尺寸；仅适用于四面体且是 Fluent 四面体默认方法。
aliases: [equilateral volume skewness, 等体积偏斜度, 式6.1, optimal cell size]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Skewness 等体积偏差）
    lines: "#L19956-#L19970"
related: ["[[Fluent网格偏斜度-等角偏差公式与适用单元]]", "[[Fluent网格偏斜度-取值分级速查]]", "[[FluentSkewness-Based节点平滑-适用网格与停止判据]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent网格偏斜度-等体积与等角定义公式及分级表"]
updated: 2026-12-31
---

# Fluent网格偏斜度-等体积公式与适用单元

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Skewness 的等体积偏差部分（#L19956-#L19970）

## 单点断言

等体积偏差偏斜度按 $\mathrm{Skewness}=(\text{optimal cell size}-\text{cell size})/\text{optimal cell size}$ 定义，其中 optimal cell size 是**与当前单元具有相同外接圆半径（circumradius）的等边单元尺寸**；该方法**仅适用于四面体**，并为 Fluent 对四面体的默认偏斜度方法（§6.3.3.4 #L19956-#L19970）。

## 依据

手册式 (6.1) 写成下表（#L19964-#L19970）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\mathrm{Skewness}=\dfrac{\mathrm{Optimal\ Cell\ Size}-\mathrm{Cell\ Size}}{\mathrm{optimal\ Cell\ Size}}$ | （6.3-1） |
| **文字式** | $\text{偏斜度}=\dfrac{\text{最优单元尺寸}-\text{单元尺寸}}{\text{最优单元尺寸}}$ |  |

- `optimal cell size`：与当前单元具有相同外接圆半径的等边单元尺寸（#L19970）。原文式 (6.1) 分子 OCR 为 `Optim Cell Size`、分母为 `optimal Cell Size`；按上下文均指 optimal cell size，本页符号式统一写 Optimal，特此注明 OCR 字样（#L19964）。

## 适用范围与边界

- 等体积法只适用于四面体；它是 Fluent 四面体的默认偏斜度方法（#L19958-#L19962）。
- 需要评价其他面/单元形状时使用 [[Fluent网格偏斜度-等角偏差公式与适用单元]]；可在 `Quality Measure` 对话框把四面体方法切换为等角偏差法（#L19958-#L19962）。
- 偏斜度总体含义（0 为等边/理想、1 为完全退化、>1 无效）与分级表见 [[Fluent网格偏斜度-取值分级速查]]（#L19927-#L19950）。

## 相关

- [[Fluent网格偏斜度-等角偏差公式与适用单元]]：归一化等角偏斜度定义（所有面/单元形状）。
- [[Fluent网格偏斜度-取值分级速查]]：表 6.3 与总体取值含义。
- [[FluentSkewness-Based节点平滑-适用网格与停止判据]]：以最大偏斜度为目标的四面体内部节点平滑。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
