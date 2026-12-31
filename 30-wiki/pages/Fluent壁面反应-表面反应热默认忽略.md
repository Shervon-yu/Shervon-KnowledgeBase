---
type: concept
title: Fluent壁面反应-表面反应热默认忽略
question: Fluent 表面反应模型中，表面反应热默认是否计入能量方程，若要计入需要设置什么？
description: 依据 §19.1.3，Fluent 默认忽略表面反应热；如需将表面反应热纳入能量方程，需要启用计算并为相关物种指定生成焓（formation enthalpies）。
aliases: [Heat of Surface Reactions default ignored, surface reaction heat Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70699-#L70709"
related: ["[[Fluent表面位点-初始覆盖度归一规则]]", "[[Fluent组分输运-物种数上限与超限禁用模型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent壁面反应-表面反应热默认忽略

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

Fluent **默认忽略表面反应热**（heat of surface reactions）；要让表面反应热影响能量方程，需启用相应选项并为涉及物种提供 **formation enthalpies**（`#L70707-#L70709`）。

## 依据

- 手册在 Surface Reaction Model 设置中列出：默认不包含表面反应热，可勾选 Heat of Surface Reactions 并输入物种的标准生成焓（`#L70707-#L70709`）。
- 相邻的 Mass Deposition Source 与 Diffusion Energy Source 是各自独立的壁面源项选项，不能与“反应热默认忽略”混为一个开关（`#L70695-#L70703`）。

## 边界

- 忽略的是表面反应热项，不代表壁面传热或组分输运全部关闭。
- 手册此段未给出缺失生成焓时的补全方法；需按材料数据库/机理文件准备。

## 相关

- [[Fluent表面位点-初始覆盖度归一规则]]：表面位点模型的初始覆盖度要求。
- [[Fluent组分输运-物种数上限与超限禁用模型]]：表面物种/位点物种在物种数超限时的可用性。
- [[Ansys Fluent User's Guide]]：原书来源。
