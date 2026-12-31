---
type: concept
title: Fluent反应器网络-默认参数速查
question: Fluent Reactor Network Model 中 Number of Reactors、ODE 相对/绝对误差容差与 Reactor Network Convergence Tolerance 的默认值各是多少？
description: 依据 §19.1.3，Reactor Network 默认 Number of Reactors=50、Solve Temperature 勾选；ODE Relative Error Tolerance=1e-5、Absolute=1e-12，Reactor Network Convergence Tolerance=1e-8。
aliases: [Reactor Network default number of reactors, ODE tolerance reactor network, reactor network convergence tolerance]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L71695-#L71773"
related: ["[[Fluent反应器网络-适用稳态与不适用场景]]", "[[Fluent残差定义与收敛判据]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent反应器网络-默认参数速查

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 查询对象与口径

Reactor Network Model 设置面板的默认参数与推荐行为（`#L71695-#L71773`）；仅当启用含反应的 species 模型时该面板才可用（`#L71695`）。

## 键值表

| 参数/控件 | 默认值或行为 |
|:--|:--|
| **Number of Reactors** | 默认 **50**（`#L71697-#L71699`） |
| **Solve Temperature** | 默认勾选（`#L71701-#L71703`） |
| **ODE Relative Error Tolerance** | 默认 **1e-5**（`#L71709-#L71711`） |
| **ODE Absolute Error Tolerance** | 默认 **1e-12**（`#L71711-#L71713`） |
| **Reactor Network Convergence Tolerance** | 默认 **1e-8**（`#L71723-#L71725`） |
| **求解器选择行为** | 默认 segregated 通常比 coupled 快，但可能过早停止；如停止过早可把收敛容差调低（`#L71727-#L71735`） |

## 例外与未定项

- 默认 composition 变量随所选 TCI 变化；自定义 field functions 最多选 4 个（`#L71765-#L71773`）。
- 求解器类型的具体默认项以界面显示为准；本页只抄录手册明示的数值。

## 相关

- [[Fluent反应器网络-适用稳态与不适用场景]]：何时可用反应器网络。
- [[Fluent残差定义与收敛判据]]：与其它收敛判据的区别。
- [[Ansys Fluent User's Guide]]：原书来源。
