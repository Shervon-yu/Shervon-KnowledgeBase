---
type: concept
title: FluentDPM-随机轨迹-随机数发生器播种与分区无关规则
question: Fluent 颗粒追踪的随机数发生器如何播种和携带，为什么结果与并行分区无关，默认又为什么按流动迭代和/或颗粒时间步初始化？
description: 依据 Fluent 2024 R2 用户指南 §24.8.3，随机数发生器在单个颗粒上初始化并随颗粒携带，使结果不依赖并行分区；因轨迹数常不足以使连续流源项独立于随机种子，默认按流动迭代和/或颗粒时间步初始化以增大给定注射参数内起始条件变化。
aliases: [DPM random number generator seeding, RNG carried with particles, partition independent random trajectories, flow iteration particle time step initialization]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.8.3
    lines: "#L82497-#L82499"
related: ["[[FluentDPM-随机轨迹-使用随机数的模型清单]]", "[[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]", "[[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]", "[[FluentDPM-相间交换项欠松弛默认值与线性增长]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-随机轨迹-随机数发生器播种与分区无关规则

> 覆盖：《Ansys Fluent User's Guide》§24.8.3（`#L82497-#L82499`）

## 规则一：单颗粒播种，随颗粒携带

用于颗粒追踪的随机数发生器在**单个颗粒上初始化（播种）**，并**随颗粒携带**。因此随机轨迹的结果**与并行分区无关**（`#L82497`）。

## 规则二：默认按流动迭代和/或颗粒时间步初始化

- **原因**：通常轨迹数不足以使连续相流动源项独立于随机数发生器的种子（`#L82499`）。
- **默认做法**：随机数发生器的初始化基于**流体流动迭代和/或颗粒时间步**，从而在给定注射参数内增大起始条件的变化（`#L82499`）。
- **可改性**：默认初始化可用 TUI 命令修改，涉及 `re-randomize-every-iteration` 与 `re-randomize-every-timestep` 两个开关，分别见 [[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]] 与 [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]（`#L82501-#L82527`）。

## 与随机化模型的关系

随机轨迹用于 11 类注射与追踪模型（随机面注射、Rosin-Rammler 粒径分布、体积注射、错列、雾化器、锥形注射方向、随机破碎直径、随机碰撞、湍流随机追踪、布朗运动等），清单见 [[FluentDPM-随机轨迹-使用随机数的模型清单]]（`#L82473-#L82495`）。

## 相关

- [[FluentDPM-随机轨迹-使用随机数的模型清单]]：哪些模型用到随机轨迹。
- [[FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价]]：设为 n 时重复随机序列及残差/结果代价。
- [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]：两种开关的四种组合。
- [[FluentDPM-相间交换项欠松弛默认值与线性增长]]：降低源项振荡的另一条途径。
