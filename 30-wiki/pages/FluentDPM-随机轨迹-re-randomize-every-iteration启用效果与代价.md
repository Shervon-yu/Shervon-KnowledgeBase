---
type: concept
title: FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价
question: Fluent 中把 re-randomize-every-iteration 设为 n 时，哪些情形会重复相同随机数序列，对流动残差与结果稳定性有什么好处和代价，替代降低源项振荡的办法是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.8.3，re-randomize-every-iteration 默认 yes；设为 n 时稳态算例或在同一非稳态颗粒时间步内重复计算会复用相同随机序列，因轨迹与源项变化更小可降低流动残差，但结果更依赖轨迹数与网格微扰；替代方案是减小 DPM 源项欠松弛因子，代价是更多迭代。
aliases: [re-randomize-every-iteration, Update randomness every iteration, repeat random number sequence, DPM source term oscillation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.8.3
    lines: "#L82501-#L82511"
related: ["[[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]]", "[[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]", "[[FluentDPM-随机轨迹-使用随机数的模型清单]]", "[[FluentDPM-相间交换项欠松弛默认值与线性增长]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价

> 覆盖：《Ansys Fluent User's Guide》§24.8.3（`#L82501-#L82511`）

## 开关与默认值

TUI 命令（原文）：

`define/models/dpm/injections/re-randomize-every-iteration? Update randomness every iteration? [yes] n`

默认值为 **yes**（每次迭代更新随机性）；示例回答 `n` 关闭逐迭代更新（`#L82503-#L82505`、表 24.6 `#L82521`）。

## 设为 n 时的效果与代价

| 维度 | 原文说明 | 出处 |
|:--|:--|:--|
| 适用情形 | 稳态算例，或同一非稳态颗粒时间步被重复计算（在一个流动时间步内执行多次迭代） | `#L82503` |
| 随机序列行为 | 已初始化的注入颗粒会以**相同随机数序列重复**（`#L82503-#L82505`） |
| 好处 | 轨迹与源项变化幅度更小，可**降低流体流动残差** | `#L82507` |
| 代价 | 结果更依赖**轨迹数的变化**以及网格的细微改动 | `#L82507-#L82511` |
| 替代方案 | 减小 DPM 源项的欠松弛因子以降低源项振荡，代价是需要更多迭代才能收敛 | `#L82511` |

## 与其他开关的区别

- 本命令只控制迭代层面的重新随机化；另一开关 `re-randomize-every-timestep` 及两者四种组合效果见 [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]（`#L82513-#L82527`）。
- 源项欠松弛的默认值与线性增长命令见 [[FluentDPM-相间交换项欠松弛默认值与线性增长]]（`#L82433-#L82461`）。
- 随机数发生器默认播种规则见 [[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]]（`#L82497-#L82499`）。

## 相关

- [[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]]：为何默认与流动迭代/颗粒时间步相关。
- [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]：表 24.6 完整组合。
- [[FluentDPM-随机轨迹-使用随机数的模型清单]]：受随机化影响的 11 类模型。
- [[FluentDPM-相间交换项欠松弛默认值与线性增长]]：减小源项振荡的替代办法。
