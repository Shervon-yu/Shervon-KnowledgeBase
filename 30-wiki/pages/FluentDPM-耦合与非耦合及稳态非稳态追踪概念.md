---
type: concept
title: FluentDPM-耦合与非耦合及稳态非稳态追踪概念
question: Fluent 离散相模型（DPM）中耦合与非耦合 DPM、稳态与非稳态颗粒追踪、parcel 各是什么含义？
description: 依据 Fluent 2024 R2 用户指南 §24.1.1，说明 Uncoupled DPM 颗粒仅供后处理且不影响流场、Coupled DPM 经 DPM Sources 反作用流场、稳态追踪一次走完全程而非稳态每步推进指定步数，以及 parcel 代表总质量流量的一份额。
aliases: [Uncoupled DPM, Coupled DPM, Steady Tracking, Unsteady Tracking, parcel, DPM 概念]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.1
    lines: "#L77644-#L77839"
related: ["[[FluentDPM-适用边界-体积分数与Knudsen数限制]]", "[[FluentDPM-连续相相互作用与源项更新]]", "[[FluentDPM-Parcel释放方法与粒子数公式]]", "[[FluentDPM随机轨道追踪-CL默认与RSM推荐值]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-耦合与非耦合及稳态非稳态追踪概念

> 覆盖：《Ansys Fluent User's Guide》§24.1（#L77644-#L77839）

## 定义

Fluent 的离散相模型在拉格朗日坐标系中跟踪连续相中分散的球形颗粒（可代表液滴或气泡），计算其轨迹以及与连续相之间的传热传质，并可选择是否计入两相耦合（§24.1，`#L77646`）。模型能力包括：拉格朗日轨迹（含惯性、流体曳力、重力，稳态与非稳态）、湍流涡对颗粒扩散的影响、颗粒加热/冷却、液滴汽化与沸腾、燃烧颗粒（挥发分析出与焦炭燃烧）、与连续相流场的可选耦合、液滴破碎与聚并、颗粒-颗粒碰撞与离散相空隙率（`#L77650-#L77666`）。

## 三组基本概念

| 概念 | 含义 | 出处 |
|:--|:--|:--|
| **Uncoupled DPM** | 颗粒只用于后处理：不请求就不跟踪；颗粒仍可因传热传质变化，但对应变化（如蒸发蒸气）不影响流场解 | `#L77694` |
| **Coupled DPM** | 颗粒对流体影响以 **DPM Sources** 传给流场；DPM 解与流场解应达到收敛且自洽的解 | `#L77696` |
| **Steady Tracking** | 启用后颗粒一释放就被追踪到按边界行为确定的终点（或达到最大步数）；每个颗粒通常穿过许多单元并更新各单元 DPM 源项，源项作用于定义次数的迭代/时间步后再追新轨迹 | `#L77704` |
| **Unsteady Tracking** | 每个颗粒先推进指定数量的颗粒时间步（不一定到达终点），再更新流场解；可与非稳态流并进（DPM 与流时间步可不同），也可与稳态流耦合（如连续颗粒源穿过系统） | `#L77706-#L77708` |

## Parcel（颗粒团）概念

耦合 DPM 中注射的质量流量决定 DPM 源项的绝对值，但逐一跟踪真实颗粒数通常不可行，故模型跟踪的是 **parcel**：每个 parcel 代表总连续质量流量（稳态追踪）或每个时间步释放总质量（非稳态追踪）的一份额；它仍具有指定颗粒直径，其轨迹用单颗粒松弛时间计算（`#L77712-#L77714`）。parcel 的质量/质量流量在计算 DPM 源项时很重要：一粒代表液滴蒸发少量蒸气，整个 parcel 的总效应通常大得多；DDPM 还用它算离散相浓度以输入欧拉相体积分数；DEM 中 parcel 占有有限体积并按所代表质量计算体积与等价"parcel 直径"用于接触力，但穿流轨迹仍用"颗粒直径"（`#L77714-#L77718`）。

**parcel 数目的决定因素**：parcel 数由模型设置决定，不是真实颗粒数；影响输入包括注射位置数、非稳态追踪的注射频率、粒径分布中的尺寸个数（Rosin-Rammler）、湍流扩散的随机尝试次数、某些喷雾的破碎特性；parcel 多计算昂贵但利于收敛（避免单个 parcel 对流场影响过大），一般应安排足够 parcels 以形成代表全部颗粒行为的统计样本（`#L77720`）。

## 适用范围与边界

颗粒追踪是否稳态/非稳态独立于流场求解器选择：可用瞬态求解器做稳态轨迹，也可在稳态连续相中做非稳态追踪；启用破碎或碰撞模型模拟喷雾时 Unsteady Particle Tracking 会自动打开（§24.2.2，`#L77898`）。模型限制见 [[FluentDPM-适用边界-体积分数与Knudsen数限制]] 与 [[FluentDPM-与其他模型及并行方法的兼容性限制]]。

## 相关

- [[FluentDPM-连续相相互作用与源项更新]]：Coupled DPM 的源项施加方式。
- [[FluentDPM-Parcel释放方法与粒子数公式]]：parcel 释放四法与式 24.1。
- [[FluentDPM-适用边界-体积分数与Knudsen数限制]]：稀相与连续介质适用界限。
