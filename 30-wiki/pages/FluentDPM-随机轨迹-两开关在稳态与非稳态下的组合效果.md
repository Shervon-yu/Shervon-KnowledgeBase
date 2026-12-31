---
type: concept
title: FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果
question: re-randomize-every-iteration 与 re-randomize-every-timestep 默认值各是什么，按表 24.6 四种组合时，稳态颗粒在不同 DPM 更新中以及非稳态颗粒在相同或不同颗粒时间步中的随机数初始化是否变化？
description: 依据 Fluent 2024 R2 用户指南 §24.8.3 表 24.6，re-randomize-every-iteration 与 re-randomize-every-timestep 默认均为 yes；查表给出 (yes,yes)、(no,yes)、(yes,no)、(no,no) 四组合下稳态与非稳态颗粒 RNG 初始化是否不同，并保留例外脚注。
aliases: [Table 24.6, re-randomize-every-timestep, re-randomize-every-iteration, RNG initialization combinations]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.8.3
    lines: "#L82513-#L82527"
related: ["[[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]", "[[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]]", "[[FluentDPM-随机轨迹-使用随机数的模型清单]]", "[[FluentDPM-非稳态与单流束轨迹显示规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果

> 覆盖：《Ansys Fluent User's Guide》§24.8.3（`#L82513-#L82527`）

## 查询对象与口径

本页查表：两个随机化初始化设置对稳态/非稳态颗粒 RNG 初始化的影响。原文表 24.6 标题为 *Randomization of Particle Trajectories in Steady and Unsteady Cases*，并称其概括这两个设置对**非稳态颗粒**算例的影响（`#L82515-#L82525`）。

- 开关 1：`re-randomize-every-iteration`，默认 **yes**，TUI 见 [[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]（`#L82505`、`#L82521`）。
- 开关 2：`re-randomize-every-timestep`，默认 **yes**。原文正文说对非稳态颗粒追踪还有第二个可用相同随机数的 TUI 命令，但 md 中该命令名缺失（`#L82513`）；开关名取自表 24.6（`#L82521-#L82522`）。
- 四列设置组合依次为 `(re-randomize-every-iteration, re-randomize-every-timestep)` = (yes, yes)、(no, yes)、(yes, no)、(no, no)（`#L82521-#L82522`）。

## 表 24.6：四种组合的 RNG 初始化效果

| 设置 / 动作（原文行为） | iter=yes, tstep=yes | iter=no, tstep=yes | iter=yes, tstep=no | iter=no, tstep=no |
|:--|:--:|:--:|:--:|:--:|
| `re-randomize-every-iteration` 取值 | yes（默认） | no | yes | no |
| `re-randomize-every-timestep` 取值 | yes（默认） | yes | no | no |
| 稳态颗粒：不同 DPM 更新中注入时 RNG 初始化不同 | 是 | 否 | 是 | 否 |
| 非稳态颗粒：同一（重复的）颗粒时间步内注入时 RNG 初始化不同 | 否 | 否 | 是 | 否 |
| 非稳态颗粒：不同颗粒时间步注入时 RNG 初始化相同 | 否 | 否 | 否（例外：同一 DPM 更新内的不同颗粒时间步）[b] | 是 |

出处：`#L82521-#L82525`。

**脚注 [b]**：上述例外发生在指定的颗粒时间步小于流动时间步时（`#L82527`）。

## 结果读法

- 稳态颗粒在不同 DPM 更新间是否换用不同 RNG 初始化，与 `re-randomize-every-iteration` 的列取值一致（`#L82523`）。
- 非稳态颗粒在同一重复颗粒时间步内，只有 `(iter=yes, tstep=no)` 组合会得到不同的 RNG 初始化（`#L82524`）。
- 非稳态颗粒跨不同颗粒时间步时，只有 `(iter=no, tstep=no)` 组合保证初始化相同；`(iter=yes, tstep=no)` 下存在脚注 [b] 的例外（`#L82525`、`#L82527`）。

## 相关

- [[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]：第一个开关的效果与代价。
- [[FluentDPM-随机轨迹-随机数发生器播种与分区无关规则]]：单颗粒播种与默认依据。
- [[FluentDPM-随机轨迹-使用随机数的模型清单]]：11 类随机化模型。
- [[FluentDPM-非稳态与单流束轨迹显示规则]]：非稳态轨迹显示相关规则。
