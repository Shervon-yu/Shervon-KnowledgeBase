---
type: concept
title: Fluent空化模型参数与默认值速查
question: Fluent 空化模型的选项、经验常数、汽化压力与默认值分别是什么？
description: 空化机制（Schnerr-Sauer、ZGB、Singhal）的模型选项、汽化压力/饱和压力公式、气泡数密度与经验常数默认值及 TUI 高级控制。
aliases: ["空化模型参数", "Schnerr-Sauer", "Zwart-Gerber-Belamri"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.10.2.4
    lines: "#L85861-#L85965"
related: ["[[Fluent相间传质机制选型与适用限制]]", "[[Fluent蒸发冷凝模型参数速查]]", "[[Fluent多相流相间传质模型]]", "[[Ansys Fluent User's Guide]]", "[[Fluent多相流相间传质替代能量源公式与潜热]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent空化模型参数与默认值速查

> 覆盖：《Ansys Fluent User's Guide》（#L85861-#L85965）。页型：P-04 查表页。

## 查询对象与口径
查询键为空化模型、汽化压力选项、经验系数与 TUI 控制项。

## 键值表


### 空化机制（§26.2.10.2.4，`#L85861-#L85965`）

- 模型：**Schnerr-Sauer** 与 **Zwart-Gerber-Belamri**；Mixture 还可使用专家级 Singhal et al. 模型（`#L85865`、`#L85925`）。
- Schnerr-Sauer 给气泡数密度 $n_b$（Theory Guide 式 14.588），默认 **1e11** 适合多数情形；ZGB 给气泡半径、成核点体积分数、蒸发系数、凝结系数（`#L85871-#L85873`）。
- 汽化压力及温度依赖：除常数/多项式/分段线性/分段多项式/UDF 外，可选 rgp-table-sat（RGP 表）、taylor-approximation、tabular-pt-sat（按静温插值饱和压力）、tabular-ptl-sat（仅替代能量源时，含潜热）；表数据用 SI（K、Pa、J/kg）（`#L85877-#L85907`）。
- taylor-approximation（式 26.9）：$P_v=P_v(T_\infty)+C_{thermal}\frac{\rho_l(T_\infty)\rho_v(T_\infty)L(T_\infty)}{T_\infty[\rho_l(T_\infty)-\rho_v(T_\infty)]}(T-T_\infty)$，围绕自由流温度线性近似，仅在偏离足够小、可忽略高阶项时适用，可改善数值稳定性。原文 OCR 把液相密度下标排成 $\jmath$，按物理量应为 $\rho_l$（**OCR 待核**）（`#L85883-#L85889`）。
- 湍流对阈值影响：启用 Turbulence Factor 并调 Turbulent Coefficient；多空化机制时该值会覆盖所有机制的湍流系数（`#L85909`、`#L85923`）。
- 默认最小汽化压力限制 **1 Pa**；最大汽化压力限制默认为当地汽化压力的 **5 倍**（计湍流与热效应）；Schnerr-Sauer 蒸发系数默认 **1**、凝结系数默认 **0.2**（推荐）；可用 TUI `solve/set/multiphase-numerics/heat-mass-transfer/cavitation/` 下的 min-vapor-pressure、max-vapor-pressure-ratio、schnerrcond-coeff、schnerrevap-coeff 修改（`#L85911-#L85919`）。
- **压力限制法**：算可压缩物性（密度、声速）时默认把绝对压力限制在汽化压力之上；如需允许压力降到最小绝对压力以正确预测激波，用 TUI `.../cavitation/p-limitmethod` 选 local-pvap-min、global-pvap-min、pabs-min（Solution Limits 给定最小绝对压力）（`#L85929-#L85941`）。默认压力云图在低于汽化压力处被裁剪，TUI `.../cavitation/display_clipped_pressure?` 查看未裁剪值；裁剪值只用于物性计算，传质速率用未裁剪的真实压力（`#L85943-#L85951`）。
- **湍流扩散处理**：湍流流动且参与空化的相之一为主相时，自动启用广义湍流扩散（按各相湍流黏度构造扩散源，避免瞬时失稳）；三相以上默认只在主相与次相间作用，次相之间不计；Release 19.2 之前旧处理只适用两相，且会对不参与空化的非蒸汽次相施加非物理作用；高湍流黏度导致不稳时可禁用（`#L85953-#L85965`）。

## 相关
- [[Fluent相间传质机制选型与适用限制]]
- [[Fluent蒸发冷凝模型参数速查]]
- [[Fluent多相流相间传质模型]]
- [[Ansys Fluent User's Guide]]
