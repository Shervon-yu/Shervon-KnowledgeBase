---
type: concept
title: FluentDPM-各颗粒类型物性输入对照表
question: Fluent 离散相五类颗粒（惰性、液滴、燃烧颗粒 Laws 1–4、燃烧颗粒 Law 5、多组分颗粒 Law 7）各自需要输入哪些物性，每项物性进入 Theory Guide 的哪条公式？
description: 依据 Fluent 2024 R2 用户指南 §24.7.1 表 24.1–24.5（P-04 查表页，sources 覆盖 §24.7 整节）：按惰性、液滴、燃烧颗粒（Law 1–4 及 Law 5 表面燃烧）、多组分颗粒（Law 7）五类列出物性输入及其在 Theory Guide 的公式编号（如密度→式12.1，导热系数→式12.12/12.295 等。
aliases: [Table 24.1, Table 24.2, Table 24.3, Table 24.4, Table 24.5, DPM property inputs, discrete phase material properties list]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.7
    lines: "#L81840-#L82344"
related: ["[[FluentDPM-离散相材料类型与注射先行规则]]", "[[FluentDPM-蒸发扩散与相变物性参数速查]]", "[[FluentDPM-燃烧与脱挥发物性选项速查]]", "[[FluentDPM-颗粒热物性与平均系数速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-各颗粒类型物性输入对照表

> 覆盖：《Ansys Fluent User's Guide》§24.7（#L81840-#L82344）。页型：P-04 查表页。

## 查询对象与口径

查询对象为 Fluent 离散相建模所需的物性输入（Create/Edit Materials 对话框中的离散相材料属性），按 Set Injection Properties 所选 Particle Type 与所用模型区分。口径：表 24.1–24.5 摘要（`#L81852-#L81978`）给出每类颗粒**用哪些输入、进入哪条 Theory Guide 公式**；各输入的文字定义见 §24.7.2.2（`#L82039-#L82344`，另见 [[FluentDPM-蒸发扩散与相变物性参数速查]]、[[FluentDPM-颗粒热物性与平均系数速查]]、[[FluentDPM-燃烧与脱挥发物性选项速查]]）。下文 "式 x.y" 均指 Fluent Theory Guide。

## 表一：惰性颗粒（表 24.1，`#L81854-#L81863`）

| 物性 | 进入的公式 |
|:--|:--|
| density 密度 | 式 12.1 |
| specific heat 比热 | 式 12.70、式 12.294 |
| thermal conductivity 导热系数 | 式 12.12、式 12.295 |
| particle emissivity 颗粒发射率 | 式 12.70 |
| particle scattering factor 颗粒散射因子 | 式 5.73 |
| thermophoretic coefficient 热泳系数 | 式 12.11 |

## 表二：液滴颗粒（表 24.2，`#L81865-#L81896`）

| 物性 | 进入的公式 |
|:--|:--|
| density | 式 12.1 |
| specific heat | 式 12.93、式 12.294 |
| thermal conductivity | 式 12.12、式 12.295 |
| viscosity 黏度 | 式 12.402 |
| latent heat 潜热 | 式 12.93、式 12.283、式 12.284、式 12.301 |
| vaporization temperature 汽化温度 | 式 12.78 |
| boiling point 沸点 | 式 12.78、式 12.99 |
| volatile component fraction 挥发分份额 | 式 12.79、式 12.100 |
| binary diffusivity 二元扩散系数 | 式 12.83、式 12.276 |
| diffusivity reference pressure 扩散参考压力 | 式 12.91 |
| saturation vapor pressure 饱和蒸气压 | 式 12.81 |
| heat of pyrolysis 热解热 | 式 12.508 |
| droplet surface tension 液滴表面张力 | 式 12.371、式 12.401 |
| particle emissivity | 式 12.93、式 12.104 |
| particle scattering factor | 式 5.73 |
| composition averaging coefficient 组分平均系数 | 式 12.186 |
| temperature averaging coefficient 温度平均系数 | 式 12.185 |
| Thermolysis model 热解速率模型（子项见下） | — |
| ├ single-rate：pre-exponential factor、activation energy | 式 12.87（droplet 材料）或式 12.164（multicomponent 颗粒） |
| └ constant：rate constant | 式 12.88（droplet 材料）或式 12.165（multicomponent 颗粒） |

## 表三：燃烧颗粒 Law 1–4（表 24.3，`#L81898-#L81936`）

| 物性 | 进入的公式 |
|:--|:--|
| density | 式 12.1 |
| specific heat | 式 12.70 |
| thermal conductivity | 式 12.12 |
| latent heat | 式 12.510 |
| vaporization temperature | 式 12.105 |
| volatile component fraction | 式 12.106 |
| swelling coefficient 膨胀系数 | 式 12.138 |
| burnout stoichiometric ratio 燃尽化学计量比 | 式 12.145 |
| combustible fraction 可燃份额 | 式 12.144 |
| heat of reaction for burnout 燃尽反应热 | 式 12.159 |
| fraction of reaction heat given to solid 给固相的反应热份额 | 式 12.159 |
| particle emissivity | 式 12.139、式 12.159 |
| particle scattering factor | 式 5.73 |
| thermophoretic coefficient | 式 12.11 |
| devolatilization model 脱挥发模型（子项见下） | — |
| ├ law 4, constant rate → constant | 式 12.107 |
| ├ law 4, single rate → pre-exponential factor、activation energy | 式 12.108 |
| ├ law 4, two rates → pre-exponential factors、activation energies、weighting factors | 式 12.111、12.112；权重因子式 12.113 |
| └ law 4, CPD → initial fraction of bridges in coal lattice、initial fraction of char bridges、lattice coordination number、cluster molecular weight、side chain molecular weight | 依次为式 12.124、12.123、12.135、12.135、12.134（后一项原文表 24.3 公式栏截断，数值见 §24.7.2.2 正文 `#L82181`） |

## 表四：燃烧颗粒 Law 5 表面燃烧（表 24.4，`#L81938-#L81964`）

| 子模型/物性 | 进入的公式 |
|:--|:--|
| law 5, diffusion rate → binary diffusivity；diffusivity reference pressure | 式 12.146；式 12.91 |
| law 5, diffusion/kinetic rate → mass diffusion limited rate constant；kinetics limited rate pre-exp. factor；kinetics limited rate activation energy | 式 12.147；式 12.148；式 12.148 |
| law 5, intrinsic rate → mass diffusion limited rate constant；kinetics limited rate pre-exp. factor；kinetics limited rate activation energy；char porosity；mean pore radius；specific internal surface area；tortuosity；burning mode | 式 12.147；式 12.157；式 12.157；式 12.154；式 12.156；式 12.151、式 12.153；式 12.154；式 12.158 |

## 表五：多组分颗粒 Law 7（表 24.5，`#L81966-#L81977`）

| 物性 | 进入的公式 |
|:--|:--|
| mixture species 混合物种 | selected droplets for components |
| density | 式 12.1 |
| specific heat | 式 12.168、式 12.294 |
| thermal conductivity | 式 12.12、式 12.295 |
| vapor particle equilibrium 汽-粒平衡 | 式 12.162 |
| thermophoretic coefficient | 式 12.11 |
| composition averaging coefficient | 式 12.186 |
| temperature averaging coefficient | 式 12.185 |

## 未定项

- 表 24.3 最后一行 "side chain molecular weight in" 的公式号在原文表中缺失（正文 `#L82181` 给出式 12.134），已按正文补注。
- 各热解/汽化速率常数的具体默认值不在本节给出，原文让读者参见 Theory Guide 与材料对话框（`#L82159-#L82270`）。

## 相关

- [[FluentDPM-离散相材料类型与注射先行规则]]：物性输入所属的四类材料及创建前提。
- [[FluentDPM-蒸发扩散与相变物性参数速查]]、[[FluentDPM-颗粒热物性与平均系数速查]]、[[FluentDPM-燃烧与脱挥发物性选项速查]]：各输入的语义、取值与默认值。
