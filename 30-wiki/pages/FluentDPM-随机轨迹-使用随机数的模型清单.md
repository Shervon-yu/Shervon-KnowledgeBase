---
type: concept
title: FluentDPM-随机轨迹-使用随机数的模型清单
question: Fluent DPM 中哪些颗粒注射与追踪模型会使用随机化颗粒轨迹（§24.8.3 列出的模型有哪些）？
description: 依据 Fluent 2024 R2 用户指南 §24.8.3，查表列出使用随机化颗粒轨迹的 11 类模型：随机面注射、Rosin-Rammler 粒径分布、体积注射、轴向/径向/时间错列、雾化器、锥形注射方向、随机破碎直径、随机碰撞、湍流随机追踪与布朗运动。
aliases: [Random Trajectories models, randomization particle trajectories, stochastic tracking models]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.8.3
    lines: "#L82471-#L82495"
related: ["[[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]]", "[[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]", "[[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]", "[[FluentDPM-表面注射-流率按面积缩放与随机起点]]", "[[FluentDPM-RosinRammler分布公式与参数拟合]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-随机轨迹-使用随机数的模型清单

> 覆盖：《Ansys Fluent User's Guide》§24.8.3（`#L82471-#L82495`）

## 查询对象与口径

原文列出**颗粒轨迹随机化**用于下列颗粒注射与追踪模型（`#L82473`）。凡属下列模型，其颗粒轨迹/起始条件或破碎直径受随机数影响，随即涉及随机数发生器初始化规则（`#L82497-#L82505`）。

## 使用随机化轨迹的 11 类模型

| 序号 | 原文模型 | 含义 | 出处 |
|:--:|:--|:--|:--|
| 1 | random surface injection | 随机面注射 | `#L82475` |
| 2 | Rosin-Rammler injection diameter distribution | Rosin-Rammler 注射粒径分布 | `#L82477` |
| 3 | volume injection | 体积注射 | `#L82479` |
| 4 | axial or radial staggering of injections | 注射的轴向或径向错列 | `#L82481` |
| 5 | atomizer injections | 雾化器注射 | `#L82483` |
| 6 | cone injection direction | 锥形注射方向 | `#L82485` |
| 7 | temporal staggering of injections | 注射的时间错列 | `#L82487` |
| 8 | random breakup diameters (for example, from the TAB breakup model) | 随机破碎直径（如 TAB 破碎模型给出的直径） | `#L82489` |
| 9 | particle stochastic collision models | 颗粒随机碰撞模型 | `#L82491` |
| 10 | stochastic tracking in turbulent flows | 湍流中的随机轨道追踪 | `#L82493` |
| 11 | Brownian motion model | 布朗运动模型 | `#L82495` |

## 相关

- [[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]]：单颗粒播种随颗粒携带与默认初始化依据。
- [[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]：每迭代是否更新随机性的 TUI 及权衡。
- [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]：表 24.6 四组合。
- [[FluentDPM-表面注射-流率按面积缩放与随机起点]]：随机面注射的注射设置。
- [[FluentDPM-RosinRammler分布公式与参数拟合]]：Rosin-Rammler 分布参数。
