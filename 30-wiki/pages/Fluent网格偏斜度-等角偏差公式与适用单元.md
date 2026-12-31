---
type: concept
title: Fluent网格偏斜度-等角偏差公式与适用单元
question: Fluent 的归一化等角偏差偏斜度公式是什么，各符号怎样取，适用于哪些面/单元形状及 pyramid？
description: 依据 §6.3.3.4：归一化等角偏斜度=max[(θmax−θe)/(180−θe),(θe−θmin)/θe]；适用所有面/单元形状；θe 为等角面/单元的角（三角形60、四边形90）；单元取各面偏斜度最大值。
aliases: [normalized equiangular skewness, 等角偏斜度, 式6.2]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Skewness 归一化等角偏差）
    lines: "#L19956-#L19962"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（式6.2 与说明）
    lines: "#L19974-#L19992"
related: ["[[Fluent网格偏斜度-等体积公式与适用单元]]", "[[Fluent网格偏斜度-取值分级速查]]", "[[FluentSkewness-Based节点平滑-适用网格与停止判据]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: ["Fluent网格偏斜度-等体积与等角定义公式及分级表"]
updated: 2026-12-31
---

# Fluent网格偏斜度-等角偏差公式与适用单元

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Skewness 的归一化等角偏差部分（#L19956-#L19992）

## 单点断言

归一化等角偏斜度按 $\max[(\theta_{\max}-\theta_e)/(180-\theta_e),(\theta_e-\theta_{\min})/\theta_e]$ 定义，适用于**所有单元与面形状**（包括 pyramids、prisms），与只适用于四面体的等体积法不同（§6.3.3.4 #L19956-#L19962、#L19974-#L19992）。

## 依据

手册式 (6.2)（#L19974-#L19986）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\max\left[\dfrac{\theta_{\max}-\theta_e}{180-\theta_e},\ \dfrac{\theta_e-\theta_{\min}}{\theta_e}\right]$ | （6.3-2） |
| **文字式** | $\max\left[\dfrac{\text{面或单元的最大角}-\text{等角单元角}}{180-\text{等角单元角}},\ \dfrac{\text{等角单元角}-\text{面或单元的最小角}}{\text{等角单元角}}\right]$ |  |

- $\theta_{\max}$：面或单元的最大角；$\theta_{\min}$：最小角（#L19982-#L19986）。
- $\theta_e$：等角面/单元的角，例如三角形 60°、四边形 90°（#L19982-#L19986）。
- 单元的偏斜度取按该方法对**任一面的偏斜度计算的最大值**；理想 pyramid（skewness=0）的 4 个三角形面均为等角（等边三角形），四边形底面为正方形（#L19988-#L19992）。
- 表 6.3 的分级同样适用于归一化等角偏斜度（#L19992）；表见 [[Fluent网格偏斜度-取值分级速查]]。

## 适用范围与边界

- 等体积法只适用于四面体；等角偏差法适用于所有面/单元形状；四面体默认等体积法，可在 `Quality Measure` 对话框切换为角度偏差法（#L19958-#L19962）。
- 原文未区分更多 θe 的例外形状；只举三角形、四边形与 pyramid 说明，不外推未述单元（#L19982-#L19992）。

## 相关

- [[Fluent网格偏斜度-等体积公式与适用单元]]：四面体默认的等体积偏差公式。
- [[Fluent网格偏斜度-取值分级速查]]：表 6.3 与总体取值含义。
- [[FluentSkewness-Based节点平滑-适用网格与停止判据]]：以最大偏斜度为目标的平滑。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
