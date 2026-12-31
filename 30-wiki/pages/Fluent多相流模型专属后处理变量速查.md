---
type: concept
title: Fluent多相流模型专属后处理变量速查
question: Fluent 各多相模型（VOF、Mixture、Eulerian、组分输运、DDPM、湿蒸汽）有哪些专属后处理场变量？
description: 多相模型专属场变量速查：VOF/Mixture/Eulerian 体积分数与相变量、Mixture 与 Eulerian 特有量、Multiphase Species Transport、Wet Steam 14 个变量、DDPM 变量及 DDPM 非稳态统计；含 retain-temporary-solver-mem 限制。
aliases: ["多相流后处理变量", "湿蒸汽后处理变量", "DDPM统计变量"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.10.1
    lines: "#L93148-#L93365"
related: ["[[Fluent多相流后处理与算例检查]]", "[[Fluent多相流矢量通量壁面力与流量报告速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相流模型专属后处理变量速查

> 覆盖：《Ansys Fluent User's Guide》（#L93148-#L93365）。页型：P-04 查表页。

## 查询对象与口径
查询键为多相模型/子模型与对应场变量名、含义及可用性限制。

## 键值表


### 模型专属场变量（§26.10.1 `#L93148-#L93365`）

三种通用多相模型各有附加场函数；多数单相场函数对混合物或各相可用（取决于模型与选项）。统计数据集（Zone-Specific Sampling）名称含相名，如 `Unsteady Statistics...` 选 `Mean-volume-fraction-co2-dataset`。

| 模型 | 专属变量（类别）与可用性 |
|---|---|
| **VOF** | Volume fraction（Phases...，每相可用）；非相专属变量（Pressure、Velocity、Turbulence 等）代表混合物量；热力学量仅开启能量方程时可用 |
| **Mixture** | Diameter（Properties...）、Volume fraction（Phases...）、Interfacial Area Concentration（同名类），均**仅次相**可用；非相专属变量为混合物量 |
| **Eulerian** | Diameter（Properties...，仅次相）；Granular Conductivity、Granular Pressure、Granular Temperature（各自同名类，仅颗粒相）；Volume fraction、Interfacial Area Concentration（仅次相）；湍流量可用性取决于多相湍流模型；热力学量逐相可用，仅能量开启时；高级选项 `solve → set → advanced → retain-temporary-solver-mem` 可暴露 Phases 类的混合物相变量（Phase ID 等，可画多相自由面相 ID 云图）；该命令与串/并行 automatic adaption 不兼容；**仅画 cell values、勿勾 Node Values**，否则界面处相 ID 错误 |
| **Multiphase Species Transport** | Mass Fraction、Mole Fraction、Molar Concentration、Lam. Diff Coeff、Eff. Diff. Coeff.、Enthalpy of species-n（Species...）；Relative Humidity（Species...）；Turbulent Rate of Reaction-n、Rate of Reaction（Reactions...）；Mass Transfer Rate n（Phase Interaction...，每个已定义传质机制）；Saturation Vapor Pressure n（Phase Interaction...，每个空化传质机制）；Mass Concentration of species-n (Phase Level)/(Mixture Level)（Species...，所有含组分的相）；热力学量仅能量开启时 |
| **Wet Steam**（Wet Steam...） | Liquid Mass Fraction、Liquid Mass Generation Rate、Log10 (Droplets Per Unit Volume)、Log10 (Droplets Nucleation Rate)、Steam Density (Gas-Phase)、Liquid Density (Liquid-Phase)、Mixture Density、Saturation Ratio、Saturation Pressure、Saturation Temperature、Subcooled Vapor Temperature、Droplet Surface Tension、Droplet Critical Radius (microns)、Droplet Average Radius (microns)、Droplet Growth Rate (microns/s) |
| **DDPM** | 保留 DPM 与 Eulerian 多相后处理；可按相显示离散相速度矢量（Phase 选 discrete phase）；瞬态 DDPM 且含 Unsteady Statistics... 类：Mean Velocity、Mean Volume Fraction、Mean Phase Diameter、RMSE Velocity、RMSE Volume Fraction、RMSE Phase Diameter；须在 Run Calculation 勾 Data Sampling for Time Statistics 且已计算 |

**相组分质量**：体积分总在混合物层级按整单元体积计算，因此用 **Mass Concentration of species-n (Mixture Level)** 的 Volume Integral 求相中组分质量，单位 kg：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $m_{n,p}=\rho_{p}\,y_{n,p}\,\alpha_{p}\,V$ | （26.10-1） |
| **文字式** | $\text{组分}n\text{在相}p\text{中的质量}=\text{相}p\text{密度}_{\text{【kg/m³】}}\times\text{组分}n\text{在相}p\text{中的质量分数}\times\text{相}p\text{体积分数}\times\text{单元体积}_{\text{【m³】}}$ |  |

其中 $\rho_p$ 为相密度、$y_{n,p}$ 为相内组分质量分数、$\alpha_p$ 为相体积分数、$V$ 为单元体积（原文对 $V$ 的说明 OCR 缺失，按量纲补注，**OCR 待核**）。

## 相关
- [[Fluent多相流后处理与算例检查]]
- [[Fluent多相流矢量通量壁面力与流量报告速查]]
- [[Ansys Fluent User's Guide]]
