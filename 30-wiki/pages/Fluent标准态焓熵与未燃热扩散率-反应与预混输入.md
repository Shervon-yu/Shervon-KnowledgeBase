---
type: concept
title: Fluent标准态焓熵与未燃热扩散率-反应与预混输入
question: 哪些反应模型要求标准态焓或标准态熵，混合物焓/熵如何计算，未燃热扩散率在预混燃烧中如何给值？
description: 依据 §8.10–§8.12，给出有限速率/涡耗散模型必需的标准态生成焓 h_j^0 与混合物焓 eq8.72、可逆反应必需的标准态熵 s_j^0 与 eq8.73、预混未燃热扩散率 α=k/(ρc_p)。
aliases: [标准态焓, 标准生成焓, 标准态熵, 未燃热扩散率, heat of formation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.10
    lines: "#L51614-#L51625"
  - book: Ansys Fluent User's Guide
    section: §8.11
    lines: "#L51626-#L51635"
  - book: Ansys Fluent User's Guide
    section: §8.12
    lines: "#L51636-#L51639"
related: ["[[Fluent比热容-定义方式与混合物混合律]]", "[[Fluent立方状态方程真实气体-四种EOS与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent标准态焓熵与未燃热扩散率-反应与预混输入

| 输入项 | 何时必需 | 混合物公式 | 单位与入口 |
|---|---|---|---|
| 标准态焓（标准生成焓/生成热）$h_j^0$（§8.10，`#L51614-#L51625`） | 用 finite-rate 或 eddy dissipation 模型解反应流时，每个组分 j | $H=\sum_j Y_j\left[\dfrac{h_j^0}{M_j}+\displaystyle\int_{T_{ref,j}}^{T}c_{p,j}\,dT\right]$（8.72） | 每物种在 Create/Edit Materials 设 **Standard State Enthalpy** 与 **Reference Temperature**；输入单位 SI **J/(kg·mol)**（原文 J/kg mol，即 J/kmol 量级）、英制 Btu/(lb_m mol)；$M_j$ 为第 j 组分分子量（kg/kmol），$T_{ref,j}$ 为 $h_j^0$ 定义参考温度 |
| 标准态熵 $s_j^0$（§8.11，`#L51626-#L51635`） | finite-rate 模型且含**可逆反应**时，每个组分 j | $S=\sum_j Y_j\left[\dfrac{S_j^0}{M_j}+\displaystyle\int_{T}^{T_{ref,j}}\dfrac{c_{p,j}}{T}\,dT\right]$（8.73） | 每物种在 Create/Edit Materials 设 **Standard State Entropy** 与 **Reference Temperature**；单位 SI **J/(kmol·K)**、英制 Btu/(lb_m mol·°R) |
| 未燃热扩散率（§8.12，`#L51636-#L51639`） | 预混燃烧（Modeling Premixed Combustion）时，计算域内流体材料应赋**未燃混合物**的物性，含热扩散率 α（原文指向式 8.77 的 Theory Guide 式） | $\alpha=k/(\rho c_p)$ | 标准状态值查燃烧手册，非标准状态须用带详细化学的第三方一维燃烧程序计算；在 Create/Edit Materials 设 **Unburnt Thermal Diffusivity** |

## 边界提示

- 动能理论算得的 Cp（[[Fluent动能理论物性-所需LJ参数与自由度速查]]）与温变 Cp（[[Fluent比热容-定义方式与混合物混合律]]）会影响上式积分项。
- 出处：[[Ansys Fluent User's Guide]] §8.10–§8.12。
