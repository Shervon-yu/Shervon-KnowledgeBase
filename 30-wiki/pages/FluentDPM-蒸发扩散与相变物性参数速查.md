---
type: concept
title: FluentDPM-蒸发扩散与相变物性参数速查
question: Fluent 离散相材料中 Binary Diffusivity、Boiling Point、Latent Heat、Saturation Vapor Pressure、Vaporization Temperature、Vaporization/Boiling Model、Thermolysis Model 等蒸发与相变相关输入各是什么含义、有哪些下拉选项/公式编号与使用禁忌？
description: 依据 Fluent 2024 R2 用户指南 §24.7.2.2（P-04 查表页）：逐项列出蒸发/扩散/相变输入的键、含义与进入的 Theory Guide 公式。Binary Diffusivity 可选 film-averaged 或 unitylewis-number（后者不适用于重烃等分子量悬殊体系）；饱和蒸气压用于 Law 2 式12.81 并被限制在 0 至操作压力间；
aliases: [Binary Diffusivity, film-averaged, unitylewis-number, Boiling Point, Saturation Vapor Pressure, Latent Heat, Vaporization Temperature, Vaporization/Boiling Model, Thermolysis Model, Vapor-Particle-Equilibrium]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.7
    lines: "#L82045-#L82067"
related: ["[[FluentDPM-各颗粒类型物性输入对照表]]", "[[FluentDPM-物性平均系数默认值与启用条件]]", "[[FluentDPM-颗粒热物性与平均系数速查]]", "[[FluentDPM-燃烧与脱挥发物性选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-蒸发扩散与相变物性参数速查

> 覆盖：《Ansys Fluent User's Guide》§24.7（#L81840-#L82344）。页型：P-04 查表页。

## 查询对象与口径

查询对象为 Create/Edit Materials 对话框 Properties 组中与蒸发/扩散/相变相关的离散相物性输入；取值范围见 §24.7.2.2 正文（`#L82045-#L82290` 及 `#L82223-#L82317`）。各输入出现的条件取决于注射所选 Particle Type 与所用物理模型（`#L82041-#L82043`）。所有输入均可选 "user-defined function" 定义（DEFINE_DPM_PROPERTY，Fluent Customization Manual）。

## 键值表一：扩散与相变基础物性

| 键（输入） | 含义 / 取值 / 公式 |
|:--|:--|
| **Binary Diffusivity** | 质扩散系数，用于汽化 Law 2 的 $D_{i,m}$（式 12.83）与多组分 $D_i$（式 12.276）；也用于燃烧颗粒表面氧化剂质量扩散 $D_{i,m}$（式 12.146）。**连续相输入的扩散系数不用于离散相**（`#L82047`）。Droplet 材料下拉：**film-averaged**（按 Film Binary Diffusivity 对话框给膜平均模型参数，式 12.89；已有准确随温度变化数据时推荐）、**unitylewis-number**（式 12.90 单位 Lewis 数简化；蒸发/氧化物种与气相混合物分子量相差悬殊时不适用，如水、轻烃、甲醇在空气中蒸发可用，重烃不适用）（`#L82049-#L82051`） |
| **Diffusivity Reference Pressure** | 压力相关二元扩散（式 12.91）的参考压力 $P_{ref}$：下拉选 constant 并输入与 Binary Diffusivity 对应的参考压力；选 none 则假设无压力依赖。除 unity Lewis 数模型（其模型中已通过密度变量计入压力依赖）外，对包括用户自定义在内的所有扩散系数方法可用（`#L82055`、`#L82195`） |
| **Boiling Point** | 沸点 $T_{bp}$：达到时启动沸腾速率式 12.101，Fluent 应用 Law 3 并假定液滴温度恒定在 $T_{bp}$；是颗粒从汽化定律转入沸腾定律的温度（`#L82059`）。**多组分颗粒**的组分沸点**只作潜热参考温度**；沸腾始于各组分饱和分压之和达到流体总压，因此饱和蒸气压曲线定义对多组分沸腾至关重要；可用 UDF 定义（`#L82063-#L82065`） |
| **Saturation Vapor Pressure** | 饱和蒸气压 $p_{sat}(T)$，用于汽化 Law 2（式 12.81）；可设随温度函数或 RGP 表；输入不真实时 Fluent 把 $p_{sat}$ 限制在 **0.0 与操作压力之间**；准确蒸气压曲线对汽化模型结果至关重要（`#L82225-#L82227`） |
| **Latent Heat** | 汽化潜热 $h_{fg}$：用于蒸发液滴相变（式 12.93、12.283、12.284、12.301）或燃烧颗粒析出挥发分（式 12.139）；SI 单位 J/kg、英制 Btu/lbm；**按常数处理**；液滴应取**沸点温度下**的潜热值（`#L82207-#L82211`） |
| **Heat of Pyrolysis** | 瞬时热解反应热 $h_{pyrolr}$：蒸发/沸腾物种释放到连续相后可能发生；放热填正、吸热填负；默认 **0** 表示不考虑；用于式 12.508（`#L82197-#L82199`） |
| **Vaporization Temperature** | 汽化温度 $T_{vap}$：引发液滴汽化或燃烧颗粒脱挥发的温度；达到 $T_{vap}$ 前颗粒按 Law 1（式 12.70）被加热；是**建模决定而非离散相物理特性**（`#L82283`） |

## 键值表二：模型选项

| 键（输入） | 取值 / 规则 |
|:--|:--|
| **Vapor-Particle-Equilibrium** | 颗粒表面蒸气浓度算法：**Raoult's law**（式 12.176）、**Peng-Robinson** 真实气体模型（式 12.184）或 UDF（`#L82289`） |
| **Vaporization/Boiling Model** | 定义纯液滴 Law 2 与多组分液滴 Law 7 所用模型（`#L82293`）：**diffusion-controlled（默认）**→式 12.80；**convection/diffusion-controlled**→汽化速率式 12.85、传热式 12.97，**蒸发率高时推荐**，缓慢蒸发时两模型结果相近（`#L82299-#L82301`） |
| Variable Lewis Number Formulation（Model Options） | 选 convection/diffusion-controlled 后可启用：Spalding 传热数用式 12.96，否则式 12.97（`#L82303`） |
| Spalding 传热项平均（TUI） | `define/models/dpm/options/vaporization-heat-transfer-averaging` 按式 12.98 对 convection/diffusion-controlled 的 Spalding 传热项取平均；增大传给液滴的热量，颗粒与气相主体温差大时结果更真实（`#L82305`） |
| Use the Specific Heat of the Evaporating Species in Boiling Law（Model Options） | 两种汽化模型均可选：把沸腾定律式 12.101 的气体热容 $c_{p,\infty}$ 设为注射中所选蒸发组分的比热；convection/diffusion-controlled 且启用 Variable Lewis Number 时**默认选中**，以与式 12.95 的 $B_T$ 表达一致（`#82311`） |
| **Thermolysis Model** | 按热解速率方程把汽化物种从液滴传向主体；**none（默认）**禁用；**single-rate**→Single Rate 对话框给 pre-exponential factor、activation energy（液滴材料式 12.87；多组分式 12.164）；**constant**→给速率常数（液滴式 12.88；多组分 $C_i$ 式 12.165）；**secondary-rate**（仅拉格朗日壁膜）→Secondary Rate 对话框分别给 Particle Thermolysis Rate（$A_{particle}$、$E_{particle}$）与 Film Thermolysis Rate（$A_{film}$、$E_{film}$），用于液滴+膜式 12.87 或多组分+膜式 12.164。多组分颗粒的 Thermolysis 模型按各液滴材料分别设定；SCR 典型应用推荐对尿素-水颗粒混合物中 urealiquid 组分用 single-rate（`#L82251-#L82269`） |
| **Volatile Component Fraction** | $f_{v0}$：可通过 Law 2 和/或 Law 3 汽化的液滴质量份额；燃烧颗粒为可通过 Law 4 析出的挥发分质量份额；液滴中不挥发部分假定与蒸发部分**不相溶**（`#L82313-#L82317`） |

## 未定项

- 原文对 "Thermophoretic Coefficient" 等下述其他输入分列于 [[FluentDPM-颗粒热物性与平均系数速查]]；Thermolysis 模型下拉中 "none（默认）" 的默认值在 `#L82267` 明文给出。
- 原文若干符号因 OCR 缺失（如 $\alpha_Y$ 段 "enter a value" 后的值、Thermolysis 单速率系数下标），以文字定义为准。

## 相关

- [[FluentDPM-各颗粒类型物性输入对照表]]：五类颗粒分别用哪些物性、进哪条公式。
- [[FluentDPM-物性平均系数默认值与启用条件]]：αY、αT 的默认与补填要求。
- [[FluentDPM-颗粒热物性与平均系数速查]]：Cp、Density、发射率等。
- [[FluentDPM-燃烧与脱挥发物性选项速查]]：燃烧、脱挥发模型选项。
