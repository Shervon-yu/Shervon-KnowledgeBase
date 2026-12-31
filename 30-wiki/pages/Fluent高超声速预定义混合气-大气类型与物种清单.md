---
type: concept
title: Fluent高超声速预定义混合气-大气类型与物种清单
question: Fluent 为高超声速有限速率化学提供了哪些预定义混合气材料，各含哪些物种、对应什么大气与机理，以及单温/双温模型的默认物性方法是什么？
description: §17.3：Fluent 按地球、火星/金星、土卫六列出高超声速预定义混合气与物种；超 10000 K 或需解析电离选含离子配方。一温默认 air 用 Gupta 拟合，其他用 kinetic-theory；两温默认 Blottner 与 Eucken。
aliases: [air-5species-park93, air-11species-park93, mars-8species-park, titan-21species-gokcen, 预定义混合气]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.3 Modeling Non-Equilibrium Gas Dissociation Using Finite Rate Chemistry
  lines: "#L68071-#L68108"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent高超声速空气解离-Damkohler数与温度区间]]", "[[Fluent组分输运-物种数上限与超限禁用模型]]", "[[Fluent双温模型-启用流程与物性混合律设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent高超声速预定义混合气-大气类型与物种清单

## 预定义混合气材料

Fluent 提供以下预定义 mixture materials，用于高超声速有限速率化学建模（§17.3 #L68075-#L68105）：

| 适用大气 | 混合气名称 | 包含物种 | 机理/使用提示 |
|---|---|---|---|
| 地球（低温段） | air-2species-nitrogen | N2、N | 氮解离反应；常用于工质为纯氮的实验（#L68081） |
| 地球 | air-5species-park93 | N2、O2、NO、N、O | Park 93 机理；手册称低于 10,000 K 时使用该空气混合气足够（#L68079-#L68083） |
| 地球（弱电离） | air-11species-park93 | N2、O2、NO、N、O、N2+、O2+、NO+、N+、O+、e- | Park 93 机理；流动温度超过 10,000 K 可弱电离时推荐（#L68085-#L68087） |
| 地球（弱电离） | air-11species-gupta | 同上 11 种 | Gupta 机理；用于弱电离（#L68089） |
| 火星/金星 | mars-5species-mckenzie | CO、O2、C、O、CO2 | Mckenzie 机理（#L68093） |
| 火星/金星 | mars-8species-park | CO、O2、C、O、CO2、N2、N、NO | Park 机理（#L68095） |
| 火星/金星（电离） | mars-venus-16species-johnston | CO2、CO、N2、O2、NO、C、N、O、CN、C2、C+、O+、NO+、O2+、CO+、e- | Johnston 机理；若需解析电离则用此（#L68099） |
| 土卫六（Titan） | titan-13species-gokcen | CH4、CH3、CH2、CH、C2、H2、CN、NH、HCN、N、C、H、N2 | Gokcen 机理（#L68103） |
| 土卫六（电离） | titan-21species-gokcen | N2、CH4、CH3、CH2、CH、C2、H2、CN、NH、HCN、N、C、H、Ar、N2+、CN+、N+、C+、H+、Ar+、e- | Gokcen 机理；若需解析电离则用此（#L68105） |

## 单温/双温模型的默认物性方法

- **单温（one-temperature）模型**：空气类混合气默认 `gupta-curve-fit`；其他混合气默认 `kinetic-theory`（#L68107）。
- **双温（two-temperature）模型**：所有混合气默认 `blottner-curve-fit` 与 `eucken-relation`（#L68107）。
- 这些混合气均可用于单温与双温模型（#L68107）。

## 边界

- 表中物种名按手册原样书写（如上标离子 N2+ 即 N₂⁺）；e- 为电子。
- 手册 §17.10.2 曾把火星 8 物种混合气写作 `mars-8species-park93`，而 §17.3 清单写 `mars-8species-park`；本表按 §17.3 的正式预定义混合气清单记录，原文差异见 B15-report 待决问题。

## 相关

- [[Fluent高超声速空气解离-Damkohler数与温度区间]]
- [[Fluent双温模型-启用流程与物性混合律设置]]
- [[Fluent组分输运-物种数上限与超限禁用模型]]
- [[Ansys Fluent User's Guide]]
