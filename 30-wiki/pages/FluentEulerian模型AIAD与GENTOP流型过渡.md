---
type: concept
title: FluentEulerian模型AIAD与GENTOP流型过渡
question: Fluent Eulerian 的代数界面面积密度 AIAD 模型有什么限制、如何自动设置与启用？
description: AIAD/代数界面面积模型原理、适用范围与限制（仅 Eulerian、禁 DDPM/Boiling）、自动 Multi-Fluid VOF 设置、相处理（Continuous/Entrained）、AIAD 专用曳力与传质吸并参数、PBM/湍流/时间步联动与启用步骤。
aliases: ["AIAD启用", "代数界面面积密度", "AIAD模型设置"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.5
    lines: "#L90007-#L90305"
related: ["[[FluentEulerian模型GENTOP启用流程]]", "[[FluentEulerian模型DDPM与沸腾模型设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian模型AIAD与GENTOP流型过渡

> 覆盖：《Ansys Fluent User's Guide》（#L90007-#L90305）。页型：P-02 操作流程页。

## 目标与前提
使用 Eulerian 多相模型且流型需在弥散-连续间过渡；不适用于 DDPM 与 Boiling。

## 有序步骤
按原文在 Multiphase 标签启用 AIAD 并按自动设置逐步配置相关系数。

### 定义

Eulerian 框架下用代数界面面积密度（AIAD）描述连续相与分散相在同一单元内共存并发生夹带/吸收（§26.5.6），用 GENTOP 模型描述多流型间质量与相态演化（§26.5.7）；两者都需配套 PBM 与多相湍流设置（《Ansys Fluent User's Guide》§26.5.5–§26.5.7 `#L90007-#L90305`）。

### 代数界面面积模型（§26.5.5，`#L90007-#L90037`）

不求界面面积浓度输运方程时，在 Phase Interaction > Interfacial Area 标签按次相直径选代数模型：**ia-symmetric**（同时计主相与次相体积分数）、**ia-particle**（只计次相体积分数）、**ia-gradient**（计两相界面处体积分数梯度）；启用沸腾类模型时另有选项（见 §26.5.9）。

### AIAD 模型（§26.5.6，`#L90039-#L90211`）

**限制（§26.5.6.1 `#L90041`）**：仅在 Eulerian 多相框架可用；**不能**与 DDPM、Boiling 模型同用。

**设置步骤（§26.5.6.2 `#L90049-#L90205`）**：

1. Multiphase Model 的 Model 组选 **Eulerian**，Regime Transition Modeling 组选 **Algebraic Interfacial Area Density (AIAD)** → Apply。仅需两个 Eulerian 相；如需模拟相夹带，须至少再定义一个次相（如液滴夹带：气体为主相、液体为 AIAD 连续次相、液滴为夹带次相；气泡夹带：液体主相、气体 AIAD 连续次相、气泡夹带次相）。**AIAD 要求两个次相材料相同**。AIAD 启用后自动选中且不可访问：Multi-Fluid VOF Model、Sharp/Dispersed 界面类型、Phase Localized Discretization。**重要**：改动当前标签后须先 Apply 再切标签，否则相关模型在其他标签不可用、设置可能丢失。
2. Phases 标签：主相自动选 AIAD Continuous Phase Treatment (Primary)；选一个次相，赋与主相不同的相材料，选 **AIAD Continuous Phase Treatment (Secondary)**；若建夹带相，另一 次相用与 AIAD 连续次相**相同材料**，选 **AIAD Entrained Phase Treatment (Secondary)** 并填气泡/液滴直径 → Apply。
3. Phase Interaction > Forces：主相与 AIAD 连续次相之间**只能**设曳力与表面张力系数；主相与夹带次相之间无限制；同材料的 AIAD 连续相与夹带相通过夹带/沉积相互作用，**不应设任何力**。启用后自动：Surface Tension Force Modeling 与 Continuum Surface Stress（前者不可覆盖，但可选合适的表面张力与黏附方法）；主相-AIAD 连续次相对曳力用 **drag-aiad**。点 Coefficient 旁 Edit... 打开 AIAD Model Parameters：Droplets Field 与 Bubbles Field 中给 Diameter $d_D,d_B$、Drag Coefficient $C_{D,D},C_{D,B}$（常数或 DEFINE_EXCHANGE_PROPERTY UDF）、Blending Coefficient $a_D,a_B$、Limit Volume Fraction $\alpha_{D,limit},\alpha_{B,limit}$；Drag Coefficient、Blending Coefficient、Limit Volume Fraction 默认值适合多数 AIAD 算例。
4. Heat, Mass, Reactions 标签：建夹带相时自动选 **aiad-entrained-absorption** 传质机制（AIAD 连续次相→夹带次相；夹带主导时传质速率为正，吸收主导时为负）；点机制旁 Edit... 在 AIAD Entrainment Parameters 中改 $C_{ent}$（式 14.478）；该机制不能删除，除非在 Phases 标签清除相应相的 AIAD Entrained Phase Treatment (Secondary)。
5. Interfacial Area 标签：AIAD 相对自动选 **ia-aiad**，且是该对唯一可用模型；其他相对无限制。
6. 用夹带相时可在 Population Balance Model 标签用 PBM 预测液滴相生长与夹带颗粒分布（聚合/破碎核可作用于夹带相）。
7. Viscous Model 自动：**k-omega SST**；**Turbulence Damping**（仅影响连续相：主相与 AIAD 连续次相）；**Per Phase**（不可覆盖）；**Subgrid Turbulence Contribution (AIAD)**（向 TKE 加源项，见 Theory Guide SWT）。除 Per Phase 外均可覆盖。
8. 自动启用重力（须确认 General 中重力场正确）；问题特性使求解器自动设为**瞬态**，但可用稳态：此时推荐在 Solution Methods 的 Pseudo Time Method 选 **Global Time Step**（需压力-速度耦合为 Coupled）。
9. Solution Controls 中欠松弛因子已自动改为较保守的 AIAD 推荐值，可按收敛情况调整。

**求解策略（§26.5.6.3 `#L90209-#L90211`）**：夹带模型收敛困难时，先不带夹带运行，再开启 AIAD Entrained Phase Treatment (Secondary) 续算（自动加入传质机制）；可降低 Vaporization Mass 松弛因子（默认 1.0，按复杂度最低可到 0.2）；提高精度可适当提高欠松弛因子。

## 完成判据与注意
注意只能使用曳力与表面张力、相材料须相同、建议瞬态 Global Time Step，先不带夹带再逐步开启。

## 相关
- [[FluentEulerian模型GENTOP启用流程]]
- [[FluentEulerian模型DDPM与沸腾模型设置]]
- [[Ansys Fluent User's Guide]]
