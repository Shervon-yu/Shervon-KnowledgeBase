---
type: concept
title: FluentDPM-破碎模型-各模型必填参数与默认值
question: Fluent DPM 的注射级破碎模型 TAB、Wave、KHRT、SSD、Schmehl 各要输入哪些参数，Wave 的 B0/B1 默认与推荐值是多少，KHRT 的 Levich 常数置零、Wave 的 Rayleigh 增长各有什么效果？
description: 依据 Fluent 2024 R2 用户指南 §24.3.19.6，说明 Enable Breakup 可选 TAB/Wave/KHRT/SSD/Madabhushi/Schmehl；TAB 给 y0（默认0推荐）与 Breakup Parcels；
aliases: [breakup models, TAB, Wave, KHRT, SSD, Schmehl, Breakup Max Generation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L80603-#L80725"
related: ["[[FluentDPM-注射物性-曳力律的可用条件与必填参数]]", "[[FluentDPM-Madabhushi破碎推荐常数]]", "[[FluentDPM-碰撞聚并与破碎选项的联动]]", "[[FluentDPM-注射类型与初始条件概述]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-破碎模型-各模型必填参数与默认值

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 启用与模型列表

在注射的 Physical Models 页勾 **Enable Breakup** 并选 **Breakup Model：TAB、Wave、KHRT、SSD、Madabhushi 或 Schmehl**（§24.3.19.6，`#L80603-#L80605`）。前提：全局 Options 已启用 Breakup，且破碎或碰撞模型启用时自动切到非稳态颗粒追踪（§24.2.5.12，`#L78486-#L78488`；§24.2.2，`#L77898`）。

## 各模型必填参数

| 模型 | 必填参数与默认/推荐 |
|:--|:--|
| **TAB** | **y0**（零时刻初始变形，式 12.405）：**默认 $y_0=0$，推荐**；**Breakup Parcels**：把液滴分成若干子 parcel，子 parcel 直径按 Rosin-Rammler 分布采样，可用 `/define/models/dpm/spray-model/tab-randomize-breakup-parceldiameter?` 关闭随机化 |
| **Wave** | **B0**（式 12.435）：**默认 0.61，几乎所有算例可接受，一般无需修改**；**B1**（式 12.437）：**推荐 1.73** |
| **KHRT** | **B0、B1**（同 Wave）；**Ctau**（式 12.442）；**CRT**（式 12.443）；**CL**（式 12.438，Levich 常数） |
| **SSD** | **Critical We**（临界 Weber 数，式 12.444）；**Core B1**（式 12.445）；**Target Np**（缩放前给每个子 parcel 的液滴数，缩放用于保证总质量正确）；**Xi**（式 12.446；**Xi 为负值**，$\exp(Xi)$ 是子颗粒比母 parcel 小的典型因子） |
| **Schmehl** | **Breakup Parcels**（分裂后子 parcel 数，**默认 1**；子 parcel 直径按 root normal 分布采样）；**Breakup Max Generation**（子 parcel 最大代数，初始注入颗粒为第 0 代，第一次破碎后子颗粒为第 1 代，以此类推；达上限停止破碎）；**Subsequent Statistical Breakup**（启用后达最大代数时改走统计破碎模型：不再创建子 parcel，而增加 parcel 内颗粒数并调整粒径以守恒母 parcel 的全部充填质量） |
| **Madabhushi** | 见 [[FluentDPM-Madabhushi破碎推荐常数]]：适用 single、group、cone（推荐 solid-cone）；仅配 dynamic-drag（或 UDF 曳力律）；Wave 部分 B0=2.44、B1=10，柱状破碎部分 C0=3.44。还需 Jet Diameter、Ligament Factor、Column Drag Cd 等（`#L80673-#L80721`） |

（`#L80607-#L80671`。）

## Wave 与 KHRT 的 Rayleigh 区行为

- 两模型均按圆柱液体射流的初始破碎构造。在 **Rayleigh 区**（低气体 Weber 数），圆柱射流破碎出的液滴直径可比射流本身更大；此时模型假定注射中输入的初始直径就是连续圆柱液体射流的直径，因此**液滴直径可增长超过初始直径**（`#L80625`、`#L80647`）。
- 抑制方法：`/define/models/dpm/spray-model/wave-allow-rayleigh-growth? no`；对使用 Wave 或 KHRT 破碎模型的**所有注射无条件生效**（`#L80627-#L80631`）。
- **KHRT 的 Liquid Core Approximation**：KHRT 还使用液核近似；把 **Levich 常数 $C_L$ 设为 0** 可抑制液核近似的使用（`#L80647`）。

## 两种子颗粒控制（Schmehl 与 Madabhushi 共用）

**Breakup Max Generation** 与 **Subsequent Statistical Breakup** 的定义见上表；Madabhushi 也需指定这两项控制子颗粒生成（`#L80715`）。稳态模拟还须给合适的 Particle Time Step Size 与 Number of Time Steps 以控制喷雾密度（`#L80723`）。

## 相关

- [[FluentDPM-Madabhushi破碎推荐常数]]：Madabhushi 常数专页（§52.2）。
- [[FluentDPM-注射物性-曳力律的可用条件与必填参数]]：dynamic-drag 条件。
- [[FluentDPM-碰撞聚并与破碎选项的联动]]：全局 Breakup 与 Consider Children。
