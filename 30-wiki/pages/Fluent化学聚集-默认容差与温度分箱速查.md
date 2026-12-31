---
type: concept
title: Fluent化学聚集-默认容差与温度分箱速查
question: Fluent Chemistry Agglomeration 的 TUI 默认误差容限和 Temperature Bin 是多少，增大它们会如何影响精度和速度？
description: 依据 §19.3，Chemistry Agglomeration 的 TUI 默认 Agglomerate Chemistry Error Tolerance 为 0.02、Temperature Bin 为 10；增大两参数会聚成更少簇、减少 ODE 调用并更快，但精度损失更大，一般无需低于 0.01 和 10 K。
aliases: [Chemistry Agglomeration defaults, agglomerate chemistry error tolerance 0.02, temperature bin 10]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72133-#L72536"
  - book: Ansys Fluent User's Guide
    section: §19.3
    lines: "#L72425-#L72437"
related: ["[[Fluent化学加速方法-候选选型]]", "[[FluentISAT-容差存储与日志速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent化学聚集-默认容差与温度分箱速查

> 覆盖：《Ansys Fluent User's Guide》§19.3（#L72133-#L72536）

## 查询对象与口径

Chemistry Agglomeration 通过把 composition 相近的网格/颗粒聚集，减少化学 ODE 调用；本节查询 TUI prompt 中两个参数的默认值及调参方向（`#L72425-#L72437`）。

## 键值表

| 参数 | 默认/建议 | 增大时的影响 |
|:--|:--|:--|
| **Agglomerate Chemistry Error Tolerance** | TUI prompt 默认 **0.02**；一般无需低于 **0.01**（`#L72433-#L72437`） | 容差越大，形成的 clusters 越少、计算越快，但误差越大（`#L72425-#L72429`） |
| **Temperature Bin（$\Delta_T$）** | TUI prompt 默认 **10 K**；一般无需低于 **10 K**（`#L72433-#L72437`） | 以温度分箱聚合相近组成；手册建议在速度与精度间折中，参数过大将增大误差（`#L72425-#L72429`） |

## 例外与未定项

- 手册指出这两个参数越大，聚集越快但误差越大；更小容差/更细温度分箱更精确但更慢；具体折中需按算例验证（`#L72425-#L72429`）。
- 本节未给出 Chemistry Agglomeration 的全部 GUI 字段；以 Integration Parameters 界面为准。

## 相关

- [[Fluent化学加速方法-候选选型]]：化学聚集与其他加速手段的选择。
- [[FluentISAT-容差存储与日志速查]]：ISAT 容差/存储查表。
- [[Ansys Fluent User's Guide]]：原书来源。
