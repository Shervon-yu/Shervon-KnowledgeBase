---
type: concept
title: FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值
question: 颗粒到达壁面、入口、出口或内部边界时 Fluent DPM 有哪些边界条件类型，各自对轨迹与物料作何处理，各类边界的默认 DPM 条件是什么，reinject 与 wall-jet 的适用与限制是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.4.1–§24.4.2，逐类给出 reflect/trap/escape/wall-jet/wall-film/interior/reinject/user-defined 的颗粒命运与适用边界；wall、symmetry、axis 默认 reflect 且恢复系数 1.0，流动边界默认 escape，内部边界默认 interior；
aliases: [DPM boundary conditions, reflect, trap, escape, wall-jet, wall-film, interior, reinject, user-defined DPM BC]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.4
    lines: "#L80880-#L81287"
related: ["[[FluentDPM-恢复系数与摩擦系数-默认值与分段函数]]", "[[FluentDPM-壁面撞击传热与颗粒壁面热交换选项]]", "[[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]", "[[FluentDPM-注射类型与初始条件概述]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值

> 覆盖：《Ansys Fluent User's Guide》§24.4（#L80880-#L81287）

## 颗粒到达边界的可能结局

颗粒到达物理边界（如壁面或入口）时，Fluent 施加离散相边界条件决定轨迹命运（§24.4，`#L80882-#L80900`）：弹性或非弹性碰撞反射；穿过边界逃逸（在撞击点从计算中消失）；在壁面被捕获（不挥发物在撞击点损失、颗粒/液滴中挥发分释放到气相）；穿过内部边界区（散热器 radiator 或多孔跃层 porous jump）；随颗粒物性与撞击角沿壁面滑移；形成液膜（壁膜模型）；用指定注射的位置和速度信息重新注入；或用 UDF 模拟撞壁行为。边界条件可按 zone 分别定义（`#L80900`）。

## 可用类型与语义（§24.4.1）

在边界条件对话框（壁面需点 DPM 页）设置，可选：**reflect、trap、escape、wall-jet、wall-film、interior、user-defined**（`#L80920-#L80944`）。

| 类型 | 处理/适用 |
|:--|:--|
| **reflect** | 颗粒带动量变化反弹；非旋转颗粒用恢复系数（Theory Guide 式 12.193）；旋转颗粒用 Tsuji 等模型（含摩擦效应）；至少一条注射启用 Rough Wall Model 时可在 Wall 对话框给壁面粗糙参数（`#L80968-#L80978`） |
| **trap** | 终止轨迹计算，命运记为 trapped；蒸发液滴全部质量瞬时进入边界相邻单元气相；燃烧颗粒剩余挥发分进入气相、不再焦炭燃烧、颗粒不再参与传热（`#L80982`） |
| **escape** | 颗粒遇该边界记为 escaped，轨迹计算终止（`#L80992`） |
| **wall-jet** | 适用于无显著液膜的高温壁面、喷雾如射流的高 Weber 数撞击；不适用于液膜重要工况（如 SI 发动机进气道喷射、雨水径流）（`#L81000`） |
| **wall-film** | 拉格朗日壁膜模型（§24.6）（`#L81006`） |
| **interior** | 颗粒穿过内部边界；仅可用于 radiator、porous jump 等内部边界区（`#L81010`） |
| **reinject** | 把到达边界（如出口）的颗粒重新送回计算域（`#L81016`） |
| **user-defined** | 用 UDF 计算边界处颗粒行为（`#L81052`） |

混合 DPM 边界条件可在不同边界分别指定，模型可混合使用（`#L80944`）。

## reinject 补射规则（§24.4.1.7）

- 位置与速度取自用户指定注射，其他颗粒属性不变（`#L81016`）；用于流化床等未解析外部管路与气固分离器的情形（`#L81018`）。
- 设置：选到边界的 zone 点 Edit，在 DPM 页 Discrete Phase BC Type 选 **reinject**，在 **Use Settings From** 选提供位置/速度的注射（`#L81022-#L81028`）。
- 可用现有注射，也可专建只定位置初速的注射：在该注射 Set Injection Properties 的 Particle Reinjection 组勾 **Reinjection Only**，使其本身不注入颗粒；此选项与颗粒补射一样**仅非稳态追踪可用**（`#L81030`）。
- 后处理与报告中，补射颗粒仍归属其最初注入的注射（`#L81034`）。
- 延迟补射：在 Set Injection Properties 确认选 **Reinjection Only**，并在 Point Properties 页指定 **Reinjection Time Delay**；延迟期间颗粒立即出现在图形后处理的新位置，但在各自延迟期结束前不运动、不与连续相作用（`#L81036-#L81042`）。
- 可用 `DEFINE_DPM_BC` UDF 修改补射行为（`#L81048`）。

## 默认边界条件（§24.4.2）

Fluent 假定（`#L81056-#L81064`）：**wall、symmetry、axis** 默认 **reflect**，两恢复系数均为 1.0；**所有流动边界**（压力/速度入口、压力出口等）默认 **escape**；**所有内部边界**（radiator、porous jump 等）默认 **interior**。恢复系数**只能对 wall 边界**修改。

## 相关

- [[FluentDPM-恢复系数与摩擦系数-默认值与分段函数]]：reflect 的法向/切向系数设置。
- [[FluentDPM-壁面撞击传热与颗粒壁面热交换选项]]：reflect/wall-jet/wall-film 的颗粒-壁面换热。
- [[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]：壁面侵蚀/结垢参数。
