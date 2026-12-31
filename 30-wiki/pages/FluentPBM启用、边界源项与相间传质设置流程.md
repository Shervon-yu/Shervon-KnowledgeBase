---
type: concept
title: FluentPBM启用、边界源项与相间传质设置流程
question: Fluent PBM 如何启用，边界条件、源项、相间传质耦合与 Size Calculator 如何设置？
description: PBM 启用前提与步骤、每 bin 边界/源项、对数正态入口、UARF 默认 0.5、与流体耦合的 Sauter 平均直径与质量源、相间传质、Size Calculator（气泡/液滴经验界限、Eo、We 与 Taylor 极限）与求解策略。
aliases: ["PBM启用", "PBM边界条件", "PBM相间传质", "Size Calculator Fluent"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.6.1
    lines: "#L90967-#L91670"
related: ["[[Fluent群体平衡模型PBM-方法选择与现象核设置]]", "[[Fluent群体平衡模型PBM-后处理与UDF]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPBM启用、边界源项与相间传质设置流程

> 覆盖：《Ansys Fluent User's Guide》（#L90967-#L91670）。页型：P-02 操作流程页。

## 目标与前提
已用 Eulerian 多相模型并定义多个次相；注意 PBM 默认只有一个次相。

## 有序步骤
按启用步骤、边界/源项、流体耦合与传质、Size Calculator 的顺序设置。

### 限制与启用步骤（§26.6.1 `#L90967-#L90993`）

**限制**：PBM 默认只能用于**一个次相**（即使存在其他次相）；三相气-液-固中可对气相用 PBM、固相作催化剂；若用 **Inhomogeneous Discrete** 则可用多个次相，且所选次相物性应相同（`#L90973`）。

启用步骤（只列 PBM 专有步骤，其余照常设置）：

1. 启动**双精度** Fluent；启用 mixture 或 Eulerian 多相模型。
2. Multiphase Model → Population Balance Model 标签（Setup → Models → Population Balance Edit...）选 Method 并填参数（见下表）。
3. Phase 下拉选施加 PBM 的次相。
4. Phenomena 中启用成核、生长、聚合核、破碎核（见下节）。
5. （仅 Discrete、QMOM、Inhomogeneous Discrete）可启用 **Include Expansion**（`#L91311`）。
6. 设边界条件（§26.6.1.2）、源项（§26.6.1.3）、初值（Initialization），求解并后处理（§26.6.1 `#L91317-#L91333`）。

### 边界条件、源项与求解参数（§26.6.1.2–§26.6.1.4 `#L91417-#L91481`）

- **边界（§26.6.1.2）**：Boundary Conditions 中 Phase 选次相并打开边界对话框；Multiphase 标签下对每个 bin（离散法）或矩（SMM/QMOM）选 **Specified Value** 或 **Specified Flux**。变量名 `bin/moment-i`，$i=0,\dots,N-1$。Specified Value 填 $f_i$（式 14.786，离散法）或 $m_k$（式 14.801，SMM/QMOM）；Specified Flux 填空间颗粒体积通量 $dV/dx_i$。
- **对数正态入口初始化**：仅离散类方法且**所有 bin 均为 Specified Value** 时可用：勾 Log Normal，填 Mean、Std Dev，点 Initialize...。
- **单元区域源项**：Discrete 与 Inhomogeneous Discrete 可给 bin 分数指定源项（Fluid 对话框，源项定义见 Discrete Bin Fraction Sources）。
- **求解参数（§26.6.1.4）**：Equations 对话框列出各 bin 方程；PBM 方程欠松弛因子默认 **0.5**，离散格式默认 **First Order Upwind**。

### 与流体耦合及相间传质（§26.6.1.5–§26.6.1.6 `#L91483-#L91605`）

- **Sauter 平均直径耦合**：可用 $d_{32}$（式 14.808）代表次相粒径；SMM/QMOM 为第 3 阶矩与第 2 阶矩之比，离散法为式 26.27：$d_{32}=\dfrac{\sum_i N_i L_i^3}{\sum_i N_i L_i^2}$。在 Phases 标签的 Diameter 下拉选 **sauter-mean**（也可用常数或 UDF）。
- **成核/生长引起的质量传递**：总 VOF 方程与动量方程（附加质量）出现源项。可用 UDF 钩子 DEFINE_HET_RXN_RATE 或 Phase Interaction 设置。总质量传递率式 26.28（一般式）、离散法式 26.29（$\dot m=\rho\sum_i G_{v,i}N_i$）；含成核时式 26.30（$\dot m=\rho V_0\dot n_0+\sum_i\rho G_{v,i}N_i$）。离散法中 PBM 方程源项之和必须等于总质量传递率（宏 `C_PB_DISCI_PS(cell,thread,i)`）。SMM 只有与尺寸无关的生长率，式 26.31 $\dot m=\tfrac12\rho K_a G m_a$；QMOM 式 26.32 $\dot m=\tfrac12\rho K_a\sum_i L_i^2 w_i G(L_i)$；**SMM 与 QMOM 的成核传质可忽略、不计入**。
- **结晶**（非反应组分或异相反应）：主相为多组分（至少溶质+溶剂）须为主相开启 Species Transport（多相模型之后）；异相反应写作 liquid(solvent) → crystal(solute)。**自动传质**：Phase Interaction → Heat, Mass, Reactions → Mass 设机制数、From/To Phase，Mechanism 选 **population-balance**（Inhomogeneous Discrete 可对每个溶质相都选）；**异相反应**：Reactions 标签设化学计量，Reaction Rate Function 选 **population-balance**。两种做法与 DEFINE_HET_RXN_RATE UDF 结果相同。

### Size Calculator（§26.6.1.7 `#L91607-#L91663`）

点 Size Calculator...，在 Fluid Properties 填 Gravity（按操作条件计算的重力大小）、PB Phase Density、Primary Phase Density、Primary Phase Viscosity、Surface Tension Coefficient（首次打开按算例流体或标准气液条件预填，须复核）。点 Calculate 得估计值并打印到控制台，可用作 PBM 输入：

- 气泡流：**Minimum Empirical Limit**（典型实验采集下限）；**Lift Sign Inversion**（由式 14.306 升力变号）；**Maximum Stable Bubble – Eo = 10**（修正 Eötvös 数式 14.308）；**Maximum Stable Bubble – Capillary Length**（4 倍毛细长度，Ishii-Zuber；界面力经验上限通常取此）。
- 液滴流：**Minimum Empirical Limit**（同气泡流）；**Maximum Stable Droplet – We=12**（Weber 数 12 的破碎直径）；**Maximum Stable Droplet – Taylor Limit**（2 倍毛细长度，Taylor 不稳定主导时用）。

### 求解策略（§26.6.2 `#L91665-#L91670`）

QMOM 中 Fluent 有时抑制极低体积分数单元的源项以避免收敛问题，但某些算例全单元计算源项更有利于稳健求解；原文称可用文本命令"无论局部体积分数如何都计算全部源项"，但**该处命令缺失（OCR 待核）**。

## 完成判据与注意
注意 UARF 默认 0.5、先一阶离散；检查 Sauter 平均与质量源闭合。

## 相关
- [[Fluent群体平衡模型PBM-方法选择与现象核设置]]
- [[Fluent群体平衡模型PBM-后处理与UDF]]]
- [[Ansys Fluent User's Guide]]
