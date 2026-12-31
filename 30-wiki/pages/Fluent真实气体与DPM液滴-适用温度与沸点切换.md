---
type: concept
title: Fluent真实气体与DPM液滴-适用温度与沸点切换
question: 启用立方 EOS 真实气体后，DPM 液滴模型在哪些温度/压力区间适用，液滴沸点与潜热如何算，蒸发与沸腾怎样切换？
description: 依据 §8.16.3.5.3，给出 T_lim=0.9Tc 液滴适用界限、Table 8.2 部分材料 Tlim、潜热 eq8.104、切换判据 P_sat>P eq8.105、超临界压力多组分饱和温度失败的 TUI 处理。
aliases: [真实气体DPM, 液滴临界温度, 蒸发沸腾切换, latent heat, Normal Boiling Point]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.16.3.5.3
    lines: "#L52290-#L52361"
related: ["[[Fluent立方状态方程真实气体-四种EOS与限制]]", "[[FluentDPM-蒸发扩散与相变物性参数速查]]", "[[FluentDPM-离散相材料类型与注射先行规则]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent真实气体与DPM液滴-适用温度与沸点切换

## 液相存在与推荐做法（§8.16.3.5.3，`#L52290-#L52360`）

- $T>T_c$ 无液相；$P>P_c$ 的物流可直接在边界给 P、T，由立方 EOS 算物性。
- $P<P_c$ 或 $P>P_c$ 且 $T<T_c$ 可为液相；要模化相变时：
  - **远离临界 $T<0.9T_c$**：DPM droplet 与 multicomponent 模型足够且推荐，液物性可视为与压力无关。
  - **近临界 $0.9T_c<T<T_c$**：液密度与比热强烈依赖 T、P；DPM 可用但**不计近临界行为**，蒸发/沸腾速率方程的适用性存疑。
  - 压力高于临界点时，推荐液滴材料 Density 用 **compressible-liquid** 方法。
- $T_{lim}=0.9T_c$ 是各液滴材料适用 DPM 模型的最高液滴温度（propdb.scm 多数材料有列，原文 Table 8.2；部分值：Argon Tc=150.86 K Tlim=135.77 K；Benzene Tc=562 K Tlim=505.80 K；Helium 5.30/4.77 K；Hydrogen 32.98/29.68 K；Methanol 512/460.80 K；Hexane 507/456.30 K；Octane 569/512.10 K；Nitrogen 126/113.40 K；Oxygen 154/138.60 K；Toluene 592/532.80 K；Water 647/582.30 K）。超临界压力 $P>P_c$ 时 DPM 仍可用，只要液滴温度低于 T_lim。

## 沸点与潜热

- 高压/变压工况下沸点不同于正常沸点，且随液滴位置处压力变化。
- 启用立方 EOS 真实气体后，**沸点由蒸气压数据直接算**：饱和蒸气压等于域压力时的温度；蒸发/沸腾潜热随液滴温度变化：$H_{lat\_T}=-\displaystyle\int_{T_p}^{T_{bp}}c_{p,g}\,dT+H_{lat}+\displaystyle\int_{T_p}^{T_{bp}}c_{p,p}\,dT$（8.104），T_bp 为正常沸点、H_lat 为正常沸点潜热、c_p,g/c_p,p 为汽/液滴相比热。
- 须在 Create/Edit Materials 的 droplet-particle 材料输入 **Normal Boiling Point (NBP)** 与 **Latent Heat at NBP**；用于算参考温度下的潜热及液滴能量平衡中的潜热。
- **重要**：真实气体模拟时 Saturation Vapor Pressure 属性的 **constant 选项被禁用**；须输入覆盖模型全压力/温度范围的饱和蒸气压数据。

## 蒸发/沸腾切换与超临界异常

- 切换判据：**$P_{sat}>P$**（8.105）时由蒸发切到沸腾；沸腾律下若 $P_{sat}<P$ 则切回蒸发。超临界压力 $P>P_c$ 时蒸气压曲线只定义到临界点，$P_{sat}>P$ 永不满足（保持蒸发律）。
- 多组分液滴在超临界压力下饱和温度算法失败，可能表示液滴已接近临界温度（前提：各组分蒸气压数据准确）；可执行 TUI `define/models/dpm/options/treat-multicomponent-saturation-temperaturefailure?`，启用后若饱和温度计算失败则把颗粒质量排入连续相。

## 边界提示

- 其他 DPM 相变参数见 [[FluentDPM-蒸发扩散与相变物性参数速查]]；材料类型前提见 [[FluentDPM-离散相材料类型与注射先行规则]]。
- 出处：[[Ansys Fluent User's Guide]] §8.16.3.5.3。
