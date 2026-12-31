---
type: concept
title: FluentSRS时间步-CFL小于1的建议判据
question: Fluent 做 SRS 时时间步长应怎样选取，CFL<1 是求解器稳定性极限还是建议值？
description: 用户指南 §15.2.4.1：SRS 应选使 CFL=UΔt/Δx<1 的时间步，但这不是数值稳定性极限，求解器可承受更大 CFL；该建议针对均匀各向同性网格的主 SRS 区，不应被少量细网格或高速区拖小，时间导数用二阶隐式。
aliases: [CFL number, Courant number, SRS time step size, 时间步长, 库朗数, CFL<1]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.2.4.1
    lines: "#L61813-#L61821"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSRS空间离散选型-CD与BCD]]", "[[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]", "[[FluentLES统计稳态模拟流程-初始化到统计采样]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSRS时间步-CFL小于1的建议判据

> 覆盖：《Ansys Fluent User's Guide》§15.2.4.1（#L61813-#L61821）

## 定义

SRS 要在时间上解析湍流结构，时间分辨率主要由所选时间步长决定（§15.2.4.1 `#L61815`）。指南给出的建议是：选取时间步长使 Courant–Friedrichs–Levy 数满足式（15.3）（`#L61817`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $CFL=\dfrac{U\Delta t}{\Delta x}<1$ | （15.2-1） |
| **文字式** | $\text{CFL数}=\dfrac{\text{速度}_{\text{【m/s】}}\times\text{时间步长}_{\text{【s】}}}{\text{网格尺寸}_{\text{【m】}}}<1$ |  |

式中：$U$ 为特征速度（m/s），$\Delta t$ 为时间步长（s），$\Delta x$ 为网格尺寸（m）；CFL 为无量纲数。Fluent 求解器会自动计算 CFL 数，可先用初始 RANS 模拟检查其量级（`#L61819`）。

## 判据 / 适用条件

- **不是数值稳定性极限**：求解器能够承受远大于 1 的 CFL 数（`#L61819`）。CFL<1 是获得良好 SRS 时间解析精度的推荐起始值，而不是“超过就发散”的硬限制。
- **适用范围是主 SRS 区 + 均匀各向同性网格**：复杂应用中总会有少量细网格区或高速区，**不应**因这些局部区域把全场时间步压得很小；建议的 CFL≈1 应施加在主 SRS 区域并与均匀各向同性网格配合（`#L61819`）。
- **按应用调优**：建议对每类应用变化时间步长并探索最优值，可显著节省计算成本（`#L61819`）。
- **时间导数离散**：应使用二阶隐式（Second Order Implicit）（`#L61821`）。
- **初始化**：一般建议从已合理收敛的 RANS 解初始化再进入 SRS（§15.2.4 `#L61811`）；LES 的具体初始化/统计流程见 [[FluentLES统计稳态模拟流程-初始化到统计采样]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.2.4.1 原文。
- [[FluentSRS空间离散选型-CD与BCD]]：空间离散如何影响数值耗散。
- [[FluentLES与SRS网格-壁面解析与WMLES分辨率建议]]：CFL 建议所依赖的各向同性网格。
- [[FluentLES统计稳态模拟流程-初始化到统计采样]]：时间步/统计采样落地步骤。
