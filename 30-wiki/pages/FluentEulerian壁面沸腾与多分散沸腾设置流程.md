---
type: concept
title: FluentEulerian壁面沸腾与多分散沸腾设置流程
question: Fluent Eulerian 壁面沸腾模型（RPI/CHF）与多分散沸腾如何启用，关键参数默认值和求解建议是什么？
description: 壁面沸腾启用步骤、默认重力/表面张力/曳力/升力/两阻力传热、RPI/非平衡/CHF 选项、液汽材料标准状态焓、界面常数/成核密度/成核频率/面积影响/淬冷修正及求解控制，多分散沸腾三相设置。
aliases: ["Eulerian沸腾", "RPI沸腾模型", "CHF临界热流", "多分散沸腾"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.9
    lines: "#L90427-#L90903"
related: ["[[FluentEulerian模型DDPM与沸腾模型设置]]", "[[FluentEulerian模型相定义与相间作用力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian壁面沸腾与多分散沸腾设置流程

> 覆盖：《Ansys Fluent User's Guide》（#L90427-#L90903）。页型：P-02 操作流程页。

## 目标与前提
使用 Eulerian 且存在液-汽相变于壁面；材料 Standard State Enthalpy 已设。

## 有序步骤
按原文步骤启用 Boiling 并配 Materials/Mass/Heat 与壁面边界。

### 沸腾模型（§26.5.9，`#L90427-#L90859`）

**限制（§26.5.9.1 `#L90431`）**：仅 Eulerian 多相 + 压力基求解器 + 湍流流动；与组分输运模型、标准矩/求积矩/QMOM 群体平衡方法、含颗粒次相的模拟**不兼容**。

**步骤（§26.5.9.2 `#L90451`）**：

1. 选 Eulerian 可用的湍流模型。
2. Multiphase Model 的 Sub-Models 组启用 **Boiling Model**，自动采用默认推荐设置：Gravity 启用；Surface Tension Coefficient **0.07 N/m**；Drag Coefficient **ishii**；Lift Coefficient **tomiayama**（原文 tomiyama）；次相 Diameter **boiling-dia**；主-次相 Mass transfer Mechanism **boiling**；Heat Transfer Coefficient **two-resistance**（`#L90473-#L90481`）。
3. 点 **Boiling Options...** 选：**RPI Boiling Model**（壁面到液体总热流分为对流、淬灭、蒸发三部分）；**Non-equilibrium Boiling**（RPI 修正，模拟 DNB 与临界热流）；**Critical Heat Flux**（局部传热系数骤降、壁温飞升）。设总 Number of Eulerian Phases（可为液+汽两相，或加"非沸腾相"如空气共 3 相）。Note：文本命令 `solve/set/multiphasenumeric/boiling-parameters/liquid-vof-factor` 把沸腾模型传热系数乘以局部液体积分数；`.../boiling-parameters/thin-film` 计入薄膜效应。
4. 开启 Energy（启用沸腾时自动开启）；确认 Gravity 启用并在 Operating Conditions 设 Operating Pressure。
5. Materials：给液、汽、固等相物性。**重要**：液、汽相必须给 **Standard State Enthalpy**，用于计算潜热（Latent Heat）。
6. Phases：液体为主相，蒸汽为次相；Diameter 自动为 boiling-dia，也可改常数或 UDF。
7. Phase Interaction > Forces：Drag 可选非默认曳力；Lift 可改；Wall Lubrication 沸腾流通常选 **antal-et-al**；Turbulent Dispersion 通常选 **lopez-de-bertodano**；Turbulent Interaction 通常选 **troshko-hassan**；Surface Tension Coefficient 默认 0.07 N/m 适合多数算例可调 → Apply。
8. Phase Interaction > Heat, Mass, Reactions > Mass：设 Number of Mass Transfer Mechanisms；传质恒为液→汽；Mechanism 选 boiling；在 Boiling Model 对话框：
   - 设 Interfacial Model Constants 与 Saturation Temperature，液/汽界面传递系数默认 1。饱和温度用多项式/分段时压力依赖须用绝对压力表达；可用 RGP 表；选 Non-equilibrium Boiling 或 Critical Heat Flux 时须给 Vapor-Interface Transfer Coeff。
   - Bubble Departure Diameter：tolubinski-kostanchuk（默认，式 14.518）、unal（式 14.520）、kocamustafaogullari-ishii（式 14.516，自动弹参数框调 Bubble Contact Angle）、constant、UDF。
   - Frequency of Bubble Departure：**cole**（默认，式 14.514）或常数。
   - Nucleation Site Density：lemmert-chawla（默认）、kocamustafaogullari-ishii、UDF（通常为壁面过热度关联式，式 14.515）；**建议 kocamustafaogullari-ishii 同时用于 Bubble Departure Diameter 与 Nucleation Site Density**。
   - Area Influence Coeff.：影响面积由气泡脱离直径与成核点密度定（式 14.511）；delvalle-kenning（默认，式 14.512）、constant、UDF。
   - Boiling Blending Function（仅 Non-equilibrium Boiling 或 CHF）：决定壁面热流在液/汽相间分配。lavieville-et-al（式 14.527，弹框调 Critical Liquid Volume Fraction $\alpha_{l,crit}$）；tentner-et-al（默认，仅 CHF，式 14.528，弹框调 Vapor Volume Fraction Lower/Upper Limit $\alpha_{v,1},\alpha_{v,2}$）；ioilev-et-al（仅 CHF，式 14.529，参数类似）；user-defined（DEFINE_BOILING_PROPERTY）。
   - **NLBF Model**（Non-Local Boundary Field，用于 $y^+<30$ 网格）：防止近壁非物理局部温度场、降低网格依赖；**与淬灭模型修正不兼容**（二者只能启用其一）。沿壁面法线向域内取等距采样点，用计及温度梯度与采样点位置的二阶平均算法，以主体液温确定平均温度；平均温度用于淬灭与气泡脱离直径计算。参数：Maximum Line Length per Wall Element、Number of Points per Line；网格外点不计；动网格事件时采样几何自动重算；完成后后处理 Temperature... 类混合物层级新增 **NLBF Averaged Temperature**。
   - **Quenching Model Correction**（淬灭模型修正，与 NLBF 不兼容）：淬灭热流式 26.23 $\dot q_q=C_{wt}\frac{2k_l}{\sqrt{\pi\gamma_l T}}(T_w-T_l)A_b$，$k_l$ 液导热系数，$T$ 为原文标注的周期时间（OCR 字符缺失，**OCR 待核**），$C_{wt}$ 修正连续气泡脱离间等待时间的系数，$\gamma_l=k_l/(\rho_l c_{pl})$ 液相扩散率；淬灭项强烈依赖 $T_l$ 导致网格依赖，Fluent 用两种修正：**固定 y+ 值**（壁面函数对数律在固定 $Y^+=250$（默认）估 $T_l$，不用近壁单元液温；给 Minimum Reference Temperature，不得低于入口液温）；**固定液温**（Liquid Reference Temperature 可选 standard、constant、UDF；standard：$T_l=\min(T_{Sat},T^*)$（式 26.24），$T^*=(1-\theta)\min(\bar T_L,T_{Sat})+\theta T_{Sat}$（式 26.25），$\theta=\max\left(0,\min\left(1,\frac{\phi_v-\phi_{v,LB}}{\phi_{v,UB}-\phi_{v,LB}}\right)\right)$（式 26.26），$\bar T_L$ 液相平均/主体温度，$\phi_v$ 汽相体积分数，$\phi_{v,LB}=0.05$、$\phi_{v,UB}=0.3$；并给 Minimum Reference Temperature，通常介于入口液温与饱和温度之间）。A. Bubble Waiting Time Coefficient $C_{wt}$ 默认 **1**，只能常数；B. 勾 Correction Model 才实现网格无关性修正，不勾则按原式算；Note：远离壁面处计算温度低于 Operating Temperature（Boussinesq Parameters 中设）时，求解器用 operating temperature 做淬灭修正。
   - 点 Apply。
9. Heat 标签：沸腾流通常选 **ranz-marshall**；多个沸腾机制（如沸腾+非均相 PBM）用 TUI 启用 two-resistance boiling framework（命令缺失，**OCR 待核**）：自动为每个沸腾相对指定默认推荐的液/汽两阻力传热系数，且这些相对下拉中只剩 two-resistance，液相传热系数可在 Two Resistance Model 对话框改。→ Apply。
10. Interfacial Area 标签：每对可选 ia-symmetric（式 14.208）、ia-particle（式 14.207）、ia-ishii（式 14.211，仅 RPI 模型）、user-defined；沸腾流通常选 ia-symmetric 或 ia-particle → Apply。
11. 边界条件：壁面沸腾兼容等温壁、给定热流、给定传热系数（共轭壁）三种壁边界；**不适用于 thin walls**；设置进出口条件。
12. Solution Methods 压力-速度耦合选 **Coupled**；Note：Phase Coupled SIMPLE 虽可用但鲁棒性更差，不推荐用于含沸腾或传质的稳态算例。
13. Solution Controls 推荐：Courant Number **1–20**（首次试 10）；Explicit Relaxation Factors 动量与压力默认 1；Vaporization Mass 欠松弛 **0.5–1**（首次试 1）；Volume Fraction **0.3–0.5**；Turbulent Kinetic Energy **0.3–0.8**；Turbulent Viscosity **0.5–1.0**；Energy **0.5–0.8**。

**后处理（§26.5.9.3 `#L90837-#L90859`）**：Phase Interaction... 类混合物层级新增 Saturation Temperature、Liquid Subcooling、Wall Superheat、Bubble Departure Diameter、Bubble Departure Frequency、Bubble Waiting Time、Bubble Area Fraction、Bubble Nucleation Site Density；除 Saturation Temperature 与 Liquid Subcooling 外，这些变量最适合在加热壁面上可视化。

### 多分散沸腾（§26.5.10，`#L90861-#L90903`）

与普通沸腾步骤相同，差异：Models 标签总 Number of Eulerian Phases 设 **3**；Phases 标签液体为主相，次相为大、小气泡两个相且**材料必须相同**；Mass 标签 Number of Mass Transfer Mechanisms 设 **2**，均为液→汽且 Mechanism 选 boiling（注：大小气泡的蒸发/冷凝总体传质视为相同，但只有含最小 bin 的相发生成核）；PBM 标签设 PBM：启用 Phenomena，启用 **Nucleation Rate 与 Growth Rate** → 自动选 **pb-boiling**（两者均如此），且 Phases 标签两汽相的 Diameter 自动选 **sauter-mean**（决定各 bin 质量如何分配到相以保持相与 bin 间质量守恒）；可选启用并设聚合与破碎核。

## 完成判据与注意
注意薄壁边界不适用、推荐 Coupled 求解与数值控制；多分散沸腾需三相与两气泡相材料相同。

## 相关
- [[FluentEulerian模型DDPM与沸腾模型设置]]
- [[FluentEulerian模型相定义与相间作用力]]
- [[Ansys Fluent User's Guide]]
