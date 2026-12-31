---
type: concept
title: FluentDTRM辐射通量平衡的充分射线条件
question: 为什么 DTRM 算出的辐射热流有时不满足严格热平衡，如何减小这种不平衡？
description: 依据 §16.3.10.3，DTRM 只在射线数足够的极限下给出全局热平衡与辐射热流平衡；射线不足以离散射线追踪必然出现辐射通量不严格平衡，可通过为每条壁面边界选取更多射线来减小，而不能视为求解器错误。
aliases: [DTRM heat balance, DTRM 辐射通量不平衡, DTRM 射线数, DTRM global heat balance]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.10.3 Overall Heat Balances When Using the DTRM
    lines: "#L65864-#L65866"
related:
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
  - "[[FluentDTRM-Graphics-簇与射线显示选项]]"
  - "[[FluentDTRMP1S2SRosseland壁面-辐射边界条件]]"
supersedes: []
updated: 2026-12-31
---

# FluentDTRM辐射通量平衡的充分射线条件

## 单点断言

DTRM 只有在**射线数足够**的极限下才给出全局热平衡与辐射热流平衡；任意实际计算中若射线数不足，辐射通量可能不服从严格平衡（§16.3.10.3，`#L65866`）。

## 原因与量化方向

- 这种不平衡是**离散射线追踪过程的必然结果**，不是能量方程耦合错误（`#L65866`）。
- 减小办法：为每条壁面边界选取**更多射线**（增大每条壁面的射线数）；原文未给出通用最低射线数阈值。

## 边界

- 若需要检查辐射传热守恒，可用 Flux Reports 对每个边界或全部边界求和（`#L65856`），见 [[Fluent辐射后处理-变量类别与符号约定]]。
- 射线方向/数量的离散参数设置在 DTRM 模型设置中（§16.3.4），不属于本页范围。

## 相关

- [[Fluent辐射模型-启用入口与六种可选模型]]
- [[FluentDTRM-Graphics-簇与射线显示选项]]
- [[FluentDTRMP1S2SRosseland壁面-辐射边界条件]]
