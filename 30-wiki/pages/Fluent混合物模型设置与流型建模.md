---
type: concept
title: Fluent混合物模型设置与流型建模
question: Fluent Mixture 模型如何定义非颗粒/颗粒次相，颗粒物性、IAC、滑移速度与曳力参数有哪些？
description: Mixture 相定义：非颗粒与颗粒次相的 Granular 参数默认值、IAC 输运方程及核模型、滑移速度与曳力选项、表面张力（Mixture 不支持 Jump Adhesion）及漂移力注意事项。
aliases: ["Mixture相定义", "Mixture颗粒物性", "Mixture IAC"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.4
    lines: "#L88272-#L89143"
related: ["[[FluentMixture流型建模、空化与沸腾参数速查]]", "[[Fluent多相流模型设置流程与体积分数格式]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent混合物模型设置与流型建模

> 覆盖：《Ansys Fluent User's Guide》§26.4（#L88272-#L89143）。页型：P-04 查表页。

## 查询对象与口径
查询键为 Mixture 相定义、颗粒物性、IAC、滑移速度、曳力与漂移力设置项及默认值。

## 键值表


### 定义

Mixture 模型在 §26.2.1.2 启用后，用 §26.4 完成相定义与模型参数设置：非颗粒次相只需材料与直径；颗粒次相需启用 Granular 并给颗粒流变参数；界面面积浓度可用输运方程或代数式；滑移速度与曳力在 Phase Interaction 中选；另有面向多流型混合的 Flow Regime Modeling，以及 Mixture 专属的 Singhal 空化与半机理沸腾模型（《Ansys Fluent User's Guide》§26.4 `#L88272-#L89143`）。

### 相定义（§26.4.1，`#L88288-#L88575`）

**非颗粒次相（液体或蒸汽，§26.4.1.2 `#L88296`）**：Phases 标签选 phase-2 → Phase Setup 给 Name → Phase Material 选材料 → 设置物性（若次相为颗粒相须从 fluid materials 类别创建；颗粒相只使用 Density，其他物性可忽略）→ 给 Diameter（气泡/液滴/颗粒直径 $d_p$，Theory Guide 式 14.166，可为常数或 UDF；未启用滑移速度时该输入仅作特征长度）→ Apply。

**颗粒次相（§26.4.1.3 `#L88318`）**：选相、命名、选材料、设物性（只需密度，颗粒流全部物性均可用 UDF）→ 勾选 **Granular** → 给 Diameter → 在 Granular Properties 组逐项设置 → Apply：

- **Granular Viscosity**：constant；syamlal-obrien 或 gidaspow（用式 14.141/14.142 算动力部分并按式 14.140 算碰撞部分）；用户 UDF 须同时返回动力与碰撞部分（式 14.139）。
- **Frictional Pressure**：none、johnson-et-al（式 14.371）、syamlal-obrien（式 14.268）、based-ktgf。
- **Frictional Modulus** $G=\partial P_{friction}/\partial\alpha_{friction}$（式 26.17），须 $G\ge0$，可用 derived 或 UDF。
- **Friction Packing Limit**：默认 **0.61**，摩擦机制占优的体积分数阈值。
- **Granular Temperature**：代数、常数或 UDF。
- **Solids Pressure**：lun-et-al、syamlal-obrien、ma-ahmadi 或 UDF。
- **Radial Distribution**：lun-et-al、syamlal-obrien、ma-ahmadi、arastoopour 或 UDF。
- **Elasticity Modulus** $G=\partial P_s/\partial\alpha_s$（式 26.18），$G\ge0$，derived 或 UDF。
- **Packing Limit**：默认 **0.63**（单分散球堆积极限），多分散颗粒可调高。

**界面面积浓度 IAC（§26.4.1.4–§26.4.1.5，`#L88402-#L88533`）**

- 求解输运方程：选相 → 命名 → 选材料 → 设物性 → 勾 **Interfacial Area Concentration**（须关闭 Granular 才可见）→ Diameter 推荐 **sauter-mean**（考虑 IAC 对相间质量、动量、传热的影响）→ 在 Interfacial Area Concentration Properties 中设 Min/Max Diameter、Coalescence Kernel 与 Breakage Kernel（均可选 none、constant、hibiki-ishii、ishii-kim、yao-morel、UDF）、Nucleation Rate（constant/UDF）、Surface Tension（hibiki-ishii 或 ishii-kim）、Critical Weber Number（选 ishii-kim 或 yao-morel 破碎核时必给）、Dissipation Function（constant、wu-ishii-kim、fluent-ke、UDF）→ Apply。三模型的参数由 TUI `/define/phases/iac-expert/` 下对应命令设（Table 26.12：Hibiki-Ishii 系数 $\Gamma_c,K_c,\Gamma_b,K_b,\alpha_{max}$；Ishii-Kim 系数 $C_{rc},C_{we},C,C_{ti},\alpha_{max}$；Yao-Morel 系数 $K_{c1},K_{c3},K_{b1},\alpha_{max}$）。选 wu-ishii-kim 耗散率（式 26.19：$\varepsilon=f_{TW}\frac{1}{2D_h}v_m^3$，$f_{TW}=0.316/[(1-\alpha)Re_m]^{0.25}$，$Re_m=\rho_m v_m D_h/\mu_m$）时须给 Hydraulic Diameter。
- **Note**：稳态问题中 IAC 方程的 UARF 首选 **1.0**（沸腾模型已对 IAC 方程用局部伪时间步隐式松弛）；仅严重收敛问题时设小于 1。局部伪时间步由 `define/phases/iac-expert/iac-pseudotime-step` 设，取值小于 1。
- 不求解 IAC 方程时改用**代数界面面积**：Phase Interaction > Interfacial Area 标签，可选 ia-symmetric（计主相与次相体积分数）、ia-particle（只计次相体积分数）、ia-gradient（计两相界面处体积分数梯度）、ia-hybrid（仅 Flow Regime Modeling 用）、user-defined，另有 Gradient-Symmetric（TUI `solve/set/multiphase-numerics/heat-mass-transfer/area-density/ia-gradsym?`）。

**滑移速度、曳力、表面张力（§26.4.1.6–§26.4.1.8，`#L88534-#L88575`）**

- Drag Coefficient：Mixture 启用滑移速度时在 Phase Interaction > Forces 的 Drag Coefficient 组为每对相选曳力系数（是 Eulerian 章曳力列表的子集）；流型建模时可用 drag-hybrid；理论见 Theory Guide 相对滑移与漂移速度。
- Slip Velocity：在 Phase Interaction > Forces 的 Slip Velocity 组为每个次相选滑移函数：**manninen-et-al**（默认，代数滑移法）、**none**（与主相同速、无滑移）、user-defined；系数均以主相为参照。
- 表面张力与壁面黏附设置同 VOF 章；**Note**：表面张力选项推荐用于 sharp/dispersed 界面类型；**Mixture 不支持 Jump Adhesion**。

### 漂移力（§26.4.2，`#L88576-#L88579`）

存在滑移速度且使用湍流模型时，可在 Viscous Model 对话框启用 **Mixture Drift Force**，把滑移速度对动量与湍流方程的影响（含湍流弥散，式 14.135）计入。它明显拖慢收敛：建议先不算这些源项求解，再开启后继续计算；多数情况可忽略。

## 相关
- [[FluentMixture流型建模、空化与沸腾参数速查]]
- [[Fluent多相流模型设置流程与体积分数格式]]
- [[Ansys Fluent User's Guide]]
