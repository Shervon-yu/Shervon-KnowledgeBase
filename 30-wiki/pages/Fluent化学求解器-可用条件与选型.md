---
type: concept
title: Fluent化学求解器-可用条件与选型
question: Fluent 的 Relax to Chemical Equilibrium、Stiff Chemistry Solver、CHEMKIN-CFD Solver 与 None-Direct Source 各在什么条件下可用，何时应选哪一个？
description: 依据 §19.1.1.2，对比四种 Chemistry Solver：Relax to Chemical Equilibrium 不适用 EDC；Stiff 与 CHEMKIN-CFD 仅用于 Finite-Rate/No TCI 或 EDC；None-Direct Source 适合密度基而不推荐压力基。
aliases: [Chemistry Solver selection, Stiff Chemistry Solver, CHEMKIN-CFD Solver, Relax to Chemical Equilibrium]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69580-#L69596"
related: ["[[Fluent湍流-化学相互作用模型选型]]", "[[Fluent非预混燃烧设置步骤]]", "[[Fluent模型兼容性限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent化学求解器-可用条件与选型

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 选择任务与约束

在 Species Model 中选定 TCI 后，Chemistry Solver 列表只显示与该 TCI 匹配的选项；需同时考虑是否真正求解有限速率化学、是否为 EDC、以及压力基/密度基求解器（`#L69580-#L69596`）。

## 候选×准则对照

| 候选 Chemistry Solver | 可用前提 | 行为/代价 | 限制与推荐 |
|:--|:--|:--|:--|
| **Relax to Chemical Equilibrium** | 不适用于 EDC（`#L69582`） | 不求解反应、把反应向化学平衡松弛（`#L69582`） | 需所有 species 的热力学数据；Not in thermo.db 的自建 species 会报错并需补全 thermo（`#L69582-#L69590`） |
| **Stiff Chemistry Solver** | 仅 Finite-Rate/No TCI 或 EDC（`#L69592`） | 处理刚性有限速率化学 | 压力基稳态下需注意特征时间近似（见刚性化学页） |
| **CHEMKIN-CFD Solver** | 仅 Finite-Rate/No TCI 或 EDC（`#L69592`） | 采用 Ansys Chemkin algorithms；OK/Apply 时若未导入机理则提示导入（`#L69594`） | 物性方法自动设为 chemkin（`#L69594`）；使用限制见加密机理页 |
| **None - Direct Source** | 不依赖 stiff solver，显式使用 chemistry source terms（`#L69596`） | 与 density-based 的 monolithic 方程求解最匹配，可实现最强方程耦合（`#L69596`） | 手册**不推荐压力基**，应改用 relaxation 或 stiff-chemistry solver（`#L69596`） |

## 推荐分支

- 压力基求解器 → 用 relaxation 或 stiff-chemistry solver，不用 None-Direct Source（`#L69596`）。
- 密度基求解器 → None-Direct Source 是期望的显式耦合选项（`#L69596`）。
- 使用 EDC → 不可选 Relax to Chemical Equilibrium；可选 Stiff Chemistry Solver 或 CHEMKIN-CFD Solver（`#L69582`、`#L69592`）。

## 边界

- 表中的“可用”取决于当前 TCI 下拉列表；本页不把其他章节的 solver 限制当作本段结论。
- CHEMKIN-CFD 的物性自动设置细节另见对应查表页。

## 相关

- [[Fluent湍流-化学相互作用模型选型]]：TCI 与 Chemistry Solver 的配套选择。
- [[Fluent非预混燃烧设置步骤]]：平衡化学路线与本页 Relax 选项的区别。
- [[Fluent模型兼容性限制]]：全局求解器兼容性。
- [[Ansys Fluent User's Guide]]：原书来源。
