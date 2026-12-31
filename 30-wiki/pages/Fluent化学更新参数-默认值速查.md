---
type: concept
title: Fluent化学更新参数-默认值速查
question: Fluent 的 Flow Iterations per Chemistry Update、Aggressiveness Factor、Temperature Threshold 及 EDC 子模型的默认值各是多少？
description: 依据 §19.1.1.2，速查化学更新默认值：Flow Iterations per Chemistry Update 默认 1；Aggressiveness Factor 范围 0–1、默认 0.5；Temperature Threshold 默认 200 K；EDC 默认 Constant Coefficients，PSR 默认 Dynamic Cmix。
aliases: [Flow Iterations per Chemistry Update, Aggressiveness Factor, Temperature Threshold, EDC default]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69522-#L69578"
related: ["[[Fluent湍流-化学相互作用模型选型]]", "[[Fluent化学求解器-可用条件与选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent化学更新参数-默认值速查

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 查询对象与口径

查询 Species Model 中有限速率/EDC 化学更新相关参数及 EDC 子模型的默认值；适用 Fluent 2024 R2 用户指南 §19.1.1.2（`#L69522-#L69578`）。

## 键值表

| 参数/控件 | 默认值或取值 | 出现/生效条件 |
|:--|:--|:--|
| **Flow Iterations per Chemistry Update** | 默认 **1**，即每个 flow iteration 更新一次化学（`#L69522`） | Finite-Rate/No TCI；None-Direct Source 时不显示（`#L69522`）。EDC 两个子模型同样默认 1（`#L69554-#L69560`） |
| **Aggressiveness Factor** | 范围 **0–1**，默认 **0.5**；0 最稳健但最慢，1 最快但最不稳定（`#L69526`） | Finite-Rate/No TCI 的稳态计算，且仅 Stiff Chemistry Solver 或 CHEMKIN-CFD Solver 时出现（`#L69524-#L69526`） |
| **Aggressiveness Factor（EDC）** | 范围 **0–1**，默认 **0.5**（`#L69558-#L69560`） | Constant Coefficients 与 PSR 两个 EDC 子模型均有 |
| **Temperature Threshold** | 默认 **200 K**；低于该温度的网格反应速率置零（`#L69530`） | Finite-Rate/No TCI 中仅 Stiff Chemistry Solver 或 CHEMKIN-CFD Solver 时可用（`#L69530`）；EDC 两子模型也列出（`#L69562-#L69564`） |
| **EDC 子模型** | 默认 **Constant Coefficients**（标准 EDC）；另一选项为 Partially Stirred Reactor（`#L69544-#L69548`） | TCI = Eddy-Dissipation Concept |
| **PSR 的 Mixing Model** | 默认 **Dynamic Cmix**（按式 7.51 计算）；另一选项为 Constant Cmix（使用 Mixing Constant）（`#L69566-#L69572`） | EDC 子模型选 PSR |

## 例外与未定项

- Constant Coefficients 的 Volume Fraction Constant 与 Time Scale Constant 手册给出推荐默认值但未在本段抄录数值；不要将界面默认数值当作本页已核实内容（`#L69548-#L69552`）。
- PSR 的 Fractal Dimension 仅 Dynamic Cmix 时输入（`#L69572`）。

## 相关

- [[Fluent湍流-化学相互作用模型选型]]：四类 TCI 的适用与推荐。
- [[Fluent化学求解器-可用条件与选型]]：参数出现所依赖的 Chemistry Solver。
- [[Ansys Fluent User's Guide]]：原书来源。
