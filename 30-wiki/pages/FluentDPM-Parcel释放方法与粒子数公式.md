---
type: concept
title: FluentDPM-Parcel释放方法与粒子数公式
question: Fluent DPM 的四种 Parcel Release Method 各怎样确定包裹内颗粒数与包裹数，standard 法的 NP 公式是什么，喷射与 DEM 推荐哪一种？
description: 依据 Fluent 2024 R2 用户指南 §24.2.2，给出 standard 法 NP=ṁ_sΔt/m_p（式 24.1，默认法）、constant-number/constant-mass/constant-diameter 三法按指定颗粒数或包裹质量或包裹直径由质量流量与粒径分布定包裹数；atomizer/file/UDF 强制 standard；
aliases: [Parcel Release Method, constant-number, constant-mass, constant-diameter, standard parcel release, NP formula]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L77918-#L77958"
related: ["[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[FluentDPM-二维parcel直径与堆积因子]]", "[[FluentDPM-追踪参数-最大步数与步长因子默认值]]", "[[FluentDPM-DEM碰撞模型-设置与限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-Parcel释放方法与粒子数公式

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 四种释放方法

Parcel Release Method 决定 Fluent 如何创建 parcel，在 Set Injection Properties 对话框的 Parcel 页指定（§24.2.2，`#L77918`、`#L77958`）：

| 方法 | 含义 |
|:--|:--|
| **standard（默认）** | 每个时间步每条注射流注入一个 parcel；parcel 内的颗粒数 $NP$ 按式 24.1 确定 |
| **constant-number** | 注入用户指定"每 parcel 颗粒数"的 parcel；包裹数由满足给定质量流量与粒径分布决定 |
| **constant-mass** | 注入用户指定"parcel 质量"的包裹；包裹数由满足质量流量与粒径分布决定 |
| **constant-diameter** | 注入用户指定"parcel 直径"的包裹；包裹数由满足质量流量与粒径分布决定 |

（`#L77920-#L77950`。）

## standard 法的颗粒数公式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $N_{P}=\dot{m}_{s}\dfrac{\Delta t}{m_{p}}$ | （24.1） |
| **文字式** | $\text{单包裹颗粒数}=\text{颗粒流质量流量}_{\text{【kg/s】}}\times\dfrac{\text{时间步长}_{\text{【s】}}}{\text{单颗粒质量}_{\text{【kg】}}}$ |  |

式中 $NP$ 为 parcel 内颗粒数，$\dot{m}_{s}$ 为颗粒流质量流量，$\Delta t$ 为时间步长，$m_{p}$ 为单颗粒质量（`#L77922-#L77936`）。

## 单点断言：不可选法与推荐

- **强制 standard**：对 atomizer 注射、file 注射、或使用 `DEFINE_DPM_INJECTION_INIT` UDF 的注射，Fluent 求解器自动用默认 standard 法，其他 parcel 释放方法不可用（`#L77952`）。
- **喷雾与粒径分布**：一般推荐 **constant-number**（`#L77954`）。
- **DEM 模拟**：可用 **constant-diameter 或 constant-mass**，确保 parcel 直径不超过计算网格中最小单元尺寸（`#L77954`）。
- **数值影响**：constant-number、constant-mass、constant-diameter 指定值越小 → 注入包裹越多、DPM 相离散越细，可利于精度与稳定性但增加计算成本（`#L77956`）。

## 相关

- [[FluentDPM-二维parcel直径与堆积因子]]：2D 下 parcel 直径反推与 2/3 堆积因子。
- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：parcel 代表质量份额的含义。
- [[FluentDPM-DEM碰撞模型-设置与限制]]：DEM 对 parcel 直径的要求。
