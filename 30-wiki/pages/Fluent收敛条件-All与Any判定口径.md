---
type: concept
title: Fluent收敛条件-All与Any判定口径
question: Fluent 的 Convergence Conditions 中，按 All Conditions are Met 与 Any Condition is Met 两个键查表时分别对应什么总体收敛判定逻辑？
description: 依据 §52.2.18：All Conditions are Met 要求所有收敛条件判据均满足（含 Residual Monitors 内判据）；Any Condition is Met 只要任一收敛条件判据满足即算收敛（同样含 Residual Monitors 内判据）。
aliases: [Convergence Conditions, All Conditions are Met, Any Condition is Met, Fluent convergence criteria]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.18（Convergence Conditions Dialog Box）
    lines: "#L160835-#L160901"
related:
  - "[[Fluent残差定义与收敛判据]]"
  - "[[Fluent非线性瞬态统计量不是真实统计]]"
  - "[[Fluent报告定义-多区域与表面默认合并口径]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent收敛条件-All与Any判定口径

《Ansys Fluent User's Guide》§52.2.18（#L160895-#L160901）给出 Convergence Conditions 两种总体判定选择的逻辑。本页为 **P-04 查表页**：按键 `All Conditions are Met` / `Any Condition is Met` 查总体组合逻辑。

## 查询对象与口径

- 查询键：Convergence Conditions 对话框中的总体判定选择（All Conditions are Met、Any Condition is Met）。
- 值：多个收敛条件判据如何组合为“求解达到收敛”的总体判定。
- 口径：收敛条件可由 report definitions（如 surface、volume、lift、drag 等报告量）定义，对话框据此检查求解是否达到设定条件（§52.2.18 #L160835-#L160837）；本表只给总体组合逻辑，不展开单项阈值字段。

## 键值表

| Convergence Conditions（键） | 对应判定逻辑 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| **All Conditions are Met** | 当**所有**收敛条件的判据都满足时，求解才被视为收敛 | **包括 Residual Monitors 对话框中的判据** | §52.2.18（#L160895-#L160897） |
| **Any Condition is Met** | 当**任一**收敛条件的判据满足时，求解即被视为收敛 | **同样包括 Residual Monitors 对话框中的判据** | §52.2.18（#L160899-#L160901） |

## 未定项与边界

- 本页只回答“所有/任一”这一层总体组合逻辑；单个条件的 Stop Criterion、Ignore Iterations Before、Use Iterations、Check For 等字段不在本节展开。
- Residual Monitors 的判据在这两种选择下都被纳入总体判定；残差定义与默认收敛阈值见 [[Fluent残差定义与收敛判据]]，不在此重复。
- 手册注明 Convergence Conditions 区域的部分标签随稳态或瞬态变化（§52.2.18 #L160837-#L160841）；本页只采用 All/Any 两段明确写出的判定逻辑。

## 相关

- [[Fluent残差定义与收敛判据]]：残差监视器的定义与默认收敛判据。
- [[Fluent非线性瞬态统计量不是真实统计]]：报告量统计口径，及“判据满足”不等于瞬态统计已达稳态的边界。
- [[Fluent报告定义-多区域与表面默认合并口径]]：作为收敛条件来源的报告定义如何合并所选区域或表面。
- [[Ansys Fluent User's Guide]]
