---
type: concept
title: FluentDPM-颗粒旋转-粗糙壁与布朗运动设置
question: Fluent DPM 的 Particle Rotation、Rough Wall Model 与 Brownian Motion 各怎样启用，旋转曳力律与 Magnus 举力律的默认选项是什么，布朗运动为何必须配 Stokes-Cunningham 曳力律且需启用什么方程？
description: 依据 Fluent 2024 R2 用户指南 §24.3.19.3–§24.3.19.5，说明 Particle Rotation 的 Rotational Drag Law 默认 none（零力矩）、Magnus Lift Law 默认 none；
aliases: [Particle Rotation, Rotational Drag Law, Magnus Lift Law, Rough Wall Model, Brownian Motion]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L80523-#L80600"
related: ["[[FluentDPM-注射物性-曳力律的可用条件与必填参数]]", "[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-适用边界-体积分数与Knudsen数限制]]", "[[FluentDPM-注射类型与初始条件概述]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-颗粒旋转-粗糙壁与布朗运动设置

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 颗粒旋转（§24.3.19.3）

在 Set Injection Properties 的 Physical Models 页勾 **Particle Rotation**，相关选项出现；Point Properties 页须为 single/group/surface/volume 给角速度分量、为 cone 给角速度大小；对每个 DPM 反射壁须在 Wall 对话框 DPM 页给**摩擦系数**（`#L80525-#L80561`）。

| 选项 | 可选模型 |
|:--|:--|
| **Rotational Drag Law**（旋转阻力系数 $C_\omega$） | **Dennis-et-al**（Theory Guide 式 12.67）；**none（默认）** 表示零力矩，不计流体对颗粒旋转运动的影响 |
| **Magnus Lift Law**（旋转举力系数 $C_{RL}$） | **Oesterle-Bui-Dinh**（式 12.18）；**Tsuji-et-al**（基于自旋速率，式 12.19）；**Rubinow-Keller**（$C_{RL}$ 对自旋速率线性，式 12.21）；**none（默认）** 不包含 Magnus 举力 |

（`#L80531-#L80557`。）TUI 入口：`define/models/dpm/injections/injection-properties/set/physical-models/particle-rotation`（需先用 `.../set/pick-injections-to-set` 选注射）（`#L80565`）。

## 粗糙壁模型（§24.3.19.4）

1. 在注射 Physical Models 页勾 **Rough Wall Model**；2. 对相应壁面在 Wall 对话框 DPM 页设 Discrete Phase BC Type 为 **reflect**；3. 指定壁面粗糙参数：**Ra**（壁面平均粗糙度）、**Rq**（粗糙结构标准差）、**RSm**（平均粗糙度斜率，壁材峰间的平均距离）（`#L80567-#L80587`）。
**注意**：DPM Wall Roughness Parameters 仅在 Set Injection Properties 中选了 Rough Wall Model 且壁面为 reflect 型时才会在 Wall 对话框出现（`#L80589-#L80591`）。

## 布朗运动（§24.3.19.5）

对**层流中的亚微米颗粒**可计入布朗运动对轨迹的影响：在 Physical Models 页勾 **Brownian Motion**。**必须同时**在 Drag Law 下拉选 **Stokes-Cunningham**，并指定 **Cunningham 修正 $C_c$**；该选项**仅在启用能量方程时可用**（`#L80595-#L80599`）。

## 相关

- [[FluentDPM-注射物性-曳力律的可用条件与必填参数]]：Stokes-Cunningham 与曳力律。
- [[FluentDPM-适用边界-体积分数与Knudsen数限制]]：亚微米/连续介质边界。
- [[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]：Physical Models 页其他物理选项。
