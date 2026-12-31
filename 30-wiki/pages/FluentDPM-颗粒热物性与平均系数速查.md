---
type: concept
title: FluentDPM-颗粒热物性与平均系数速查
question: Fluent 离散相材料的 Cp、Density、Thermal Conductivity、Thermophoretic Coefficient、Droplet Surface Tension、Viscosity、Particle Emissivity、Particle Scattering Factor 各是什么、何时出现、有哪些默认/推荐值与限制？
description: 依据 Fluent 2024 R2 用户指南 §24.7.2.2（P-04 查表页）：Cp 可随温度变化、多组分颗粒为液滴组分质量加权；Density 是质量密度而非体积密度、多组分颗粒体积加权、可压缩流可选用可压缩液体法，溶胀燃烧颗粒脱挥发阶段暂停温度相关密度并以输入定初始直径 d_p,0；导热系数按常数处理（W/m·K 或 Btu/ft-h-F）；热泳系数默认 Talbot 表达式；
aliases: [Cp, Density, Thermal Conductivity, Thermophoretic Coefficient, Droplet Surface Tension, Viscosity, Particle Emissivity, Particle Scattering Factor]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.7
    lines: "#L82133-#L82149"
related: ["[[FluentDPM-物性平均系数默认值与启用条件]]", "[[FluentDPM-蒸发扩散与相变物性参数速查]]", "[[FluentDPM-各颗粒类型物性输入对照表]]", "[[FluentDPM-燃烧与脱挥发物性选项速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-颗粒热物性与平均系数速查

> 覆盖：《Ansys Fluent User's Guide》§24.7（#L81840-#L82344）。页型：P-04 查表页。

## 查询对象与口径

查询对象为 Create/Edit Materials 对话框中颗粒的比热、密度、导热系数、热泳系数、表面张力、黏度、辐射相关及平均系数输入（`#L82133-#L82343`）。面板项随 Particle Type 与所用模型出现/消失（`#L82041-#L82043`）；多数项可下拉选随温度函数或 UDF（DEFINE_DPM_PROPERTY）。

## 键值表一：基本热物性

| 键（输入） | 含义 / 取值 / 限制 |
|:--|:--|
| **Cp** | 颗粒比热 $c_p$；可选随温度函数；多组分颗粒可按液滴各组分比热**质量加权**计算；可用 UDF（`#L82133-#L82137`）。用 multiple-surface-reactions 燃烧模型时可启用 **Composition Dependent Specific Heat**：用户输入只用于挥发分与灰分，焦炭比热由颗粒表面各物种比热**质量加权**平均，颗粒比热再按焦炭与（挥发分+灰分）**质量平均**；表面物种比热须定义在 Mixture 材料对应的流体材料中（`#L82105`、`#L82139`）。连续相用 non-premixed 或 partially-premixed 模型时，颗粒材料所定义比热用于**不挥发/不反应颗粒质量**的比热与焓计算（`#L82141`） |
| **Density** | 颗粒**质量密度**（单位体积离散相质量），非体积密度；可选随温度函数；可压缩流或启用真实气体模型时还可选**可压缩液体密度法**；多组分颗粒可按液滴各组分密度**体积加权**计算；可用 UDF（`#L82143-#L82147`）。**溶胀燃烧颗粒**：脱挥发定律计算期间**暂停温度相关密度**，输入值用于确定脱挥发开始时初始粒径 $d_{p,0}$（式 12.138）（`#L82149`）。用 multiple-surface-reactions 时可启用 **Composition Dependent Density**：输入只用于挥发分与灰分，焦炭密度取表面物种密度**体积加权**平均，颗粒密度再按焦炭与（挥发分+灰分）**体积加权**平均（`#L82109`、`#L82153`） |
| **Thermal Conductivity** | 颗粒导热系数 $k_p$；SI 单位 W/(m·K)，英制 Btu/(ft·h·°F)；Fluent **按常数处理**（`#L82247-#L82249`） |
| **Thermophoretic Coefficient** | 热泳系数 $D_{T,p}$（式 12.11）；仅当 Discrete Phase Model 对话框启用 Thermophoretic Force 时出现；默认 **talbot-diffusion-coeff**（Talbot 表达式），无需输入；可选随温度函数或 UDF（`#L82271-#L82279`） |
| **Composition Averaging Coefficient** | 组分平均系数 $\alpha_Y$（式 12.186）；none=气相主体组分，constant 0–1（1=主体，0=颗粒表面）；**默认与推荐 1/3**；详见专页（`#L82119-#L82131`） |

## 键值表二：仅特定模型出现的输入

| 键（输入） | 出现条件 / 含义 / 默认推荐值 |
|:--|:--|
| **Temperature Averaging Coefficient** | 温度平均系数 $\alpha_T$（式 12.185）；none=气相主体温度；constant 0–1（1=主体，0=颗粒表面）；默认与推荐 1/3（`#L82235-#L82245`，详见专页） |
| **Particle Emissivity** | 颗粒发射率 $\varepsilon_p$；仅当 Discrete Phase Model 启用 P-1 或 discrete ordinates（DO）辐射并打开 **Particle Radiation Interaction** 时定义，用于辐射传热式 12.70、12.93、12.104、12.139、12.159；**推荐值：煤 1.0、灰 0.5**（`#L82319-#L82323`） |
| **Particle Scattering Factor** | 颗粒散射因子 $f_p$（P-1/DO 中颗粒散射，式 5.73）；须启用 Particle Radiation Interaction；**煤燃烧建模推荐 0.9**；启用颗粒对辐射影响后，辐射模型中**连续相的散射将被忽略**；可用 UDF（`#L82327-#L82329`） |
| **Droplet Surface Tension** | 液滴表面张力；当启用 atomizer 注射模型和/或液滴破碎或碰撞模型时须定义；可设随温度函数或 UDF（`#L82335-#L82339`） |
| **Viscosity** | 液滴黏度 $\mu_l$；出现条件同上（雾化器/破碎/碰撞）；可设随温度函数或 UDF（`#L82341-#L82343`） |

## 未定项

- 原文中 "Particle Scattering Factor" 符号 $f_{p'}$、表面张力符号在 md 中缺失（`#L82327`、`#L82339`），以文字名为准。

## 相关

- [[FluentDPM-物性平均系数默认值与启用条件]]：αY、αT 的完整规则。
- [[FluentDPM-蒸发扩散与相变物性参数速查]]：扩散、潜热、蒸气压等。
- [[FluentDPM-燃烧与脱挥发物性选项速查]]：燃烧与脱挥发选项。
