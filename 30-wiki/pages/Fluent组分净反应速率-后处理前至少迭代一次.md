---
type: concept
title: Fluent组分净反应速率-后处理前至少迭代一次
question: Fluent 对物种净反应速率做后处理之前，为什么必须先运行至少一次迭代？
description: 依据 §19.1.3，组分净反应速率在物种输运计算过程中产生，后处理时必须先运行至少一次迭代，得到的反应速率数值才有效。
aliases: [species net reaction rate postprocessing, run at least one iteration reaction rate]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70485-#L70509"
related: ["[[Fluent组分输运-物种数上限与超限禁用模型]]", "[[Fluent稳态反应流-冷流到点火两步求解]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent组分净反应速率-后处理前至少迭代一次

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

对 species net reaction rates 做后处理前，**必须至少运行一次迭代**，否则反应速率尚未有效计算（`#L70509`）。

## 依据

- 手册说明 species net reaction rates 是在 species transport 计算期间产生的（`#L70509`）。
- 因而刚读入 case/data 或修改设置后，不能直接假定后处理显示的反应速率有效；需先让求解器执行至少一次迭代（`#L70509`）。

## 边界

- 该要求针对后处理反应速率变量，不等同于“计算已收敛”；至少一次迭代只保证速率有被计算，不保证物理收敛。
- 稳态 PDF 的其它后处理平均变量也有类似“需先运行”要求，见 §19.2 页面。

## 相关

- [[Fluent组分输运-物种数上限与超限禁用模型]]：可后处理的物种变量范围。
- [[Fluent稳态反应流-冷流到点火两步求解]]：反应流实际求解流程。
- [[Ansys Fluent User's Guide]]：原书来源。
