---
type: concept
title: Fluent通量报告-反应之外各模型源项与相归属速查
question: Fluent 通量报告中的 DPM、多相、势方程与其它体积源项分别以什么报告项出现，各相报告与 mixture 报告如何取舍？
description: §41.4.3–§41.4.7：DPM 通量项含 Mass、Enthalpy、Sensible Enthalpy、Radiation Source。多相逐相报告把相间传递计为各相不平衡，总体平衡看 mixture；势方程含 Electric Current Rate 与 Joule Heating Source，辐射为 Net Radiation Source，未单列体积源表现为不平衡。
aliases: [DPM Mass Source, DPM Enthalpy Source, DPM Radiation Source, Multiphase Flux Reporting, Electric Current Rate, Net Radiation Source, 通量报告源项]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.4.3–§41.4.7 Flux Reporting for DPM / Multiphase / Potential / Other Sources
  lines: "#L117708-#L117831"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent通量报告-总热与显热口径及化学反应热源]]", "[[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]", "[[FluentFluxReports-报告项启用条件速查]]", "[[Fluent通量报告-压力功与黏性功适用条件]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent通量报告-反应之外各模型源项与相归属速查

## 查询对象与口径

本页查 §41.4.3–§41.4.7 中**反应流之外**的通量报告项/口径：DPM、多相流、势方程（电势/电流）、辐射与其它体积源项。各报告项是否出现取决于所启用的物理模型；通量报告只对**边界**求和（用户创建的内部面不计入，见 [[FluentFluxReports-报告项启用条件速查]]）。化学反应的总热/显热拆分另见 [[Fluent通量报告-总热与显热口径及化学反应热源]]。

## DPM 相关报告项（§41.4.3 #L117708-#L117732）

| 报告项/做法 | 含义与口径 | 启用条件/备注 | 出处 |
|---|---|---|---|
| **DPM Mass Source** | 离散相与连续相之间有质量交换时，DPM 源项通量 | DPM 质量源项 | #L117716-#L117720 |
| **DPM Enthalpy Source** | 颗粒与连续相的焓交换源项 | 含传热的 DPM | #L117716-#L117720 |
| **DPM Sensible Enthalpy Source** | 颗粒与连续相的**显焓**交换源项 | 与总焓口径区分；反应 DPM 中颗粒反应（如焦炭燃烧 char combustion）的反应热计入此项 | #L117716-#L117720、#L117730 |
| **DPM Radiation Source** | 颗粒辐射换热源项：报告值为颗粒**发射减去吸收**的辐射热（emitted − absorbed） | 使用 **P1 或 DO** 辐射模型并启用 **Particle Radiation Interaction** 时出现 | #L117726 |
| **DPM 反应热：Heat of Reaction Source** | 均相气体反应（homogeneous gas reactions）的反应热归入 Heat of Reaction Source | 反应 DPM；与颗粒自身反应（char combustion）归入 DPM Sensible Enthalpy Source 区分 | #L117730 |
| **Lagrangian 壁膜热** | 用 **Wall Film Heat Flux** 的**面积分（surface integral）**求壁膜热；在 **Net Results** 中报告 | 启用 Lagrangian wall film 时 | #L117732 |

## 多相流报告口径（§41.4.4 #L117734-#L117750）

- 多相流通量报告可**逐相**报告，也可报告 **mixture**；选择相或 mixture 的入口在 Flux Reports 对话框（#L117740）。
- **逐相报告**：每相的 **User Source** 按相计入；相间传递（interphase transfer）在单相报告中表现为该相的**不平衡（imbalance）**，而不是被抵消的零（#L117740-#L117742）。
- **总体平衡**：要看整个计算域的总体守恒时用 **mixture** 报告；此时相间传递项在混合总量中抵消（#L117742）。
- **含气相反应的多相流**（#L117746-#L117748）：
  - 选某一**相**报告时，Heat of Reaction Source 只反映**该相**内的非均相/气相反应；
  - 选 **mixture** 报告时，Heat of Reaction Source 为**所有相中气相反应之和**，并加上**非均相反应**（heterogeneous reactions）的反应热。

## 势方程（电势/电流）报告（§41.4.6 #L117808-#L117820）

| 报告项 | 口径 | 条件 | 出处 |
|---|---|---|---|
| **Electric Current Rate** | 电流率（electric current rate）通量报告 | 启用势方程/电模型时 | #L117816-#L117818 |
| **Joule Heating Source** | 焦耳热源项；在能量方程中计入焦耳热时，报告中**单独列出**焦耳热源（Joule Heat Source），并**计入 Net Results** | Potential 模型中启用 **Include Joule Heating in Energy Equation** | #L117816-#L117818 |

## 辐射与其它体积源项（§41.4.7 #L117822-#L117831）

| 项 | 口径 | 出处 |
|---|---|---|
| **Net Radiation Source** | 辐射通量报告项：等于体积内辐射**发射减去吸收**（emitted − absorbed）的净辐射源，以体积分口径报告 | #L117828 |
| **其它未单独列出的体积源项** | 若某体积源项没有在 Flux Reports 中单独报告，则在收敛解中，边界通量的**不平衡量（imbalance）等于该体积源项** | #L117826 |
| **核对含义** | 因此对含体积源项的模型做通量平衡时，不能用“进出口边界通量差为零”判断收敛或守恒；不平衡可能正是未显式列出的体积源项 | #L117822-#L117831 |

## 相关

- [[Fluent通量报告-总热与显热口径及化学反应热源]]
- [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]
- [[FluentFluxReports-报告项启用条件速查]]
- [[Fluent通量报告-压力功与黏性功适用条件]]
