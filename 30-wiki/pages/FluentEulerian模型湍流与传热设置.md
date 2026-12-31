---
type: concept
title: FluentEulerian模型湍流与传热设置
question: Fluent Eulerian 多相湍流模型（Mixture、Dispersed、Per Phase）如何选，相间湍流相互作用有哪些源项与默认系数？
description: Eulerian 湍流模型选择（Mixture 默认、Dispersed、Per Phase）、k-ε/k-ω/RSM，相间湍流相互作用模型（Troshko-Hassan、Sato、Simonin 等）与默认系数、不混用规则，以及相间传热系数模型选择。
aliases: ["Eulerian湍流模型", "多相湍流相互作用", "Mixture湍流"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.3–§26.5.4
    lines: "#L89818-#L90005"
related: ["[[FluentEulerian相间传热模型与换热系数速查]]", "[[FluentEulerian模型相定义与相间作用力]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian模型湍流与传热设置

> 覆盖：《Ansys Fluent User's Guide》（#L89818-#L90005）。页型：P-05 选型对照页。

## 选择任务与约束
按相间湍流耦合需求与是否分离相湍流选择 Mixture/Dispersed/Per Phase。

## 候选×准则对照
原文列出各模型及交互源项模型的适用与默认系数。

### 定义

Eulerian 多相流的湍流与传热在 Viscous Model 对话框（选多相湍流模型）和 Multiphase Model 的 Phase Interaction > Heat, Mass, Reactions 标签（选相间传热系数与相互作用源项）设置（《Ansys Fluent User's Guide》§26.5.3–§26.5.4 `#L89818-#L90005`）。

### 多相湍流模型（§26.5.3，`#L89818-#L89842`）

Viscous Model 对话框：

1. Model 下选 **k-epsilon、k-omega 或 Reynolds Stress**。
2. 按单相计算的做法选具体 k-ε Model、k-ω Model 或 RSM 及参数。
3. 在 **Turbulence Multiphase Model**（或 RSM Multiphase Model）下选：
   - **Mixture**：混合物湍流模型，**默认**。
   - **Dispersed**：分散湍流模型，适用于明确只有一个连续主相、其余为稀相分散次相。
   - **Per Phase**：每相各自求解 k-ε 或 k-ω；相间湍流传递占主导时使用。

**相间湍流相互作用源项（§26.5.3.1，`#L89844-#L89911`）**：默认不计。Setup → Models → Multiphase Edit... → Forces 标签 Forces Setup 组逐相对选 Turbulence Interaction：

- **none**（默认）：不计源项。
- **troshko-hassan**：Troshko-Hassan 模型；参数系数 $C_{ke}$ 默认 **0.75**、$C_{td}$ 默认 **0.45**（Troshko-Hassan Model 对话框，Edit... 可用常数或 UDF 修改）。
- **sato**：Sato 模型；参数 Model Coefficient $C_{\mu,p}$。
- **simonin-et-al**：Simonin et al. 模型；**仅 Dispersed 或 Per Phase 时可用**；参数 Drift Turbulent Source（是否计入漂移速度产生的湍动能源部分）与 Model Coefficient $C_s$。

若对多对相启用，建议不要混用不同模型、每对用同一模型。这些项明显拖慢收敛：先不计源项算得初解再开启续算；多数情况可忽略。

**k-ε 多相湍流黏度定制（§26.5.3.2，`#L89913-#L89917`）**：用 k-ε 多相湍流模型时，可在 Viscous Model 对话框的 User-Defined Functions 下给 Turbulent Viscosity 选 UDF，修改各相 $\mu_t$。

### 相间湍流相互作用源项（§26.5.3.1，#L89844-#L89917）
默认不计相间湍流源项；如要计入，在 `Multiphase Model` 对话框的 `Forces` 标签（`Setup → Models → Multiphase Edit...`）为每对相在 `Turbulence Interaction`（Forces Setup 组）选择关联式（#L89846-#L89850）：
- `none`：省略湍流相互作用源项（**默认**）。
- `troshko-hassan`：Troshko-Hassan 模型；可编辑参数 `Cke`（默认对话框值 0.75）与 `Ctd`（对话框值 0.45）（#L89854-#L89875）。
- `sato`：Sato 模型；参数 `Model Coefficient`（C_μ,p）（#L89877-#L89889）。
- `simonin-et-al`：Simonin et al. 模型；**仅当 Viscous Model 中选 Dispersed 或 Per Phase 时可用**；参数 `Drift Turbulent Source`（是否计入漂移速度贡献的湍动能源项部分）与 `Model Coefficient` C_s（#L89891-#L89905）。
- 多对相启用时：**避免混用不同模型**，建议所有启用湍流交互的相对用同一模型（#L89907）。
- 这些项可能显著拖慢收敛：想提高精度时可先不算这些源项得到初解，再加源项续算；多数情形可忽略（#L89911）。

### 相间传热（§26.5.4，#L89919-#L90005）
先启能量方程，再到 `Phase Interaction > Heat, Mass, Reactions > Heat`（`Setup → Models → Multiphase Edit...`）为每对相选择 `Heat Transfer Coefficient` 关联式（#L89921-#L89929）：
| 选项 | 含义/常用场景 | 出处 |
|:---|:---|:---|
| `constant-htc` | 直接给体积传热系数常数 | #L89931-#L89933 |
| `nusselt-number` | 给 Nusselt 数，由模型算传热系数 | #L89937-#L89939 |
| `gunn` | 含颗粒相的 Eulerian 多相常用 | #L89941-#L89943 |
| `ranz-marshall` | 不含颗粒相的 Eulerian 多相常用 | #L89945-#L89947 |
| `hughmark` | Ranz-Marshall 向更宽 Re 范围的扩展 | #L89949-#L89951 |
| `tomiyama` | 较低 Reynolds 数鼓泡流常用 | #L89953-#L89955 |
| `none` | 忽略两相间传热 | #L89957-#L89959 |
| `user-defined` | 用 UDF 实现自定义关联式 | #L89961-#L89963 |
| `fixed-to-sat-temp` | 界面全部传热都用于传质，假设传质目标相温度=饱和温度；**仅 Boiling 关闭时可用** | #L89965-#L89967 |
| `two-resistance` | 打开 Two Resistance Model 对话框，可分别为两相指定传热系数关联式；含子模型：`time-scale`（气相维持饱和温度，设正非零 Return-to-Saturation Time Scale，推荐用于蒸发-冷凝传质）、`zero-resistance`（某相温度=界面温度；**两相不得同时选**） | #L89969-#L89997 |
| 注意 | 多沸腾机制（如沸腾耦合不均匀 PBM）时，对含沸腾传质的相对**不推荐 two-resistance 传热**，可能解不正确；应使用 TUI 启用的 two-resistance boiling framework（p.3147） | #L89999-#L90001 |
热边界条件：多数边界按每个单相分别给热边界条件，部分边界按混合物给（详见 Cell Zone and Boundary Conditions p.1299 与 Eulerian Model p.3002）；随后按常规设置边界（#L90003）。

## 推荐分支
先无交互源项稳定收敛再开启相互作用；不混用互斥模型。

## 相关
- [[FluentEulerian相间传热模型与换热系数速查]]
- [[FluentEulerian模型相定义与相间作用力]]
- [[Ansys Fluent User's Guide]]
