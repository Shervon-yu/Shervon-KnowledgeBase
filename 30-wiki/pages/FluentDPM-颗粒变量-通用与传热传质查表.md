---
type: concept
title: FluentDPM-颗粒变量-通用与传热传质查表
question: Fluent DPM 颗粒轨迹着色、逐步报告与非稳态当前位置可用的通用颗粒变量及传热传质变量有哪些，各自日志符号名、单位与取值口径是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.9.7（P-04 查表页）表 24.7 与 24.8：列出粒子驻留时间、ID、XYZ/径向/切向位置速度、直径密度比热、温度、定律索引、追踪格式、包裹质量/直径/体积等通用变量，以及潜热、汽化限制时间、Lewis/Nusselt/Bt/Bm、组分质量分数、焓与液/挥发分/焦炭分数等传热传质变量。
aliases: [Table 24.7, Table 24.8, General Particle Variables, Particle Variables with Heat and Mass Transfer, particle-resid-time, particle-law-index]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83386-#L83486"
related: ["[[FluentDPM-颗粒变量-DEM旋转破碎与自定义查表]]", "[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-离散相后处理功能总览]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-颗粒变量-通用与传热传质查表

> 覆盖：《Ansys Fluent User's Guide》§24.9.7 表 24.7、表 24.8（#L83386-#L83486）。页型：P-04 查表页。

## 用途

下列颗粒变量可用于：给颗粒轨迹着色、逐步报告（Step-by-Step Reporting of Trajectories）、非稳态颗粒当前位置与状态报告（`#L83388-#L83394`）。表 24.7 变量对所有 DPM 模拟可用（`#L83408`）；表 24.8 变量在启用颗粒传热/传质时可用（`#L83463`）。

## 表 24.7 通用颗粒变量（`#L83410-#L83462`）

| Name | 日志符号名 | 单位 | 口径 |
|:--|:--|:--|:--|
| Particle Residence Time | particle-resid-time | time | 自颗粒注射起的时间（`#L83414`） |
| Particle ID | particle-id | - | 唯一（全局）颗粒 ID（`#L83415`） |
| Surface ID | surface-id | - | 释放颗粒的表面 ID，否则 -1（`#L83416`） |
| Particle X/Y/Z Position | particle-x-position 等 | length | 全局坐标；Z 仅 3D（`#L83417-#L83424`） |
| Particle Radial/Theta Position | particle-radial-position 等 | length/angle | 仅 3D，相对参考 thread 定义的柱坐标；θ 从含 Y 轴平面起算（`#L83425-#L83426`） |
| Particle X/Y/Z Velocity、Radial、Swirl、Magnitude | particle-x-velocity 等 | velocity | 全局分量；径向/旋流仅 3D 柱坐标（`#L83427-#L83432`） |
| Particle Diameter | particle-diameter | length | 颗粒直径（`#L83433`） |
| Particle Density | particle-density | density | 可为温度函数；多组分颗粒按液滴组分体积加权（`#L83434`） |
| Particle Specific Heat | particle-Cp | specific-heat | 当前颗粒温度下的材料比热（若用物性平均则取参考温度）（`#L83435`） |
| Particle Binary Diffusivity | particle-binary-diffusivity | diffusivity | 液滴/多组分：蒸汽组分在颗粒温度下的二元扩散系数；燃烧：氧化剂在连续相温度下的值（`#L83436`、`#L83442`） |
| Particle Mass | particle-mass | mass | 颗粒质量（`#L83443`） |
| Particle Temperature | particle-temperature | temperature | 未求解颗粒温度时为 300 K（`#L83444`） |
| Particle Law Index | particle-law-index | - | 1 惰性加热、2 液滴汽化、3 液滴沸腾、4 脱挥发、5 表面燃烧、6 惰性冷却、7 多组分颗粒定义（`#L83445`） |
| Particle On Wall Flag | particle-on-wall | - | 为膜颗粒时 True(1)（`#L83446`） |
| Particle Reynolds Number | particle-reynolds-number | - | 颗粒雷诺数（`#L83447`） |
| Particle Time Step | particle-time-step | time | 数值积分所用时间步（`#L83448`） |
| Particle Number in Parcel | particle-number-in-parcel | mass/time 或无量纲 | 稳态：单位时间颗粒质量；非稳态：包裹内颗粒数（稳态不可用）（`#L83449`） |
| Tracking Scheme | tracking-scheme | - | 0 Euler 隐式、1 Euler 梯形、2 指数解析、3 Runge-Kutta 显式（`#L83450`） |
| Number of Refinements | number-of-refinements | - | 自适应积分中时间步缩小的次数（`#L83451`） |
| Particle Penetration | particle-penetration | length | 包裹自注射参考位置起的行程（`#L83452`） |
| Parcel Mass | parcel-mass | mass | 仅非稳态 = 颗粒质量 × 每包裹颗粒数（`#L83453`） |
| Parcel Diameter | parcel-diameter | length | 仅非稳态，由包裹质量与密度算得（`#L83454`） |
| Parcel Volume | parcel-volume | volume | 仅非稳态 = 颗粒体积 × 每包裹颗粒数（`#L83460`） |
| Particle Current Time | particle-current-time | time | 仅非稳态，等于当前流动时间（`#L83461`） |

## 表 24.8 传热传质颗粒变量（`#L83465-#L83486`）

| Name | 日志符号名 | 单位 | 口径 |
|:--|:--|:--|:--|
| Latent Heat | latent-heat | specific-energy | 当前颗粒温度下的颗粒潜热（`#L83469`） |
| Vaporization Limiting Time | vaporization-limiting-time | time | 达到 Vaporization Limiting Factors 所定质量与温度变化比例的时间尺度；仅当离散相模型 Numerics 页 Coupled Heat-Mass Solution 组未启用 Droplet/Multicomponent 时可用（`#L83470`） |
| Particle Lewis Number | particle-lewis-number | - | 仅液滴颗粒（`#L83471`） |
| Particle Nusselt Number | particle-nusselt-number | - | Ranz-Marshall Nusselt 数（`#L83472`） |
| Bt Heat Transfer Number | bt-heat-transfer-number | - | 仅液滴；Spalding 传热数（Theory Guide 式 12.96）（`#L83473`） |
| Bm Mass Transfer Number | bt-mass-transfer-number | - | 仅液滴；Spalding 传质数（Theory Guide 式 12.86；原文日志名为 bt-mass-transfer-number）（`#L83474`） |
| Mass Fraction of species-n | （表内缺） | - | 仅多表面反应燃烧颗粒，Selected Solid Species 中固体组分质量分数（`#L83475`） |
| Particle Mass Fraction of species-n | （表内缺） | - | 仅多组分颗粒，液相组分质量分数（`#L83476`） |
| Particle Enthalpy | （表内缺） | specific-energy | 当前颗粒温度下的焓；多组分按液滴组分焓的质量加权（`#L83482`） |
| Particle Liquid Mass Fraction | particle-liquid-mass-fraction | - | 湿燃烧颗粒：液相分数；液滴：挥发分分数（`#L83483`） |
| Particle Volatile Mass Fraction | particle-volatile-fraction | - | 燃烧颗粒：挥发分质量分数；液滴：挥发分分数（`#L83484`） |
| Particle Char Mass Fraction | particle-char-fraction | - | 仅燃烧颗粒，焦炭组分质量分数（`#L83485`） |

## 边界

- 原文表格中若干符号名/公式符号因 OCR 缺失（如 Species-n、Particle Enthalpy 的日志符号名），本页照录不补造（`#L83475-#L83482`）。
- DEM、旋转、用户自定义颗粒、破碎的变量见 [[FluentDPM-颗粒变量-DEM旋转破碎与自定义查表]]；单元平均量见 [[FluentDPM-离散相场变量-自动可用与需启用均值RMS]]。

## 相关

- [[FluentDPM-颗粒变量-DEM旋转破碎与自定义查表]]：表 24.9–24.12。
- [[FluentDPM-颗粒类型与激活的定律]]：Law Index 1–7 对应的颗粒定律。
- [[FluentDPM-离散相后处理功能总览]]：§24.9 总入口。
