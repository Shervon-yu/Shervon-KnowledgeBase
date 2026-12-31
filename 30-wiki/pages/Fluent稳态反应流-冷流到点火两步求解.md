---
type: concept
title: Fluent稳态反应流-冷流到点火两步求解
question: Fluent 稳态反应流计算如何按“先冷流、后反应”的两步流程稳定启动？
description: 依据 §19.1.3，稳态反应流可先关闭 Volumetric Reactions 与产物物种方程，迭代得到收敛冷流，再重新启用体积反应和产物物种方程继续求解；该两步法仅适用于稳态。
aliases: [steady reacting flow two-step, cold flow first, enable reactions after cold flow]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70387-#L70405"
related: ["[[Fluent稳态燃烧-点火源设置与初始Patch]]", "[[Fluent反应流密度-欠松弛因子默认与降低范围]]", "[[Ansys Fluent User's Guide]]", "[[Fluent组分净反应速率-后处理前至少迭代一次]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent稳态反应流-冷流到点火两步求解

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 目标与前提

目的是稳态反应流稳定启动；手册明确此 two-step procedure **仅适用于稳态计算**（`#L70387-#L70405`）。

## 有序步骤

1. **关闭反应**：在 Species Model 中取消 Volumetric Reactions（`#L70389-#L70393`）。
2. **关闭产物物种方程**：在 Solution Controls 的 Equations 中禁用 product species 的方程（`#L70393-#L70395`）。
3. **求解冷流**：初始化并迭代不含反应的冷流场至收敛（`#L70395-#L70397`）。
4. **重新开启反应**：启用 Volumetric Reactions，并重新启用产物物种方程（`#L70399-#L70403`）。
5. **继续求解**：从收敛冷流继续迭代反应流；若仍难点火，配合点火源与欠松弛策略（`#L70403-#L70405`）。

## 完成判据与注意

- 进入步骤 4 前冷流应已收敛；不要在反应和产物方程仍关闭时判断反应流已收敛。
- 仅稳态可用；瞬态（含 PDF 输运等非稳态路线）不套用本流程。
- 点火源设置见 [[Fluent稳态燃烧-点火源设置与初始Patch]]，密度欠松弛见 [[Fluent反应流密度-欠松弛因子默认与降低范围]]。

## 相关

- [[Fluent稳态燃烧-点火源设置与初始Patch]]：点火源与 Patch 初始场。
- [[Fluent反应流密度-欠松弛因子默认与降低范围]]：启动困难时的密度松弛。
- [[Ansys Fluent User's Guide]]：原书来源。
