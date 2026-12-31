---
type: concept
title: FluentTWM叶片颤振-相位角与气动阻尼功符号判据
question: Fluent 行波法（TWM）分析叶片颤振时，叶间相位角如何由节径数和叶片数确定，单周期气动功的符号怎样判定气动阻尼是稳定还是被激励？
description: §14.4.2：TWM 规定所有叶片按固有频率振动，相邻叶片相位差为 IBPA=2π·ND/N_BL；ND=0 同相，偶数叶片 ND≤N_BL/2，奇数叶片 ND≤(N_BL−1)/2。单周期功 W_cycle 为正表示振动被阻尼，为负表示未阻尼/被激励。
aliases: [Travelling Wave Method, TWM, 行波法, IBPA, 气动阻尼功, Aerodynamic Damping]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.4（整节）
    lines: "#L58960-#L59708"
  - book: Ansys Fluent User's Guide
    section: §14.4.2 Traveling Wave Method (TWM)
    lines: "#L59362-#L59538"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent叶片颤振-模态读取与动态网格设置流程]]", "[[FluentICM叶片颤振-实模态与奇数叶片限制]]", "[[Fluent叶片颤振后处理-积分时间步与壁面功密度]]"]
supersedes: []
updated: 2026-12-31
---

# FluentTWM叶片颤振-相位角与气动阻尼功符号判据

## 定义

TWM 对所有叶片给定网格位移，假定叶片以固有频率振动，相邻叶片有相位差 IBPA；相位沿叶片依次滞后或超前，形成行波（§14.4.2 #L59362-#L59364）。

- **Forward Traveling Wave（FTW）**：波沿机器旋转方向传播。
- **Backward Traveling Wave（BTW）**：波沿机器旋转反方向传播（#L59368）。

## 叶间相位角（IBPA）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $IBPA=\dfrac{2\pi\,ND}{N_{BL}}$ | （14.4-1） |
| **文字式** | $\text{叶间相位角}=\dfrac{2\pi\times\text{节径数}}{\text{全圈叶片数}}$ |  |

解释：$N_{BL}$ 为 rotor-disc 组件叶片数，$ND$ 为节径数。ND=0 时所有叶片同相，IBPA=0；其他 ND 时相邻叶片相位差为有限值（#L59370-#L59372）。取值范围：偶数叶片 $0\le ND\le N_{BL}/2$；奇数叶片 $0\le ND\le (N_{BL}-1)/2$（#L59374）。安装 splitter blades 时，计算节径幅值所用叶片节距应从一片主叶片量到下一片主叶片（#L59452）。

## 单周期气动功与稳定性判据

|  |  |  |
|:---|:---:|---:|
| **符号式** | $W_{\text{cycle}}=\int_{t_0}^{t_0+T}\int_A p\,\vec v\cdot\hat n\,dA\,dt$ | （14.4-2） |
| **文字式** | $\text{单周期功}=\int\limits_{t_0}^{t_0+\text{周期}}\int\limits_{\text{叶面面积}}\text{流体压力}\times\text{叶片振动速度}\cdot\text{面单位法向量}\,d\text{面积}\,d\text{时间}$ |  |

符号解释：$T=2\pi/\omega$ 是一个振动周期，$t_0$ 为周期起始时刻，$\omega=2\pi/T$ 为圆频率；$p$ 为流体压力；$\vec v$ 为规定振动位移引起的叶片速度；$A$ 为叶片表面积；$\hat n$ 为单位面法向量（#L59376-#L59394）。

**判据**：$W_{\text{cycle}}>0$ 表示该 ND 与振动频率组合下振动被阻尼（稳定）；$W_{\text{cycle}}<0$ 表示未被阻尼/被激励（#L59396-#L59398）。TWM/Energy 方法通常对每个可能 ND 需分别做 FTW 与 BTW 两次模拟（#L59400）。

## TWM 的三种建模配置

| 配置 | 优点 | 代价/条件 |
|---|---|---|
| 整圈 full-wheel，包含全部叶片 | 一个 setup 覆盖全部 ND | 网格规模大、计算成本高 |
| 指定 ND 的 periodic sector | 比整圈经济 | 覆盖全 ND 需多套配置；奇数叶片排不一定存在有效周期扇区 |
| 单通道 + Fourier-based phase-lag 边界 | 一个 setup 覆盖全 ND，成本远低于前两者 | 需额外 phase-lag 设置，见 §14.5 |

（#L59406-#L59412）

## TWM 专属设置（§14.4.2.1 #L59414-#L59454）

- Periodic Displacement Group 选 **Travelling Wave Method** 并启用 **Aerodynamic Damping**；Wave Direction 选 Forward 或 Backward（#L59420-#L59432）。
- **实模态（real-only mode shapes）**：必须提供 IBPA 信息。Nodal Diameter 字段右侧显示对应 IBPA，等于叶片节距 × 节径数；叶片节距由涡轮机械描述中的叶片数确定（#L59434-#L59440）。
- **复模态（complex mode shapes）**：由 cyclic symmetry 生成的轮廓已含相移，IBPA 已嵌入 profile，Nodal Diameter 字段变为不可编辑的 **From Profile**；要模拟其他 ND 必须获得与该 ND 对应的新模态轮廓（#L59442-#L59446）。
- 依据 ND 与全圈叶片数组合，可能允许用周期扇区代替整圈（#L59450）。

## 适用范围与边界

- 本页讲 TWM 的物理判据与设置；TWM 后处理报告、积分步数、壁面功密度/功率密度见 [[Fluent叶片颤振后处理-积分时间步与壁面功密度]]。
- 只根据 $W_{\text{cycle}}$ 的符号判定该 ND/频率组合是否受激励；手册未在本节给出统一的阻尼正阈值。
- 模态轮廓读取、Run Calculation 与 Dynamic Mesh 细节见 [[Fluent叶片颤振-模态读取与动态网格设置流程]]。

## 相关

- [[Fluent叶片颤振-模态读取与动态网格设置流程]]
- [[FluentICM叶片颤振-实模态与奇数叶片限制]]
- [[Fluent叶片颤振后处理-积分时间步与壁面功密度]]
- [[Ansys Fluent User's Guide]]
