---
type: concept
title: FluentDPM-燃烧与脱挥发物性选项速查
question: Fluent 燃烧颗粒材料中 Combustion Model 与 Devolatilization Model 各下拉有哪些选项、各自要求填写什么参数（对应哪条公式），Burnout Stoichiometric Ratio、Combustible Fraction、Swelling Coefficient、React. Heat Fraction Absorbed by Solid 等项含义为何？
description: 依据 Fluent 2024 R2 用户指南 §24.7.2.2（P-04 查表页）：Combustion Model 有 diffusion-limited（默认）、kinetics/diffusion-limited、intrinsic-model、multiple-surface-reactions 四选项并各要求 C1/C2/孔结构等参数；
aliases: [Combustion Model, Devolatilization Model, Burnout Stoichiometric Ratio, Combustible Fraction, Swelling Coefficient, Heat of Reaction for Burnout, React. Heat Fraction Absorbed by Solid, lowest-volatiles-mass-fraction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.7
    lines: "#L82069-#L82117"
related: ["[[FluentDPM-蒸发扩散与相变物性参数速查]]", "[[FluentDPM-颗粒热物性与平均系数速查]]", "[[FluentDPM-各颗粒类型物性输入对照表]]", "[[FluentDPM-离散相材料类型与注射先行规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-燃烧与脱挥发物性选项速查

> 覆盖：《Ansys Fluent User's Guide》§24.7（#L81840-#L82344）。页型：P-04 查表页。

## 查询对象与口径

查询对象为燃烧颗粒材料在 Create/Edit Materials 对话框中的表面燃烧（Law 5）与脱挥发（Law 4）相关输入及下拉选项（`#L82069-#L82233`）。公式编号均指 Fluent Theory Guide。各下拉所选对话框多为**模态对话框**，必须立即处理完才能继续定义其余物性（`#L82089`、`#L82185`）。

## 键值表一：燃烧（Law 5）输入

| 键（输入） | 含义 / 取值 / 公式 |
|:--|:--|
| **Burnout Stoichiometric Ratio** | 燃尽反应化学计量需求 $S_b$（式 12.145），以单位质量焦炭所需氧化剂质量计（`#L82071`） |
| **Combustible Fraction** | 煤颗粒中焦炭质量分数 $f_{comb}$，即初始燃烧颗粒在表面反应（Law 5，式 12.144）中反应掉的份额（`#L82075`） |
| **Heat of Reaction for Burnout** | 表面焦炭燃烧反应（Law 5，式 12.145）放出的热量；以单位质量焦炭消耗的放热量（如 J/kg 焦炭）给（`#L82203`）。**multiple-surface-reactions 模型下此项不再在 Create/Edit Materials 中可用**，改由颗粒表面反应计算（`#L82115`） |
| **React. Heat Fraction Absorbed by Solid** | 参数 $f_h$（式 12.159），控制反应热在颗粒与连续相间的分配；**默认 0 表示全部反应热释放给连续相**（`#L82215`） |
| **Reaction Model** | 仅反应性多组分颗粒出现：可选 multicomponent-reactions 或 none（`#L82221`） |
| **Swelling Coefficient** | 系数 $C_{sw}$（式 12.138），控制脱挥发（Law 4）期间煤颗粒溶胀；**默认 1 表示粒径不变**；可用 UDF（`#L82229-#L82233`） |

## 键值表二：Combustion Model 下拉（表面焦炭燃烧 Law 5 的模型版本，`#L82077-#L82117`）

| 选项 | 说明与必填参数 |
|:--|:--|
| **diffusion-limited（默认）** | 上面定义的二元扩散系数用于式 12.146（`#L82081-#L82083`） |
| **kinetics/diffusion-limited** | 弹出模态 **Kinetics/Diffusion-Limited Combustion Model** 对话框：Mass Diffusion Limited Rate Constant $C_1$（式 12.147）、Kinetics Limited Rate Pre-exponential Factor $C_2$（式 12.148）、Kinetics Limited Rate Activation Energy（式 12.148，md 中符号缺失）（`#L82087`） |
| **intrinsic-model** | 弹出模态 **Intrinsic Combustion Model** 对话框：$C_1$（式 12.147）、Kinetics Limited Rate Pre-exponential Factor $A_i$（式 12.157）、Kinetics Limited Rate Activation Energy $E_i$（式 12.157）、Char Porosity（式 12.154）、Mean Pore Radius $\bar r_p$（式 12.156）、Specific Internal Surface Area $A_g$（式 12.151、12.153）、Tortuosity（式 12.154）、Burning Mode $\alpha$（式 12.158）（`#L82093`） |
| **multiple-surface-reactions** | 弹出 Multiple Surface Reactions 提示框，提示打开 Reactions 对话框检查/修改颗粒表面反应（见 §7.2 of that guide；原文 p. 2390/2442）；若尚未定义任何颗粒表面反应必须立即定义；仅当 Species Model 对话框的 Reactions 启用 **Particle** 选项时可用（`#L82101`、`#L82111-#L82117`）。子选项：**Composition Dependent Specific Heat**（输入 cp 仅用于挥发分+灰分；焦炭 cp 按表面物种 cp 质量加权；颗粒 cp 按焦炭与挥发+灰分质量平均）；**Composition Dependent Density**（输入 density 仅用于挥发分+灰分；焦炭密度按表面物种密度体积加权；颗粒密度按焦炭与挥发+灰分体积加权）（`#L82105-#L82109`） |

## 键值表三：Devolatilization Model 下拉（脱挥发 Law 4，`#L82155-#L82191`）

| 选项 | 说明与必填参数 |
|:--|:--|
| **constant（默认）** | 恒定速率脱挥发模型（式 12.107），在列表下方填速率常数 $A_0$（`#L82161-#L82163`） |
| **single rate** | 模态 Single Rate Model 对话框：Pre-exponential Factor $A_\nu$、Activation Energy $E$，用于式 12.109（`#L82167-#L82169`） |
| **two-competing-rates** | 模态 Two Competing Rates Model 对话框：对 First Rate 与 Second Rate 分别给 Pre-exponential Factor（$A_1$ 式 12.111、$A_2$ 式 12.112）、Activation Energy（$E_1$ 式 12.111、$E_2$ 式 12.112）、Weighting Factor（$\alpha_1$、$\alpha_2$ 式 12.113）（`#L82173-#L82177`） |
| **cpd-model** | 模态 CPD Model 对话框：Initial Fraction of Bridges in Coal Lattice $p_0$（式 12.124）、Initial Fraction of Char Bridges $c_0$（式 12.123）、Lattice Coordination Number（式 12.135，md 中符号缺失）、Cluster Molecular Weight $M_{w,1}$（式 12.135）、Side Chain Molecular Weight $M_{w,\delta}$（式 12.134）（`#L82179-#L82183`） |

## 相关附加输入与默认值

- **挥发分质量分数下限**：默认 **0.01**；可用 TUI 降低：`define/models/dpm/options/lowest-volatiles-mass-fraction`（`#L82189-#L82191`）。
- **Latent Heat**（燃烧颗粒析出挥发分用，式 12.139）与 **Heat of Pyrolysis** 见 [[FluentDPM-蒸发扩散与相变物性参数速查]]（`#L82197-#L82211`）。

## 未定项

- 式 12.148 的活化能符号、式 12.135 的配位数符号在原文 md 中缺失（`#L82087`、`#L82181`），未补猜。

## 相关

- [[FluentDPM-各颗粒类型物性输入对照表]]：表 24.3/24.4 汇总。
- [[FluentDPM-蒸发扩散与相变物性参数速查]]：蒸发与相变物性。
- [[FluentDPM-颗粒热物性与平均系数速查]]：Cp、Density 等。
