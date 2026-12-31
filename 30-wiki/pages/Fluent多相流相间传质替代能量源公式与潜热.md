---
type: concept
title: Fluent多相流相间传质替代能量源公式与潜热
question: Fluent 相间传质中 Mass Transfer 与替代能量源如何对应，潜热与相变能量如何写入能量方程？
description: 相间传质的替代能量源闭合公式体系：质量传递率与潜热乘积、显焓差与体积积分，以及后处理潜热变量的含义。
aliases: ["替代能量源", "相间传质潜热", "Mass Transfer能量源"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.10.1
    lines: "#L85721-#L85811"
related: ["[[Fluent多相流相间传质模型]]", "[[Fluent空化模型参数与默认值速查]]", "[[Fluent多相流后处理与算例检查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相流相间传质替代能量源公式与潜热

> 覆盖：《Ansys Fluent User's Guide》（#L85721-#L85811）。页型：P-01 断言页。

## 单点断言
相间传质质量源所携带的能量以潜热（或两相显焓差）形式作为替代能量源进入能量方程，可由后处理潜热变量核对。

### 替代能量源处理（§26.2.10.1，`#L85721-#L85811`）

原敏感焓定义含生成焓，对组分输运与反应可能有问题；VOF 与 Mixture 可用显式传质能量源替代：TUI `solve/set/multiphase-numerics/heat-mass-transfer/alternative-energytreatment?`（`#L85723-#L85727`）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_{energy}=-\dot m L$ | （26.2） |
| **文字式** | $\text{能量源}=\text{－质量传递速率}\times\text{汽化潜热}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $L=\left(h_q^s-h_p^s\right)$ | （26.3） |
| **文字式** | $\text{汽化潜热}=\text{饱和焓}_q-\text{饱和焓}_p$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $h_p^s=h_p^f+\int_{T_{ref,p}}^{T_{sat}}cp_p\,dT$ | （26.4） |
| **文字式** | $\text{饱和焓}_p=\text{生成焓}_p+\int_{\text{参考温度}_p}^{\text{饱和温度}}\text{比热}_p\,dT$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $h_q^s=h_q^f+\int_{T_{ref,q}}^{T_{sat}}cp_q\,dT$ | （26.5） |
| **文字式** | $\text{饱和焓}_q=\text{生成焓}_q+\int_{\text{参考温度}_q}^{\text{饱和温度}}\text{比热}_q\,dT$ |  |

其中 $\dot m$ 为传质速率，$L$ 为汽化潜热，$h^f$ 为生成焓，$cp$ 为比热，$T_{ref}$ 为材料面板所给参考温度，$T_{sat}$ 为饱和温度。若用 tabular-ptl-sat 给饱和温度/汽化压力，则 $L$ 直接取表中值，否则按式 26.3–26.5 计算；对空化与组分传质等不需显式给 $T_{sat}$ 的机制，$T_{sat}$ 取液相参考温度（`#L85731-#L85759`）。

**敏感焓定义对比**：默认式 26.6 $h_p=h_p^f+\int_{T_{ref,p}}^{T_p}cp_p\,dT$；替代式 26.7 $h_p=\int_{T_{ref}}^{T}cp_p\,dT$，$T_{ref}=298.15\ \mathrm{K}$（`#L85761-#L85783`）。替代法在 Phase Interaction... 类下额外提供后处理变量 **Latent Heat**（变量名后附传质机制 ID）；显式处理使潜热源在热流报告中表现为热不平衡，可用 mass transfer rate × latent heat 的自定义场函数做体积积分得到 $\Delta H=\int_V(\sum_{i=1}^N\dot m_i L_i)dV$（式 26.8，`#L85785-#L85809`）。

## 依据
§26.2.10.1 给出的替代能量源公式（26.2–26.8）与显焓对比说明。

## 相关
- [[Fluent多相流相间传质模型]]
- [[Fluent空化模型参数与默认值速查]]
- [[Fluent多相流后处理与算例检查]]
- [[Ansys Fluent User's Guide]]
