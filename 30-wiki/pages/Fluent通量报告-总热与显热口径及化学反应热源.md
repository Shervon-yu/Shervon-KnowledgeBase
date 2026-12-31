---
type: concept
title: Fluent通量报告-总热与显热口径及化学反应热源
question: Fluent 反应流通量报告中 Total Heat 与 Total Sensible Heat 有何不同，Heat of Reaction Source 在体积反应与非预混模型中如何取得？
description: §41.4.2：体积反应时 Total Heat 报告含生成焓的总焓并守恒，Total Sensible Heat 按显焓定义不守恒；Heat of Reaction Source 为放热正、吸热负，体积反应中单独报告，非预混/部分预混中可用净 Total Heat 减净 Total Sensible Heat 求总反应热。
aliases: [Total Heat, Total Sensible Heat, Heat of Reaction Source, 反应流通量报告, 总热与显热]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.4.2 Flux Reporting for Reacting Flows
  lines: "#L117684-#L117706"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]", "[[FluentFluxReports-报告项启用条件速查]]", "[[Fluent通量报告-压力功与黏性功适用条件]]", "[[Fluent传热后处理-热平衡与平均换热系数报告]]", "[[Fluent二维与轴对称积分量-单位深度与弧度口径]]", "[[Fluent通量报告-反应之外各模型源项与相归属速查]]", "[[Fluent边界通量报告-41.4通用选项与模型分支总览]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent通量报告-总热与显热口径及化学反应热源

## 单点断言

在反应流的通量报告中，**Total Heat 与 Total Sensible Heat 不是同一个能量口径**：存在体积反应时 Total Heat 计及总焓（包含生成焓），而 Total Sensible Heat 按显焓定义（Eq 5.5，不含生成焓）；因此两者中只有总焓口径用于守恒的热平衡，显热通量平衡会出现 Heat of Reaction Source 项（§41.4.2 #L117684-#L117706）。

## 两种总热报告

| 报告项 | 是否含生成焓 | 守恒性 | 适用/含义 |
|---|---|---|---|
| **Total Heat** | 含（总焓口径） | 守恒 | 当存在体积反应时，报告总焓；可用于边界热平衡核对（§41.4.2） |
| **Total Sensible Heat** | 不含（仅显焓，按 Eq 5.5） | **不守恒** | 体积反应产生的化学能不计入显热；与 Total Heat 的差对应反应热项（§41.4.2） |

- 这里的结论限定在**化学反应流**的 Flux Report（§41.4.2）；非反应流的 Total Heat/Sensible Heat 口径与边界选项见 [[FluentFluxReports-报告项启用条件速查]]、[[Fluent通量报告-压力功与黏性功适用条件]]。
- 热量的面积分/体积分及平均换热系数口径见 [[Fluent传热后处理-热平衡与平均换热系数报告]]，本页只处理反应热源拆分。

## Heat of Reaction Source 的口径

- **单独报告**：Heat of Reaction Source 是一个单独报告的通量项（**放热时为正、吸热时为负**）（§41.4.2 #L117686-#L117704）。
- **体积反应（volumetric reactions）**：Total Heat 中包含生成焓，因此 Total Heat 守恒；而 Total Sensible Heat 使用式 5.5 的显热定义，不计生成焓，因此不守恒；两者的差异归入 Heat of Reaction Source（§41.4.2 #L117686-#L117690）。
- **非预混/部分预混燃烧模型**：总反应热源可由净总热与净显热之差得到：`净 Total Heat − 净 Total Sensible Heat`，即 Heat of Reaction Source（§41.4.2）。
- 手册还指出 **Heat of Reaction 场函数（field function）不可用**；需要反应热时用通量报告中的 Heat of Reaction Source 或上述差值，而不是在变量列表中找该场函数（§41.4.2 #L117704）。

## 核对步骤

1. 在 Flux Report 的报告项列表中同时选中 **Total Heat** 与 **Total Sensible Heat**（以及需要时 Heat of Reaction Source），按 §41.4.2 口径解读（#L117684-#L117706）。
2. 做全计算域热平衡时，反应流优先用 **Total Heat**（含生成焓的守恒口径）；若用 Total Sensible Heat，必须把 Heat of Reaction Source 显式计入，否则不平衡不是网格/边界误差而是口径遗漏（§41.4.2）。
3. 其他通量项（辐射、DPM、多相、势方程源项等）的拆分见 [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]] 及 §41.4 其他小节。

## 相关

- [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]
- [[FluentFluxReports-报告项启用条件速查]]
- [[Fluent通量报告-压力功与黏性功适用条件]]
- [[Fluent传热后处理-热平衡与平均换热系数报告]]
- [[Fluent通量报告-反应之外各模型源项与相归属速查]]
