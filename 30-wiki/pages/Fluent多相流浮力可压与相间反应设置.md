---
type: concept
title: Fluent多相流浮力可压与相间反应设置
question: Fluent 多相流的均相流开关、Operating Density 与 Boussinesq 近似怎么选，可压缩多相流、体积力、组分输运与异相反应如何设置？
description: Fluent 多相流 §26.2.3–§26.2.9：Mixture 关闭滑移的均相流；四种 Operating Density 与 Boussinesq 适用条件；可压缩多相允许组合、总温口径、增强/替代可压缩数值；隐式体积力与 VOF 的 Operating Density；多相组分输运、异相反应与 stiff 求解器。
aliases: [Operating Density多相流, 隐式体积力, 多相组分输运, 异相反应, Implicit Body Force]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.3
    lines: "#L85373-#L85377"
  - book: Ansys Fluent User's Guide
    section: §26.2.4
    lines: "#L85379-#L85413"
  - book: Ansys Fluent User's Guide
    section: §26.2.5
    lines: "#L85415-#L85455"
  - book: Ansys Fluent User's Guide
    section: §26.2.6
    lines: "#L85457-#L85491"
  - book: Ansys Fluent User's Guide
    section: §26.2.7
    lines: "#L85493-#L85511"
  - book: Ansys Fluent User's Guide
    section: §26.2.8
    lines: "#L85513-#L85583"
  - book: Ansys Fluent User's Guide
    section: §26.2.9
    lines: "#L85585-#L85651"
related: ["[[Fluent多相流模型设置流程与体积分数格式]]", "[[Fluent多相流相间传质模型]]", "[[FluentVOF相设置与表面张力黏附]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相流浮力可压与相间反应设置

> 覆盖：《Ansys Fluent User's Guide》§26.2.3（#L85373-#L85651）。页型：P-05 选型对照页。

## 定义

本页汇总 Fluent 多相流 §26.2.3–§26.2.9 的通用物理与模型设置：均相 Mixture、浮力与 Operating Density、Boussinesq、可压缩多相流、相定义、体积力、多相组分输运和异相反应（《Ansys Fluent User's Guide》§26.2.3–§26.2.9 `#L85373-#L85651`）。

## 均相多相流（§26.2.3，`#L85373-#L85375`）

Mixture 模型默认计算次相的滑移速度；若在 Mixture Parameters 下关闭 **Slip Velocity**，则求解均相多相流——所有相以同一速度运动。

## 浮力驱动多相流（§26.2.4，`#L85379-#L85413`）

**Operating Density 方法**（Operating Conditions 对话框 Variable-Density Parameters 组，`#L85383`）：

| 方法 | 定义与适用 |
|:--|:--|
| minimum-phase-averaged（默认） | 取各相平均密度中的最小值；可压缩流时内部置零；适用于多数情况，自动满足不可压/可压流的正确静压梯度（`#L85389-#L85397`） |
| primary-phase-averaged | 取主相平均密度（`#L85391`） |
| mixture-averaged | 取全域混合物平均密度（`#L85393`） |
| user-input | 用户自定义值（`#L85395`） |

只关心压力梯度而非静压值时，可用 primary-phase-averaged 或 mixture-averaged（`#L85399`）。

**Boussinesq 近似**（`#L85405-#L85411`）：仅对"温度小幅变化导致密度小变化"有效，假定密度为常数、只增加浮力动量源；密度差对惯性项影响小而对重力项影响强，以 Richardson 数与 Rayleigh 数量化；**波浪不能使用该近似**；Operating Density 应设为 0。

## 可压缩多相流（§26.2.5，`#L85415-#L85455`）

- 允许：任意入口的多个可压缩理想气体相和/或可压缩/不可压缩液体；任意入口的单一真实气体或真实液体；单一入口的多种真实气体；多种可压缩液体（Tait 律内置模型或 UDF）（`#L85419-#L85427`）。
- 理想气体与真实气体混合物必须经**不同入口**进入；VOF 以可压缩理想气体作主相可改善稳定性（`#L85431-#L85433`）。
- 给定总压的边界（压力入口、进气扇）：所给温度对可压缩相按**总温**、对不可压缩相按静温处理（`#L85435`）；各质量流量入口须逐相给质量流量或通量（`#L85439`）；Fluent 6.1 之前建立的算例须重设质量流量入口（`#L85443`）。
- **Enhanced Compressible Flow Numerics** 默认开启：控制压力与温度在迭代间的变化率、增加矩阵对角占优，改善启动与计算稳定性；不推荐关闭，仅可临时用 TUI 关闭以诊断不稳定算例（`#L85447-#L85451`）。
- **Alternative Compressible Flow Numerics**：把入口气相不再当伪混合物，而是基于热力学基本关系（如 Maxwell 关系）迭代求静温静压，并数值或解析计算物性导数；经 TUI 开启（`#L85455`）。

## 相定义与体积力（§26.2.6–§26.2.7，`#L85457-#L85511`）

- Phases 标签：每项为 Primary-Phase 或 Secondary-Phase；Phase Setup 中输入相名（最多 **19 个字符**）并选材料；相间作用（VOF 表面张力与壁面黏附、Mixture 滑移速度、Mixture/Eulerian 曳力函数）在 Phase Interaction 标签设置（`#L85459-#L85479`）。
- **Implicit Body Force**：重力或表面张力等大体积力与压力梯度近乎平衡、对流/黏性项较小时，分离算法收敛差；隐式体积力把人脸流率修正方程增加体积力修正项，使迭代早期即得到真实压力场（`#L85495-#L85501`）。
- 操作：在 Operating Conditions 开启 Gravity 并给重力加速度；**VOF** 还应开启 Specified Operating Density 并设为最轻相密度（排除最轻相内静压累积，改善动量衡算舍入精度），任一相可压缩时 Operating Density 置 0；VOF 与 Mixture 涉及体积力时推荐开启 Implicit Body Force（`#L85503-#L85511`）。

## 多相组分输运（§26.2.8，`#L85513-#L85583`）

1. Species Model 对话框选 **Species Transport**，Reactions 下启用 **Volumetric**（`#L85529-#L85531`）。
2. 选多组分相并赋混合物材料：Phase 下拉选相 → Set... 打开 Phase Properties → Material 选该相的多组分材料；需要时在该对话框为所选相启用 **Full Multicomponent Diffusion**（Species Model 对话框中的同名总开关不用于多相）（`#L85519`、`#L85533-#L85549`）。
3. Eulerian 专属：Chemistry Solver 下拉选 **Stiff Chemistry Solver**（有限速率化学；只能用于一个混合物材料相）或 **None – Explicit Source**（不推荐用于刚性或复杂化学）（`#L85551-#L85559`）。
4. 选 Stiff Chemistry Solver 后可在 Integration Parameters 调 ODE 参数、启用 ISAT 加速（`#L85561-#L85567`）。
5. Turbulence-Chemistry Interaction：**Finite-Rate/No TCI**（只算 Arrhenius 速率，忽略湍流-化学作用）或 **Finite-Rate/Eddy-Dissipation**（湍流，取 Arrhenius 速率与混合速率中的较小者）（`#L85569-#L85577`）。
6. 点 OK 后，选定的混合物材料被复制到算例并出现在 Setup/Materials/Mixture 下（`#L85581`）。

## 异相反应（§26.2.9，`#L85585-#L85651`）

在 Phase Interaction > Heat, Mass, Reactions > **Reactions** 标签（`#L85591`）：

- Total Number of Heterogeneous Reactions 填总数（含容积、壁面、颗粒表面反应）（`#L85599`）。
- **Heterogeneous Stiff Chemistry Solver**：用于相间刚性反应，改善收敛，仅**瞬态 Eulerian** 可用。启用后采用分数步算法：先无反应源推进一个时间步，再对同一时间步逐点积分化学；刚性求解器把所有相的所有组分耦合求解；可在 Reactions 标签同时加入均相（相内）反应并由刚体求解器处理；刚性 ODE 容差用 TUI `solve → set → heterogeneous-stiff-chemistry` 设置（`#L85601-#L85603`）。
- 每个反应给 Reaction Name、ID、反应物数与生成物数，逐项选 Phase、Species 并填化学计量系数（对应 Theory Guide 式 7.20 的 $\nu'_{i,r}$、$\nu''_{i,r}$）（`#L85605-#L85613`）。
- **Reaction Rate Function**：none（不加速率）；population-balance（成核与生长的传质，无组分关联时按单向传质；存在多反应生成次相时不应使用该选项，应改用标准对话框或 UDF 并把生长速率设为各反应速率之和，保证单个速率与总传质一致；也可用 DEFINE_MASS_TRANSFER 或 DEFINE_HET_RXN_RATE 替代，但生长速率与 UDF 返回的传质速率须一致）；arrhenius-rate（给速率指数；该简单形式仅适用于脱挥发分反应，焦炭燃烧更复杂，需补充扩散速率公式）（`#L85615-#L85645`）。
- 点 Apply。Fluent 假定反应物在反应前充分混合，传热与动量传递基于此假定，可用文本命令关闭该假定（`#L85649-#L85651`）。

## 相关

- [[Fluent多相流模型设置流程与体积分数格式]]：模型启用与体积分数格式总览。
- [[Fluent多相流相间传质模型]]：空化与蒸发-冷凝。
- [[FluentVOF相设置与表面张力黏附]]：VOF 相与表面张力设置。
- [[Ansys Fluent User's Guide]]：原书来源页。
