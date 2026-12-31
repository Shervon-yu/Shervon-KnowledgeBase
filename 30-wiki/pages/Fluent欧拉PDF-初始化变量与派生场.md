---
type: concept
title: Fluent欧拉PDF-初始化变量与派生场
question: Fluent 初始化 Eulerian PDF 输运时直接指定哪两个变量，物种质量分数与焓如何得到？
description: 依据 §19.2.2，Eulerian PDF 输运初始化只直接指定 mixture fraction 与 temperature；各物种质量分数与焓由燃料/氧化剂组成及初始化的混合分数和温度计算得到。
aliases: [Eulerian PDF initialization, initialize mixture fraction temperature PDF, Eulerian PDF initial species]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L71789-#L72132"
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L72005-#L72013"
related: ["[[Fluent欧拉PDF输运-模型参数默认值速查]]", "[[Fluent组分PDF输运-Lagrangian与Eulerian选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉PDF-初始化变量与派生场

> 覆盖：《Ansys Fluent User's Guide》§19.2（#L71789-#L72132）

## 单点断言

Eulerian PDF 输运初始化时**直接给定 mixture fraction 与 temperature**；各物种质量分数与焓由燃料/氧化剂组成以及初始化的 mixture fraction、temperature 派生计算（`#L72005-#L72013`）。

## 依据

- 手册列出 Eulerian PDF 初始化的两个变量：mixture fraction 与 temperature（`#L72005-#L72013`）。
- species mass fractions 与 enthalpy 根据燃料/氧化剂组成以及所初始化的 mixture fraction 和 temperature 计算（`#L72007-#L72013`）。
- 这使初始化不必逐项指定所有物种与焓，但前提是燃料/氧化剂组成已正确定义。

## 边界

- 本页是初始化规则；入口 Mixture Fraction、出口 Backflow Mixture Fraction 等边界条件另见边界说明。
- 不要把它套到 Lagrangian PDF 方法上，两者初始化页不同。

## 相关

- [[Fluent欧拉PDF输运-模型参数默认值速查]]：Eulerian PDF 默认参数。
- [[Fluent组分PDF输运-Lagrangian与Eulerian选型]]：两种 PDF 方案选择。
- [[Ansys Fluent User's Guide]]：原书来源。
