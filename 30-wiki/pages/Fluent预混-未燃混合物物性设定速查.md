---
type: concept
title: Fluent预混-未燃混合物物性设定速查
question: 预混燃烧在材料面板里给未燃混合物设哪些物性（热扩散率、层流火焰速度、临界应变率、绝热已燃温度、密度等），绝热与非绝热各自多填什么，默认值是多少？
description: 查表：未燃混合物材料需热扩散率 k/(ρcp)、层流火焰速度（常数/UDF/metghalchi-keck-law）、Zimont 临界应变率默认 1e8 s⁻¹；绝热另给 T_ad，非绝热给 H_comb 与 Y_fuel；密度选 premixed-combustion 并给 T_u、ρ_u。
aliases: [预混未燃物性, Laminar Flame Speed 材料设置, Critical Rate of Strain, Adiabatic Burnt Temperature, premixed-combustion density]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.2.3.4
    lines: "#L74378-#L74396"
related: ["[[Fluent预混燃烧-启用与求解流程]]", "[[Fluent预混-火焰速度模型常数与G方程附加选项速查]]", "[[Fluent非预混-pdf-mixture物性设定规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent预混-未燃混合物物性设定速查

> 覆盖：§20.2.3.4 Defining Physical Properties for the Unburnt Mixture（#L74378-#L74396）

## 查询对象与口径

对象：**Setup → Materials → Create/Edit...** 中域内流体材料（未燃混合物）的物性；材料类型 mixture，Density 下拉选 **premixed-combustion**。以下为必须/可选填项（依据 #L74380-#L74396）。

| 物性 / 参数 | 适用模型 | 输入方式与默认 | 说明 |
|:---|:---|:---|:---|
| Thermal Diffusivity 热扩散率 $k/(\rho c_p)$ | 全部 | 由热导率、密度、比热决定；可与手册示例对照 | 式 8.77 中热扩散率；常压标准状态值可查燃烧手册 [83] #L74380 |
| Laminar Flame Speed $U_l$（式 8.77） | 绝热与非绝热均需 | 常数、UDF、或 **metghalchi-keck-law** | 必须作为材料物性输入；也可用 UDF #L74382 |
| Critical Rate of Strain $g_{cr}$（式 8.86） | Zimont 模型、想计火焰拉伸时 | 常数或 UDF；**默认 $1\times10^8\ \mathrm{s^{-1}}$**（默认等价不计拉伸） | 计入拉伸需设低于默认的临界应变率；**CH4 贫预混典型 3000～8000 s⁻¹**；取值影响湍流火焰速度与熄火预测 #L74384-#L74386 |
| Adiabatic Burnt Temperature $T_{ad}$（式 8.97） | 仅 **绝热** | 常数或 UDF | 绝热产物温度，用于线性温度随进度变化 #L74388 |
| Heat of Combustion per unit mass of fuel $H_{comb}$（式 8.99） | 仅 **非绝热** | **只能常数** | 单位质量燃料燃烧热，用于算燃烧热损/增益并计入能量方程 #L74392 |
| Unburnt Fuel Mass Fraction $Y_{fuel}$（式 8.99） | 仅 **非绝热** | 常数或 UDF | 未燃燃料质量分数 #L74392 |
| Density：选 **premixed-combustion** | 全部 | 给 Adiabatic Unburnt Density（$\rho_u$）与 Adiabatic Unburnt Temperature（$T_u$） | 式 8.100 密度律；绝热时 $T_u$ 还用于式 8.97 计算温度 #L74394 |
| Viscosity、Specific Heat、Thermal Conductivity 及其他联用模型物性 | 全部 | 常规输入 | 未燃混合物其余物性 #L74396 |

## 选择建议与边界

- **绝热 vs 非绝热**：绝热无需 $H_{comb}$、$Y_{fuel}$，需 $T_{ad}$；非绝热相反，且 $H_{comb}$ 仅接受常数（不能 UDF），$Y_{fuel}$ 可 UDF #L74388-#L74392。两者的选择只改温度计算式（§20.2.2.2），不改流动方程 #L74330。
- **要/不要火焰拉伸**：默认 $g_{cr}=10^8$ 实际关闭拉伸；做拉伸敏感算例必须按实验选 $g_{cr}$，否则湍流火焰速度与熄火预测失真；CH4 贫预混 3000–8000 s⁻¹ 仅量级参考，非通用默认 #L74384-#L74386。
- 部分预混模型中 Laminar Flame Speed 还可用 laminar-flame-speed-computed / laminar-flame-speed-library 等，见 §20.3.2.7；本页仅覆盖 §20.2 的纯预混模型 #L74550、#L75080。
- 非绝热时 Turbulent Schmidt Number 兼作能量 Prandtl number，其值由 Species Model 统一设定，勿在 Viscous Model 重复设 #L74342。
- $U_l$、$g_{cr}$ 用 UDF 时须在 Create/Edit Materials 选对应 UDF 名；其余物性仍按未燃混合物给定 #L74382、#L74396。

## 相关

- [[Fluent预混燃烧-启用与求解流程]]
- [[Fluent预混-火焰速度模型常数与G方程附加选项速查]]
- [[Fluent非预混-pdf-mixture物性设定规则]]
- [[Fluent预混-进度变量边界与初始化]]
