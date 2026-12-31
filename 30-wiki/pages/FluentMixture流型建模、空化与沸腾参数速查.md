---
type: concept
title: FluentMixture流型建模、空化与沸腾参数速查
question: Fluent Mixture 的 Flow Regime Modeling、Singhal 空化与半机理沸腾如何启用，关键参数与默认值是什么？
description: Flow Regime Modeling 的启用步骤、相形态组合表与 AIAD 参数；Singhal 专家空化参数；半机理沸腾使用步骤、Chen/幂律/单相/核态参数、专家选项与求解策略。
aliases: ["Flow Regime Modeling", "Mixture Singhal空化", "半机理沸腾"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.4.3
    lines: "#L88580-#L89143"
related: ["[[Fluent混合物模型设置与流型建模]]", "[[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMixture流型建模、空化与沸腾参数速查

> 覆盖：《Ansys Fluent User's Guide》（#L88580-#L89143）。页型：P-04 查表页。

## 查询对象与口径
查询键为流型建模规则、空化与沸腾模型参数及默认值。

## 键值表


### Flow Regime Modeling（§26.4.3，`#L88580-#L88817`）

同一算例共存气泡、液滴、自由液面等流型时使用：连续相之间由无限曳力（zero-resistance）locking，分散相用曳力-滑移组合，自由液面由界面力锁定。**限制**：仅支持代数滑移模型（仅对低 Stokes 数有效）。

**启用步骤（`#L88588`）**：Models 标签启用 Mixture → Model Parameters 组启用 Slip Velocity → 出现 Flow Regime Modeling 复选并启用 → 自动启用 Sharp/Dispersed 界面类型与 Interface Modeling Options 中 Regime Based Discretization（手动改 Dispersed 可能使自由液面演化等结果变差）→ Interface Modeling Options 中 Bubbly/Droplet Flow Limiter 与 Free Surface Flow Limiter 默认各 **1.5**（多数情况合适）→ Apply。

**相形态（`#L88596`）**：Phases 标签逐相设 Phase State = Liquid 或 Gas，Phase Morphology = Continuous、Dispersed（仅次相可用）或 Hybrid；Dispersed/Hybrid 相须给直径；Apply。

**相相互作用组合与默认模型（`#L88610` 起）**：

| 相形态组合 | Drag | Slip | Interfacial Area |
|:--|:--|:--|:--|
| Continuous-Continuous | zero-resistance | none | ia-gradient / UDF |
| Continuous-Dispersed | schiller-naumann（默认）、symmetric morsi-alexander、ishii-zuber、none、constant、UDF | manninen-et-al（默认）、none、UDF | ia-symmetric（默认）、ia-particle、UDF |
| Dispersed-Dispersed | — | — | ia-symmetric（默认）、UDF |
| Hybrid-Continuous / Hybrid-Dispersed / Hybrid-Hybrid | drag-hybrid | manninen-et-al（默认）、none、UDF | ia-hybrid |

- **zero-resistance** 仅用于 Continuous-Continuous，等效无限曳力迫使连续相速度相等；不考虑曳力或滑移时选 none。
- **drag-hybrid**：Edit... 打开 Hybrid Drag Model Parameters：Free Surface Drag = zero-resistance；Bubbly Flow Drag = schiller-naumann（默认）；Droplet Flow Drag = symmetric morsi-alexander、ishii-zuber、constant 或 user-defined。
- **ia-hybrid**：Edit... 打开 Hybrid Area Density Parameters：Free Surface Area Density = ia-gradient 或 UDF；Blending Method = aiad 或 UDF（DEFINE_VECTOR_EXCHANGE_PROPERTY）。AIAD 参数默认适合多数算例，TUI `define/models/multiphase/flow-regime-modeling/aiad-parameters/` 下 critical-vf（气/液临界体积分数 $\alpha_{i,crit}$、$\alpha_{j,crit}$，式 14.178）、delta-grad（自由液面混合因子过渡宽度 $\beta$，式 14.183）、delta-vf（过渡体积分数宽度 $\delta_\alpha$，式 14.178）、ncells-fs（自由液面界面宽度跨单元数，式 14.182）。

**求解与后处理（`#L88794-#L88816`）**：代数滑移仅适用低 Stokes 数（约 1），应查看后处理 Relaxation Time 场判断有效性；滑移速度显式处理，降低滑移速度 UARF 可改善收敛。Phase Interaction... 类新增 Slip X/Y/Z-velocity（Z 仅 3D）、Flow Regime Blending Factors Fcc、Fcd、Fdc、Fdd、Relaxation Time。

### Singhal et al. 专家空化模型（§26.4.4，`#L88818-#L88849`）

仅用于特定 Mixture 情形，理论见 Theory Guide 的 Expert Cavitation Model（Singhal et al.）：

1. 输入文本命令（原文命令字缺失，**OCR 待核**）开启专家模型。
2. Multiphase Model 的 Phase Interaction > Heat, Mass, Reactions 标签勾 **Singhal-Et-Al Cavitation Model**。
3. 设置 Vaporization Pressure（$p_{sat}$ 默认 **3540 Pa**，为常温下水汽化压；$p_{sat}$ 与表面张力均为液体物性、主要随温度变）、Surface Tension Coefficient、Non-Condensable Gas Mass Fraction（溶解气质量分数，取决于液体纯度）；次相多组分或需计相变传热时须先定义传质机制（空化至少定义液→汽与汽→液两个传质机制）。
4. 禁用：取消勾选并发相应文本命令（命令字缺失，**OCR 待核**）；建议保留 $p_{sat}$、表面张力、non-condensable mass fraction 的物理值。

### 半机理沸腾模型（§26.4.5，`#L88850-#L89143`）

**限制（`#L88854`）**：仅限 Mixture 多相模型 + 基于湍动能的湍流模型 + 开启重力且 Operating Density 为 0 + 已给表面张力系数（Phase Interaction > Forces）+ 沸腾壁为温度或共轭传热边界条件；热流边界可加薄固体层并在固体外边界加热流实现共轭传热；仅适用于二组分固定组成混合物（伪流体法，须按组成给全部物性与饱和数据）。

**使用（§26.4.5.2 `#L88874`）**：Phase Interaction > Heat, Mass, Reactions 设定传质机制数 → From Phase 选液相、To Phase 选汽相 → Mechanism 选 evaporation-condensation → Evaporation-Condensation 对话框 Boiling Model 选 **Semi-Mechanistic** → 展开 Boiling Parameters：

- Bulk Temperature（远离壁面主体温度，常取冷却剂入口温度）；Length Scale（参考雷诺数用，常取水力直径）。
- Boiling Model Reference Quantities：Reference Velocity 可选 ystar-dependent（默认，按标准壁面函数算 $y^*=250$ 处远离沸腾壁的速度，$y^*$ 由 Ystar Far field 调）、constant、user-defined；Reference Temperature 可选 bulk-temperature（默认，取 Bulk Temperature）、ystar-dependent（$y^*=250$，Bulk Temperature 作为最小参考温度）、user-defined。参考雷诺数按此温度取物性。
- Boiling Methods：**Chen**（默认，沸腾热流为单相对流与核态沸腾热流的加权叠加）或 User-Defined。
- Power Law Superposition Constant：式 14.627 中混合单相与核态沸腾换热系数的指数，默认 **2**（典型 1–3）。
- Single Phase Heat Flux Parameters：Heat Transfer Coefficient $h_{sp}$（标准内置/常数/UDF）；Convective Augmentation Factor（单相对流增强因子，chen 默认/常数/UDF，仅 Chen 可用）；Heat Flux Multiplier（式 14.626 的 $M_{sp}$，默认 1，用于单相热流不准：湍流未充分发展、粗糙度不确定、热/动量边界层起点不同）。
- Nucleate Boiling Heat Flux Parameters：Heat Transfer Coefficient（forster-zuber 式 14.629 / 常数 / UDF）；Boiling Suppression Factor（chen-steiner 默认，式 14.635–14.637；chen 式 14.637；常数/UDF；仅 Chen 可用）；Heat Flux Multiplier（式 14.626 的 $M_{nb}$，默认 1，把特定材料/温压范围关联式推广时调整）。
- 后处理 Wall Fluxes... 类新增 SMB Single Phase Heat Flux 与 SMB Nucleate Boiling Heat Flux；可用 DEFINE_MASS_TR_PROPERTY UDF 给输入参数。

**单元区沸腾（§26.4.5.3 `#L89016`）**：默认所有单元区开沸腾；只在部分区沸腾时在 Fluid 对话框 Multiphase 标签取消 **Boiling Zone** 提高速度。

**专家选项（§26.4.5.4 `#L89020`）**：TUI `solve/set/multiphase-numerics/heat-mass-transfer/boiling/show-expertoptions?` 开启后显示：Minimum Superheat（核态沸腾启动所需最小过热度：constant、hsu 或 user-defined；hsu 即 Hsu 式）；Maximum Superheat（核态沸腾热流式中的最大过热度）；Wall Liquid Wetting Fraction（壁面液润湿面积分数；邻单元液体积分数小于 1 时壁面仍可完全润湿，对热流估计关键）可选 transition-function（默认；邻单元液体积分数超临界值视为完全润湿；$f=1-0.5e^{-n(r-1)}$ 当 $r>1$，$f=0.5r^n$ 当 $r\le1$，$r=\alpha_l/\alpha_{l,cr}$；alpha_l,cr 默认 **0.2**；$n$ 默认 **20**）、wall-neighbor、constant、user-defined。

**求解策略（§26.4.5.5 `#L89112`）**：共轭传热边界下能量方程难收敛时，推荐 $y^+>5$ 的网格；湍动能与动量用低阶格式；湍动能松弛因子降到 0.5–0.75；热流松弛因子降到 0.3–0.5；伪瞬态自动时间尺度的稳态算例把流体 Time Scale Factor 降到 0.1；热流变化大时用 TUI `solve/set/multiphase-numerics/heat-mass-transfer/boiling/heat-fluxrelaxation-factor` 调热流松弛因子（显示默认 0.8，示例 0.3），更新式 $q=q^*+f_{heat-flux}(q-q^*)$（原文符号部分 OCR 缺失，**OCR 待核**）。**Note**：先做非沸腾算例校验，单相热流与实验不符先调单相热流乘子再做沸腾；核态沸腾关联式不唯一、默认不保证适合所有工况，可调参或挂 UDF。

## 相关
- [[Fluent混合物模型设置与流型建模]]
- [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]
- [[Ansys Fluent User's Guide]]
