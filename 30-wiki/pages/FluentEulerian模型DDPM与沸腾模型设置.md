---
type: concept
title: FluentEulerian模型DDPM与沸腾模型设置
question: Fluent Eulerian 中如何启用稠密离散相 DDPM，相定义、体积分数极限与颗粒源项耦合怎么设置？
description: DDPM 启用步骤（Models 选 Dense Discrete Phase Model 并自动启用 DPM/曳力/传热）、离散相定义、Volume Fraction Approaching 阈值（0.75、0.75×0.63=0.4725）、Injections、能量耦合与 Enhanced Numerics。
aliases: ["DDPM启用", "Dense Discrete Phase Model", "稠密离散相设置"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.8
    lines: "#L90307-#L90950"
related: ["[[FluentEulerian壁面沸腾与多分散沸腾设置流程]]", "[[FluentEulerian模型相定义与相间作用力]]", "[[Ansys Fluent User's Guide]]", "[[FluentEulerianMulti-FluidVOF设置与曳力限制速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian模型DDPM与沸腾模型设置

> 覆盖：《Ansys Fluent User's Guide》（#L90307-#L90950）。页型：P-02 操作流程页。

## 目标与前提
使用 Eulerian 模型并需追踪稠密颗粒相。

## 有序步骤
按原文 Models/Phases/Injections 设置顺序启用并配置 DDPM。

### 定义

Eulerian 多相模型可叠加：稠密离散相（DDPM，§26.5.8）、壁面沸腾（§26.5.9）与多分散沸腾（§26.5.10）、Multi-Fluid VOF（§26.5.11）。各模型有独立限制与自动默认设置（《Ansys Fluent User's Guide》§26.5.8–§26.5.11 `#L90307-#L90950`）。

### DDPM（§26.5.8，`#L90307-#L90425`）

**重要**：启用 DDPM 会自动启用 DPM 模型（DPM 对话框 Interaction with Continuous Phase 呈启用状态）；DDPM 仅用于 Eulerian 多相模型，DPM 与 Eulerian 的限制同样适用于 DDPM。工作流：

1. Multiphase Model 的 Models 标签 Hybrid Models 组选 **Dense Discrete Phase Model**，填 Number of Discrete Phases → Apply。自动：Phase Interaction > Forces 的 Drag Coefficient 选 **averaged-discrete-phase-drag**（对应 $K_{DPM}$，式 14.498：按穿过流体单元的所有颗粒所受流体曳力的停留时间平均；单颗粒曳力律取自 Set Injection Properties）；开启能量方程时 Heat 标签 Heat Transfer Coefficient 选 **averaged-discrete-phase-heat**（$h_{DPM}$，式 14.500：按各颗粒在单元内停留时间加权平均颗粒-流体传热，传热律取自 injection 设置）。
2. Phases 标签：在 Discrete Phase 项定义离散相属性；非颗粒流无额外输入（材料后台自动指定，直径是解的一部分）。为防止颗粒浓度非物理偏高，可启用 **Volume Fraction Approaching Continuous Flow Limit** 并给 Transition Factor：转变判据 = Transition Factor × 单分散球理论密堆积极限 $\pi/(3\sqrt{2})\approx3/4$；超过转变体积分数时对颗粒动量方程施加特殊处理。默认 Transition Factor **0.75**，对应转变体积分数 **0.5625**；该因子不限 0–1（如 1.2 对应 0.9），可用 DEFINE_PROPERTY UDF 按局部粒径分布给变化值。再按 Eulerian 步骤定义主相与次相。
3. Injections 对话框（Setup → Models → Discrete Phase → Injections New...）Create 或 Set...；按 DPM 初始条件设置属性；**Discrete Phase Domain** 下拉选对应离散相。
4. 能量耦合（开启能量时）：默认按式 14.499 与主相换热，部分能量经 $Q_{DPM}$ 传递，其余计入源项。多分散颗粒用默认耦合时推荐用文本命令开启增强的 Eulerian 相间交换（原文命令缺失，**OCR 待核**）。备选：**纯源项能量耦合**（全部经式 14.499 显式源项，不用 $Q_{DPM}$；对低中颗粒负荷或小颗粒可加速）；**线性化源项能量耦合**（高颗粒体积分数和/或高颗粒/流体密度比导致不稳定时助稳；仅当已开启纯源项耦合时可用，否则所有 Discrete Phase Domain 非 none 的 injection 用默认耦合，源项线性化仅作用于非 DDPM injection）。
5. 为每个 injection 定义材料物性。

**颗粒离散相（§26.5.8.1 `#L90399-#L90425`）**：Phases 标签选颗粒离散相，命名，勾 **Granular**，勾 **Volume Fraction Approaching Packing Limit** 防止颗粒在堆积极限条件下无限累积（Note：也可在 DPM 对话框 Numerics 标签启用 **Enhanced Numerics** 减少颗粒在单元中过度累积，仅对颗粒相颗粒生效，可与该体积分数选项独立使用）。Transition Factor 默认 **0.75**，判据为因子 × 最大堆积极限（用户给定）；如最大堆积极限 0.63 时转变体积分数 $0.75\times0.63=0.4725$。其余字段按颗粒次相设置。

## 完成判据与注意
注意颗粒体积分数接近连续相极限与堆积极限的阈值，以及能量耦合方式与增强数值。

## 相关
- [[FluentEulerian壁面沸腾与多分散沸腾设置流程]]
- [[FluentEulerian模型相定义与相间作用力]]
- [[Ansys Fluent User's Guide]]
