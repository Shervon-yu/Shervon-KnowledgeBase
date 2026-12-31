---
type: concept
title: FluentDPM-颗粒变量-DEM旋转破碎与自定义查表
question: Fluent DPM 在启用 DEM 模型、颗粒旋转、用户自定义颗粒或颗粒破碎时分别额外提供哪些颗粒变量，日志符号名与取值口径是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.9.7 表 24.9–24.12（P-04 查表页）：DEM 粒子的总/碰撞 XYZ 力与总 XYZ 加速度及模（仅上一时间步值且不存 .dat）；旋转角速度三分量与模；用户自定义颗粒的 user-value-i（TP_USER_REAL）；
aliases: [Table 24.9, Table 24.10, Table 24.11, Table 24.12, DEM particle variables, particle-breakup-type, user-value-i]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83487-#L83559"
related: ["[[FluentDPM-颗粒变量-通用与传热传质查表]]", "[[FluentDPM-破碎模型-各模型必填参数与默认值]]", "[[FluentDPM-颗粒旋转-粗糙壁与布朗运动设置]]", "[[FluentDPM-自定义颗粒定律与UDF入口]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-颗粒变量-DEM旋转破碎与自定义查表

> 覆盖：《Ansys Fluent User's Guide》§24.9.7 表 24.9–24.12（#L83487-#L83559）。页型：P-04 查表页。

## 表 24.9 DEM 模型颗粒变量（`#L83487-#L83509`）

启用 DEM 模型时可用；总力 = 体积力+体积力（body force and volume force），碰撞力 = 碰撞时作用在 DEM 颗粒上的体积力（`#L83493`、`#L83502`）。

| Name | 日志符号名 | 单位 | 口径与锚点 |
|:--|:--|:--|:--|
| Total X/Y/Z Force | force-x-total、force-y-total、force-z-total | force | 粒子碰撞期间所受总力分量；**显示上一时间步的值，不存 .dat**（`#L83493-#L83495`） |
| Total Force Magnitude | force-total-mag | force | 总力模（`#L83496`） |
| Collision X/Y/Z Force | force-x-coll、force-y-coll、force-z-coll | force | 碰撞时体积力分量；上一时间步值，不存 .dat（`#L83502-#L83504`） |
| Collision Force Magnitude | force-coll-mag | force | 碰撞力模（`#L83505`） |
| Total X/Y/Z Acceleration | acc-x-total、acc-y-total、acc-z-total | acceleration | 总力引起的总加速度分量；上一时间步值，不存 .dat（`#L83506-#L83508`） |
| Total Acceleration Magnitude | acc-total-mag | acceleration | 总加速度模（`#L83509`） |

## 表 24.10 颗粒旋转变量（`#L83513-#L83522`）

启用颗粒旋转时可用：Angular X/Y/Z Velocity（日志 x/y/z-angular-velocity，单位 angular velocity，绕 X/Y/Z 轴转速）与 Angular Velocity Magnitude（angular-velocity-mag）（`#L83519-#L83522`）。

## 表 24.11 用户自定义颗粒变量（`#L83524-#L83530`）

启用用户自定义颗粒时可用：**User Value i**（日志 user-value-i，无量纲），即存储在 `TP_USER_REAL(tp, i)` 中的用户数据；示例见 Fluent Customization Manual 的 `DEFINE_DPM_SCALAR_UPDATE`（`#L83530`）。

## 表 24.12 颗粒破碎变量（`#L83532-#L83558`）

启用颗粒破碎时可用（`#L83532`）：

| Name | 日志符号名 | 单位 | 口径与锚点 |
|:--|:--|:--|:--|
| Particle Breakup Type | particle-breakup-type | - | 0 None、1 Levich、2 TAB、3 WAVE、4 KHRT、5 SSD、6 Madabhushi、7 Schmehl（`#L83538`） |
| Particle Weber Number Gas | particle-weber-number-gas | - | 基于气体密度的液体 Weber 数（`#L83539`） |
| Particle Weber Number Liquid | particle-weber-number-liquid | - | 基于颗粒密度的液体 Weber 数（`#L83540`） |
| SSD break up time | ssd-break-up-time | time | Theory Guide 式 12.445（`#L83541`） |
| Normalized TAB displacement | normalized-TAB-displacement | - | Theory Guide 式 12.405（`#L83547`） |
| Normalized TAB velocity | normalized-TAB-velocity | 1/time | Theory Guide 式 12.409（`#L83548`） |
| WAVE break up time | WAVE-break-up-time | time | Theory Guide 式 12.437（`#L83549`） |
| WAVE mass in shed drops | WAVE-mass-in-shed-drops | mass | WAVE 破碎过程中剥离子液滴质量（`#L83550`） |
| WAVE shed drops cutoff mass | WAVE-shed-drops-cutoff-mass | mass | 剥离颗粒截断质量；剥离质量超过该值时新建包裹（`#L83551`） |
| Accumulated break up time | accumulated-break-up-time | time | Theory Guide 式 12.442（`#L83552`） |
| PILCH_ERDMAN deformation time | PILCH_ERDMAN-deformation-time | time | Theory Guide 式 12.448（`#L83553`） |
| PILCH_ERDMAN break up time | PILCH_ERDMAN-break-up-time | time | Theory Guide 式 12.449（`#L83554`） |
| PILCH_ERDMAN total break up time | PILCH_ERDMAN-total-break-up-time | time | Theory Guide 式 12.455（`#L83555`） |
| PILCH_ERDMAN initial weber number | PILCH_ERDMAN-initial-weber-number | - | Pilch-Erdman 破碎开始时的颗粒 Weber 数，用于算变形与破碎时间（`#L83556`） |
| PILCH_ERDMAN initial diameter | PILCH_ERDMAN-initial-diameter | length | Pilch-Erdman 破碎开始时的颗粒直径（`#L83557`） |
| MADABHUSHI column break up time | MADABHUSHI-column-break-up-time | time | Theory Guide 式 12.447（`#L83558`） |

## 边界

- DEM 力与加速度变量只反映**上一时间步**且不写入 `.dat`，不能当作时间积分历史数据（`#L83493`）。
- 各破碎模型的参数设置见 [[FluentDPM-破碎模型-各模型必填参数与默认值]]；公式本身在 Theory Guide，原文只给式号（`#L83541-#L83558`）。

## 相关

- [[FluentDPM-颗粒变量-通用与传热传质查表]]：表 24.7、24.8。
- [[FluentDPM-破碎模型-各模型必填参数与默认值]]：破碎模型启用与输入。
- [[FluentDPM-颗粒旋转-粗糙壁与布朗运动设置]]：旋转模型设置。
- [[FluentDPM-自定义颗粒定律与UDF入口]]：`TP_USER_REAL` 的 UDF 背景。
