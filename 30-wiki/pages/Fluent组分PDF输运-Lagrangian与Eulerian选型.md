---
type: concept
title: Fluent组分PDF输运-Lagrangian与Eulerian选型
question: Fluent 的 Composition PDF Transport 在 Lagrangian 与 Eulerian 两种方法之间应如何按精度、成本和化学求解器配置选择？
description: 依据 §19.2，Lagrangian 精度更高但收敛与运行显著更慢，默认启用带 ISAT 的 Stiff Chemistry Solver 且不能在 Boundary 面板直接设组分边界；Eulerian 可设边界组分、Stiff 默认关闭，适合需要欧拉边界/均值场处理的场景。
aliases: [Composition PDF Transport selection, Lagrangian PDF vs Eulerian PDF, Fluent PDF transport]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L71789-#L72132"
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L71789-#L71973"
related: ["[[Fluent非预混燃烧设置步骤]]", "[[Fluent化学求解器-可用条件与选型]]", "[[Fluent湍流模型选择要点]]", "[[Ansys Fluent User's Guide]]", "[[Fluent欧拉PDF-初始化变量与派生场]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent组分PDF输运-Lagrangian与Eulerian选型

> 覆盖：《Ansys Fluent User's Guide》§19.2（#L71789-#L72132）

## 选择任务与约束

Composition PDF Transport 求解组成 PDF 的输运，可用于湍流燃烧；必须使用 **pressure-based solver**，density-based solver 不可用（`#L71811-#L71813`）。

## 候选×准则对照

| 候选 | 精度/成本 | 化学求解器默认配置 | 组分边界条件写法 | 其他关键设置 |
|:--|:--|:--|:--|:--|
| **Lagrangian PDF Transport** | 物理模型上更精确；但显著增加收敛时间与运行时间（`#L71789-#L71791`） | 使用 Fluent **Stiff Chemistry Solver**，ISAT **默认启用**（`#L71891`） | 不能在 Boundary 面板直接指定 species BC（仅 Eulerian 适用）（`#L71909`） | 需设置颗粒/PDF 输运与化学加速，具体见 §19.2.1 |
| **Eulerian PDF Transport** | 欧拉场方法；本段未给出更快或更慢的定量结论 | Stiff Chemistry Solver **默认关闭**；stiff mechanism 可手动开启（`#L71951`） | 入口设 Mixture Fraction、出口设 Backflow Mixture Fraction（`#L71985`） | 仅 IEM 混合模型；默认单模式忽略温度脉动，可勾 Include Temperature Fluctuations；气体 Mixing Constant 默认 2（`#L71961-#L71967`） |

## 推荐分支

- **精度优先且能承受更长收敛/运行时间** → Lagrangian PDF Transport（`#L71789-#L71791`）。
- **需要通过 Boundary 面板设置物种边界条件** → Eulerian PDF Transport（`#L71909`、`#L71985`）。
- Eulerian 遇到 stiff mechanism → 手动开启 Stiff Chemistry Solver（`#L71951`）；需要温度脉动时勾选 Include Temperature Fluctuations（`#L71961-#L71963`）。
- 两者都要求 pressure-based；density-based 不可用（`#L71811-#L71813`）。

## 验证要求

- 选型后按对应小节核对边界条件；Lagrangian 的组分统计、平均与收敛判据与 Eulerian 不同，分别见对应页面。
- 本节将 detailed chemistry 成本作为 PDF 方法的核心权衡，应按机理规模与可用计算预算验证。

## 相关

- [[Fluent欧拉PDF输运-模型参数默认值速查]]：Eulerian 参数默认值。
- [[Fluent拉格朗日PDF稳态-收敛判据与后处理]]：Lagrangian 稳态停止判据。
- [[Fluent化学求解器-可用条件与选型]]：Stiff/CHEMKIN 的 TCI 前提。
- [[Fluent非预混燃烧设置步骤]]：另一类湍流燃烧模型。
- [[Ansys Fluent User's Guide]]：原书来源。
