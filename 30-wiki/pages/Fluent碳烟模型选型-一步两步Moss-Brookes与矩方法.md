---
type: concept
title: Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法
question: Fluent 的四种碳烟模型（One-Step、Two-Step、Moss-Brookes/Hall、Method of Moments）各自适用什么燃料与流动条件，如何取舍？
description: One-Step 默认参数为丙烷且适用多烃燃料；Two-Step Tesner 仅配涡耗散模型；Moss-Brookes 起于甲烷火焰，Hall 扩展用于煤油等高烃且须有 C2H2、C6H6、H2 等气相 species；Method of Moments 默认 3 矩最多 6 矩，可用前驱体或指定成核机理并支持聚并模型。
aliases: [Soot model selection, 碳烟模型选择, Moss-Brookes, Method of Moments soot]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.2.1.1
    lines: "#L76078-#L76130"
  - book: Ansys Fluent User's Guide
    section: §22.2.1.2
    lines: "#L76134-#L76206"
  - book: Ansys Fluent User's Guide
    section: §22.2.1.3
    lines: "#L76208-#L76310"
  - book: Ansys Fluent User's Guide
    section: §22.2.1.4
    lines: "#L76380-#L76500"
related: ["[[Fluent碳烟模型启用与主燃烧耦合条件]]", "[[FluentMoss-Brookes碳烟前驱体关联-默认曲线仅适用甲烷290K火焰]]", "[[Fluent碳烟后处理变量与入口边界速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法

> 覆盖：《Ansys Fluent User's Guide》§22.2.1.1–§22.2.1.4（#L76078-#L76500）

## 定义

Soot Model 对话框（`Setup → Models → Species → Soot Edit...`）的 Model 下拉提供 One-Step、Two-Step、Moss-Brookes、Moss-Brookes-Hall、Method of Moments 等模型。本节按候选模型对照适用条件（P-05 选型）。

## 多候选对照

| 模型 | 关键前提/适用燃料 | 关键参数与默认 | 出处 |
|:---|:---|:---|:---|
| One-Step | 仅湍流；Fuel/Oxidant 从 Species Definition 下拉选（非预混多组分燃料流选最合适 species 作 Fuel，氧化剂选最重要组分如 O2） | Stoichiometry for Soot Combustion 默认 2.6667（纯碳 + O2）；Stoichiometry for Fuel Combustion 默认 3.6363（丙烷 C3H8 + O2）；Modeling Parameters：Soot Formation Constant $C_s$、Equivalence Ratio Exponent、Equivalence Ratio Minimum/Maximum（仅当 Min<φ<Max 才解生成方程，否则假定不生 soot）、Activation Temperature $E/R$、Magnussen Constant；默认值为丙烷燃料且对宽范围烃类有效 | §22.2.1.1 #L76102-#L76130 |
| Two-Step（Tesner） | 仅湍流；**只可在用 eddy-dissipation 模型定义湍流-化学交互时使用** | Mean Diameter/Mean Density of Soot Particle（算颗粒质量 m_p）；两项化学计量默认同上（2.6667 / 3.6363）；Limiting Nuclei Formation Rate $\eta_0$（低于它时不含 (f−g) 项）、Nuclei Branching-Termination Coefficient (f−g)、Nuclei Coefficient of Linear Termination g0、Pre-Exponential Constant a0、Activation Temperature E/R、Alpha/Beta for Soot Formation Rate、Magnussen Constant；默认取 Magnussen-Hjertager（乙炔火焰）除 a0 取 Tesner 原值；若为丙烷燃料推荐 α=3.5e8；最好按具体燃烧系统实验值修改 | §22.2.1.2 #L76146-#L76206 |
| Moss-Brookes | 最初为甲烷火焰提出；适当修改 soot precursor 与 surface growth species 后同样适用于 higher hydrocarbon species | Species Definition：可选 c2h2、c2h4、c6h6 为 Soot Precursor，亦可选 surface growth species；Process Parameters：Mass of Incipient Soot Particles $M_P$（Brookes & Moss 原取 144 kg/kmol = 12 碳原子；Hall 扩展取 1200 kg/kmol = 100 碳原子）；Mean Density of Soot Particle（Brookes & Moss 1800 kg/m3；Hall 等 2000 kg/m3）；Soot Oxidation Model：Fenimore-Jones（原用）或 Lee 扩展（除 OH 氧化外还计分子氧 O2 氧化）；[OH] Model 推荐 instantaneous（需 OH 在 species 列表且由燃烧模型计算），否则 partial-equilibrium（需 O 自由基浓度）；[O] Model 仅在 [OH] 选 partial-equilibrium 时定义（equilibrium/partial-equilibrium/instantaneous）；$C_{oxid}$ 氧化率缩放参数 Fluent 固定为 1，可用 TUI `define/models/soot-parameters` 改，调低减少 soot 氧化 | §22.2.1.3 #L76220-#L76310 |
| Moss-Brookes-Hall | 用于 higher hydrocarbon fuels（如煤油）；**仅当气相 species 列表中存在 C2H2、C6H6、C6H5、H2 时可用**（OCR 中 C6H5 疑为 C6H5/C6H6 系 OCR 待核） | 同 Moss-Brookes 的对话框（参数名一致）；Hall 扩展的 $M_P$、密度取上栏 Hall 值 | #L76224、#L76290-#L76294 |
| Method of Moments | 默认 3 矩对宽范围应用已够好，最多可设 6 矩提高精度；成核模型 Use Precursor（默认）或 Specify Mechanism（有可靠成核率数据时更准） | Number Of Moments；Use Precursor：可多选烃类前驱体，用动力学理论算前驱体间聚并成核率，必须逐前驱体给 Sticking Coefficient（默认按前驱体分子量算，小前驱体一般取小值，否则成核率过大会数值出错）；Specify Mechanism：设成核反应数（单步或多步），逐反应给 reactant species、化学计量系数、rate exponent 与 Arrhenius（Pre-Exponential Factor、Activation Energy、Temperature Exponent），产物恒假定为 soot nuclei；Enable Aggregation Model：Critical diameter（超过时从 coalescent 转为 aggregate coagulation）、Fractal Dimension（1.7–2.0 合理）；Soot Surface Growth：HACA 机理，仅需给 soot site density（恒用 sites/cm2），反应率可用 `define/models/soot-parameters` 改；Process Parameters：Mean Density of Soot Particle、Normalization Parameter for Moments（默认已够）；[OH] Model 推荐 instantaneous，否则 partial-equilibrium（需 O 浓度）；[O] Model 仅当 [OH] 非 instantaneous 时可选 equilibrium/partial-equilibrium/instantaneous | §22.2.1.4 #L76394-#L76500 |

## 选型提示与注意事项

- **不兼容预混燃烧**对全部 soot 模型成立；One-Step 与 Two-Step 仅湍流（§22.2.1 #L76050-#L76052）。
- Two-Step 的湍流-化学交互必须是 eddy-dissipation（#L76146）。
- Moss-Brookes 若 species 列表中无可选前驱体（常见于 eddy-dissipation 模型）或想用别的关联式，须选 Precursor from = user-correlation；默认前驱体曲线仅对特定甲烷扩散火焰有效，见 [[FluentMoss-Brookes碳烟前驱体关联-默认曲线仅适用甲烷290K火焰]]（#L76324、#L76340）。
- Method of Moments 开启聚合模型时趋于高估 soot 生成：部分因粒子矩线性插值（可用二次插值缓解），部分因 Fluent 忽略乙炔在 soot 表面生长中的消耗（气相场冻结，导致表面生长偏高）（#L76460）。
- Moss-Brookes 系列可用 UDF 自定义氧化率（User Defined Oxidation Rate 下拉，DEFINE_SOOT_OXIDATION_RATE）与前驱体浓度（User Defined Precursor 下拉，DEFINE_SOOT_PRECURSOR）（#L76314、#L76320）。

## 适用范围与边界

- 上表为设置项与默认值/适用性的选型查表；方程细节见 Theory Guide 的 Soot Formation。
- 计算流程与辐射耦合条件见 [[Fluent碳烟模型启用与主燃烧耦合条件]]；后处理变量清单见 [[Fluent碳烟后处理变量与入口边界速查]]。

## 相关

- [[Fluent碳烟模型启用与主燃烧耦合条件]]
- [[FluentMoss-Brookes碳烟前驱体关联-默认曲线仅适用甲烷290K火焰]]
- [[Fluent碳烟后处理变量与入口边界速查]]
- [[Ansys Fluent User's Guide]]
