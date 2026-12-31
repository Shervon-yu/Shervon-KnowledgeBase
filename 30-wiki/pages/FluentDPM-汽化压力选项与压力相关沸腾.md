---
type: concept
title: FluentDPM-汽化压力选项与压力相关沸腾
question: Fluent DPM 的汽化率默认用绝对压还是操作压，Pressure Dependent Boiling 怎样改变汽化(Law 2)与沸腾(Law 3)的切换条件，超临界压力下 allow-supercritical-pressure-vaporization? 应取什么？
description: 依据 Fluent 2024 R2 用户指南 §24.2.5，给出汽化默认用绝对压且推荐、不可压大压差可用恒定操作压；Pressure Dependent Boiling 使切换条件由温度达沸点改为 P_sat>P 且 P_sat<P 时切回，自动启用温度相关潜热，对多组分无效、与实气体模型不并用；
aliases: [use-absolute-pressure-for-vaporization, Pressure Dependent Boiling, allow-supercritical-pressure-vaporization, Law 2 Law 3 switching, 压力相关沸腾]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78396-#L78442"
related: ["[[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[Ansys Fluent User's Guide]]", "[[Fluent多相流模型设置流程与体积分数格式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-汽化压力选项与压力相关沸腾

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 汽化压：绝对压 vs 操作压

`define/models/dpm/options/use-absolute-pressure-for-vaporization?` 选择汽化率计算用**绝对压**还是 Operating Conditions 里的恒定 **Operating Pressure**；**默认且推荐使用绝对压**；仅在不可压流且液滴注射区压差很大的情形，选恒定操作压可能稳定求解（§24.2.5.6，`#L78396-#L78404`）。

## Pressure Dependent Boiling 的切换条件

- **默认**：当颗粒温度达到液滴材料定义的沸点时，由汽化（Law 2）切到沸腾（Law 3）（式 12.99）（`#L78408-#L78412`）。
- **启用 Pressure Dependent Boiling 后**：切换条件改为 **$P_{sat}>P$**（$P_{sat}$ 为该液滴温度下饱和蒸气压，$P$ 为域压）；若处于沸腾律时 $P_{sat}<P$，则切回汽化律；启用后**必须输入覆盖模型完整压力/温度范围的饱和蒸气压数据**（`#L78412`）。
- 启用该选项时**自动应用 Temperature Dependent Latent Heat 模型**（`#L78416`）。
- **对多组分颗粒无影响**：多组分由组分饱和蒸气压决定汽化→沸腾切换；若饱和温度计算失败（可能表明多组分液滴接近临界温度），可用 `define/models/dpm/options/treat-multicomponent-saturation-temperaturefailure?` 使饱和温度计算失败时把颗粒质量倾倒入连续相（`#L78418-#L78426`）。
- **实气体模型**：Pressure Dependent Boiling 选项不可选，因为压力依赖性始终生效（`#L78428`）。

## 超临界压力条件

- 当 $P>P_c$ 时，由饱和蒸气压曲线定义、以 $P=P_{sat}$ 定义的沸点 $T_b$ 无法确定；在 $T<T_c$ 的液滴温度下汽化模型可用，而汽化→沸腾切换永不满足；故超临界压力下必须输入直到临界点 $T_c$ 的全压力/温度范围饱和蒸气压数据（`#L78430`）。
- `/define/models/dpm/options/allow-supercritical-pressure-vaporization?` 可在沸点未能由蒸气压数据算出时仍强制汽化→沸腾切换；**若模型压力超临界（$P>P_c$），必须保留默认 yes**；当 $P<P_c$ 且沸点计算失败时，若该选项为 no 则用液滴材料定义的正常沸点 $T_b$ 作切换条件（`#L78432-#L78440`）。

## 相关

- [[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]：温度相关潜热等物理选项。
- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：液滴汽化/沸腾能力范围。
- [[Ansys Fluent User's Guide]]：本书 sources 页。
