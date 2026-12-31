---
type: concept
title: Fluent群体平衡模型PBM-方法选择与现象核设置
question: Fluent PBM 的数值方法（Discrete/SMM/QMOM/DQMOM）有哪些参数与限制，成核、生长、聚合、破碎核和 DQMOM 初值文件格式是什么？
description: PBM 数值方法对照表（Discrete、Inhomogeneous Discrete、SMM、QMOM、DQMOM）参数与限制；成核/生长/聚合/破碎核模型、因子与 PDF 类型、体积分数截断与 Include Expansion；DQMOM 初值文件（Overall Moments/PDF/CDF）格式。
aliases: ["PBM数值方法", "PBM现象核", "DQMOM初值文件", "Population Balance"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.6
    lines: "#L90951-#L92082"
related: ["[[FluentPBM启用、边界源项与相间传质设置流程]]", "[[Fluent群体平衡模型PBM-后处理与UDF]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent群体平衡模型PBM-方法选择与现象核设置

> 覆盖：《Ansys Fluent User's Guide》§26.6（#L90951-#L92082）。页型：P-04 查表页。

## 查询对象与口径
查询键为数值方法、现象核模型、参数默认值及 DQMOM 初值文件写法。

## 键值表


### 定义

群体平衡模型（PBM）用于在 mixture 或 Eulerian 多相模型中追踪次相粒径分布演化；仅可与这两种多相模型同用，求解时**强烈推荐双精度**（《Ansys Fluent User's Guide》§26.6 `#L90951-#L90969`）。设置分两步：先选数值方法与现象核，再配边界条件、初始化并求解（§26.6.1 `#L90967-#L91333`）；求解策略与后处理见 [[Fluent群体平衡模型PBM-后处理与UDF]]]。

### 数值方法及参数（§26.6.1.1 `#L91011-#L91085`）

| 方法 | 关键参数与限制 |
|---|---|
| **Discrete** | 粒子体积系数 $K_v$（默认值 OCR 缺失，**OCR 待核**）；Definition 可选 Geometric Ratio（需 Ratio Exponent）或 File（点 Load File... 读入 bin 尺寸文件：每行一个直径，由小到大；可超出对话框选项）；Bins 为粒径箱数，**最多 50**；Ratio Exponent 用于生长项体积坐标离散；Min Diameter 给出最小 bin $L_0\equiv(V_0/K_v)^{1/3}$；Max Diameter 由程序内部计算；Geometric Ratio 时可点 Print Bins 在控制台按从大到小列出 bin 尺寸 |
| **Inhomogeneous Discrete** | 参数同 Discrete，另填 Active Secondary Phases 总数；Load File... 读 bin 时须带相名，格式如 `(("air-1" (0.1 0.2 0.3)))` |
| **Standard Moment（SMM）** | 只填 Moments 数 |
| **Quadrature Moment（QMOM）** | moments 数只能取 4、6 或 8 |
| **DQMOM** | 选 DQMOM Phases；参数 Max Size、Min Size、Reference Length（参考粒径，通常取颗粒群平均尺寸即可）、Min VOF（颗粒相总体积分数低于此值时该单元不计算破碎/聚并源项）、Max VOF Change/Time Step（每时间步 DQMOM 相 VOF 最大变化百分比，用于平滑收敛）；可用 Generate DQMOM Values 从文件生成初值（见下）。**限制**：仅四相体系（其中三个次相直接参与 DQMOM 计算）；破碎与聚并须**非稳态**；建议初始场明确且 abscissas 互异；仅生长、破碎、聚合三种现象，**不含成核** |

**Size Calculator**（点按钮打开，见 §26.6.1.7）可估算气泡/液滴尺寸上下限（`#L91087`）。

### 现象与核（§26.6.1.1 `#L91091-#L91315`）

- **Nucleation Rate**：成核速率（$\mathrm{/m^3\text{-}s}$），constant 或 user-defined；**Inhomogeneous Discrete 不可用**。
- **Growth Rate**：生长速率（m/s），constant 或 user-defined；**Inhomogeneous Discrete 不可用**。
- **Aggregation Kernel**：聚合率 + Aggregation Factor $F_A$（式 14.737，用于标定核）。Rate 可选 constant、liao-aggregation-model、luo-model、free-molecular-model、turbulent-model、prince-blanch-model、user-defined。
  - **liao-aggregation-model**（模态对话框，须立即处理）：Surface Tension；Packing Limit $\alpha_{g,max}$（式 14.764）；Coalescence Efficiency Coefficient $\lambda_{eff}$（式 14.771）；Hamaker Constant $A_H$（式 14.776）；Initial/Final Film Thickness；Buoyancy Coalescence Coefficient $C_{buoy}$（式 14.771）；Turbulence Coalescence Coefficient $C_{turb}$（式 14.770）；Eddy Coalescence Coefficient $C_{eddy}$（式 14.778）；Shear Coalescence Coefficient $C_{shear}$（式 14.777）；Wake Coalescence Coefficient $C_{wake}$（式 14.780）。
  - **luo-model**：弹框填 Surface Tension；**free-molecular-model**：按式 14.746；**turbulent-model**：弹框填 Hamaker Constant；**prince-blanch-model**（模态）：Surface Tension、Initial Film Thickness $h_o$（式 14.756）、Final Film Thickness $h_f$、Buoyancy Coalescence Coefficient $F_{CB}$（式 14.762）、Turbulence Coalescence Coefficient $F_{CT}$（式 14.759）；**user-defined** 选 UDF。
- **Breakage Kernel**：破碎率（$\mathrm{particles/m^3\text{-}s}$）+ Breakage Factor $F_B$（式 14.704）。Frequency 可选 constant、liao-breakage-model、luo-model、lehr-model、ghadiri-model、laakkonen-model、martinez-bazan-model、user-defined。
  - **liao-breakage-model**（模态）：Surface Tension；Turbulence Breakup Coefficient $B_{turb}$（式 14.720）；Eddy Breakup Coefficient $B_{eddy}$（式 14.722）；Shear Breakup Coefficient $B_{shear}$（式 14.721）；Friction Breakup Coefficient $B_{fric}$（式 14.723）。
  - **luo-model**：填 Surface Tension；**lehr-model**：填 Surface Tension 与临界 Weber 数；**ghadiri-model**：填破碎常数；**laakkonen-model**：填 Surface Tension 与常数 C2；**martinez-bazan-model**：按最大稳定气泡尺寸预测破碎频率，广泛用于搅拌槽反应器；**user-defined** 选 UDF。
- **破碎 PDF**：Frequency 选 constant、ghadiri-model、laakkonen-model、martinez-bazan-model 或 user-defined 时可选 PDF：**parabolic**（弹框填形状因子 C，式 14.724）、**laakkonen**、**generalized**（弹框：Options 选 One Term/Two Term；平均子粒数可为任意实数（含 2.5）但不小于 2；One Term 填 $q_{i0}$，Two Term 填 $w_{i0},p_{i0},q_{i0},r_{i0},q_{i1}$；等尺寸广义 PDF 取 $q_{i0}=1\times10^{20}$；点 Validate/Apply 后检查 All Parameters 再 Close）、**inverted-u-pdf**（搅拌釜中可给出更物理结果）、**user-defined**。破碎可选默认 **Hagesather** 或 **Ramakrishna** 形式。
- **破碎/聚合的体积分数截断**：多数标准核依赖主相湍流，Fluent 假定次相体积分数 ≤ **0.8**（主相 ≥ 0.2）才启用破碎或聚合；可用文本命令 `define/models/multiphase/population-balance/phenomena/breakage-aggregation-vof-cutoff` 修改。
- **Include Expansion**：计入可压缩流动中静压大幅变化引起的气泡膨胀，在 PBM 方程中作为生长项（式 14.703），如深水钻井。**原文矛盾**：列表写 Discrete、QMOM、Inhomogeneous Discrete 可用，紧随的 Note 又写"该选项目前仅 Discrete 和 QMOM 可用"，且次相须按可压缩建模（`#L91311-#L91315`，**原文自相矛盾待核**）。

### DQMOM 初值文件（§26.6.1.1.1 `#L91335-#L91413`）

Generate DQMOM Values 选 Overall Moments、PDF 或 CDF → Load File... → 控制台打印 DQMOM 值。假定三个求积点 QP0、QP1、QP2，给出 Length、Volume Fraction、DQMOM-m4（后两者可用于 VOF 与 DQMOM 初值/边界）；同时给出前六阶矩与总 VOF 供核对；Overall Moments 的前六阶矩按长度定义。

- **PDF 文件**：首行整数 = 后续数据对数；第 1 列粒径升序（m）；第 2 列概率密度（对长度积分应得 VOF）。
- **CDF 文件**：首行整数 = 数据对数；第 1 列粒径升序；第 2 列累积分布（最大粒径处 ≤1 或等于实际总体积分数）。
- **Overall Moments 文件**：首行整数默认 6；依次给 moment-0 至 moment-5（按长度定义）；原文校验式 $-3(m3)=\sqrt{K_v\cdot volume\_fraction}$（**OCR 待核**）。
- PDF/CDF 结果的体积分数通常为 1；要反映真实颗粒体积分数，应把文件第 2 列乘以真实体积分数，或把生成的 DQMOM 体积分数与 DQMOM-m4 乘以真实体积分数。

## 相关
- [[FluentPBM启用、边界源项与相间传质设置流程]]
- [[Fluent群体平衡模型PBM-后处理与UDF]]
- [[Ansys Fluent User's Guide]]
