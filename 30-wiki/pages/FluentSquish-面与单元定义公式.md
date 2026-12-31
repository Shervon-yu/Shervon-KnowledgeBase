---
type: concept
title: FluentSquish-面与单元定义公式
question: Fluent 的 Squish 质量度量如何用面单位面积向量与质心连向量定义，face squish 与 cell squish 的参考向量各是哪一段？
description: 依据 §6.3.3.4：Squish 量化为单元相对其面的非正交性，定义为 1 − (A·r_c)/|r_c|；A 是面单位面积向量，r_c 在 face squish 中连接相邻单元质心，在 cell squish 中连接单元质心与面质心。
aliases: [Squish, face squish, cell squish, 式6.3]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（Squish）
    lines: "#L20018-#L20028"
related: ["[[FluentCheckQuality-默认指标与详细级别]]", "[[FluentOrthoSkew-单元定义公式与边界规则]]", "[[FluentAutoNodeMove-两种模式默认重复次数]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSquish-面与单元定义公式

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 Squish（#L20018-#L20028）

## 单点断言

Squish 量化单元相对其各面的**非正交性**，定义为 $1-\boldsymbol{A}\cdot\boldsymbol{r}_c/\lvert\boldsymbol{r}_c\rvert$；同一公式按 $\boldsymbol{r}_c$ 取法分 face squish 与 cell squish 两支：前者连相邻单元质心，后者连单元质心与面质心（§6.3.3.4 #L20020-#L20028）。

## 依据

手册式 (6.3)（#L20022-#L20028）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $1-\dfrac{\boldsymbol{A}\cdot\boldsymbol{r}_c}{\lvert\boldsymbol{r}_c\rvert}$ | （6.3-1） |
| **文字式** | $1-\dfrac{\text{面单位面积向量}\cdot\text{参考向量}}{\lvert\text{参考向量}\rvert}$ |  |

- $\boldsymbol{A}$：面单位面积向量（face unit area vector）（#L20026）。
- $\boldsymbol{r}_c$：参考向量；**face squish** 为连接相邻单元质心的向量；**cell squish** 为连接该单元质心与面质心的向量（#L20028）。
- 分母 $\lvert\boldsymbol{r}_c\rvert$ 为参考向量模长（#L20028）。

## 适用范围与边界

- 点积项为 `cos` 形式：面单位面积向量与参考向量同向共线时为 1，故 $1-\cos$ 越小越正交；不要混用 face squish 与 cell squish 的 $\boldsymbol{r}_c$ 取法（#L20022-#L20028）。
- `Mesh → Check Quality` 的 `/mesh/check-quality-level` 设为 1 时会额外报告 cell squish，见 [[FluentCheckQuality-默认指标与详细级别]]（#L18909）。
- 本页不展开 Ortho Skew 的逐面最大值规则；见 [[FluentOrthoSkew-单元定义公式与边界规则]]（#L20090-#L20136）。

## 相关

- [[FluentCheckQuality-默认指标与详细级别]]：何时额外报告 cell squish。
- [[FluentOrthoSkew-单元定义公式与边界规则]]：面法向/质心向量的 Ortho Skew 定义。
- [[FluentAutoNodeMove-两种模式默认重复次数]]：使用质量判据的自动节点移动。
- [[Fluent网格质量评价指标]]：求解器侧质量要求。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
