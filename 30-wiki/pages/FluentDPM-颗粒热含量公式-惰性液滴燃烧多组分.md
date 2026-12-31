---
type: concept
title: FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分
question: Fluent 的 DPM 汇总报告中颗粒热含量 H_p 对惰性颗粒、液滴、燃烧颗粒（含湿燃烧 H_w 与干颗粒 H_dry）以及多组分颗粒分别如何定义（式 24.15–24.21），各符号单位是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.9.3.5（P-01 单点断言）：惰性 H_p=m_p∫C_pp dT（24.15）；液滴 H_p=m_p[f_v(−H_lat,ref+H_pyrol)+∫C_pp dT]（24.16）；
aliases: [particle heat content H_p, Equation 24.15, Equation 24.16, Equation 24.19, H_dry, H_w]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L82990-#L83072"
related: ["[[FluentDPM-热量能量与质量传递汇总字段]]", "[[FluentDPM-轨迹汇总报告设置与存储规则]]", "[[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分

> 覆盖：《Ansys Fluent User's Guide》§24.9.3.5（#L82990-#L83072）。页型：P-01 断言页。

## 单点断言

DPM 汇总报告 Heat Rate/Energy 节的颗粒热含量 $H_p$ 按颗粒类型分四套公式：惰性（24.15）、液滴（24.16）、燃烧（24.17–24.19，湿燃烧含 $H_w$）、多组分（24.20–24.21）（`#L82992-#L83072`）。

## 公共符号

- $m_p$：颗粒质量流量（kg/s）（`#L83002`）；$T_p$：颗粒温度（K）（`#L83004`）；$C_{p_p}$：颗粒比热（J/kg/K）（`#L83006`）；$T_{ref}$：焓参考温度（K）（`#L83008`）。
- $H_{lat_{ref}}$：参考条件蒸发潜热（J/kg）（`#L83018`），按 Theory Guide 式 12.509 定义（`#L83020`）；$H_{pyrol}$：热解热（J/kg）（`#L83016`）；$f_v$：挥发分质量分数（`#L83042`）。
- 原文公式 OCR 存在下标重复（如 $C_{p_p}$、$H_{lat_{ref}}$），本页按原文符号照录。

## 一、惰性颗粒（式 24.15，`#L82994-#L83008`）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_p = m_p \displaystyle\int_{T_{ref}}^{T_p} C_{p_p}\,dT$ | （24.15） |
| **文字式** | $\text{颗粒热含量} = \text{颗粒质量流量} \displaystyle\int_{\text{参考温度}}^{\text{颗粒温度}} \text{颗粒比热}\,dT$ |  |

## 二、液滴颗粒（式 24.16，`#L83010-#L83020`）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_p = m_p\left[f_v\left(-H_{lat_{ref}}+H_{pyrol}\right)+\displaystyle\int_{T_{ref}}^{T_p} C_{P_p}\,dT\right]$ | （24.16） |
| **文字式** | $\text{颗粒热含量} = \text{颗粒质量流量}\left[\text{挥发分质量分数}\left(-\text{参考条件蒸发潜热}+\text{热解热}\right)+\displaystyle\int_{\text{参考温度}}^{\text{颗粒温度}} \text{颗粒比热}\,dT\right]$ |  |

注：原文式 24.16 的比热记作 $C_{P_p}$。

## 三、燃烧颗粒（式 24.17–24.19，`#L83022-#L83044`）

总热含量（式 24.17）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_p = H_w + H_{dry}$ | （24.17） |
| **文字式** | $\text{颗粒热含量} = \text{液体物质热含量}+\text{干态燃烧颗粒热含量}$ |  |

-$H_w$：若选 **Wet Combustion**，为蒸发/沸腾液体物质的热含量；否则 $H_w=0$（`#L83026`）。
-$f_w$：燃烧颗粒中液体质量分数；$f_{comb}$：可燃分质量分数（`#L83032`、`#L83044`）；$H_{comb}$：可燃分热值/燃烧热（原文只出现 $H_{comb}$，未单列定义与单位，`#L83038` 上下文）。

湿分热含量（式 24.18，`#L83028-#L83034`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_w = f_w\,m_p\left[\left(-H_{lat_{ref}}+H_{pyrol}\right)+\displaystyle\int_{T_{ref}}^{T_p} C_{p_p}\,dT\right]$ | （24.18） |
| **文字式** | $\text{液体物质热含量} = \text{液体质量分数} \times \text{颗粒质量流量}\left[\left(-\text{参考条件蒸发潜热}+\text{热解热}\right)+\displaystyle\int_{\text{参考温度}}^{\text{颗粒温度}} \text{颗粒比热}\,dT\right]$ |  |

其中 $H_{lat_{ref}}$、$H_{pyrol}$、$C_{p_p}$ 为蒸发液体物质的物性（`#L83034`）。

干态燃烧颗粒热含量（式 24.19，`#L83036-#L83044`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_{dry} = \left(1-f_w\right)m_p\left[f_v\left(-H_{lat_{ref}}\right)+f_{comb}H_{comb}+\displaystyle\int_{T_{ref}}^{T_p} C_{P_p}\,dT\right]$ | （24.19） |
| **文字式** | $\text{干态燃烧颗粒热含量} = \left(1-\text{液体质量分数}\right)\times \text{颗粒质量流量}\left[\text{挥发分质量分数}\left(-\text{参考条件蒸发潜热}\right)+\text{可燃分质量分数}\times\text{可燃分燃烧热}+\displaystyle\int_{\text{参考温度}}^{\text{颗粒温度}} \text{颗粒比热}\,dT\right]$ |  |

## 四、多组分颗粒（式 24.20–24.21，`#L83050-#L83072`）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_p = m_p\displaystyle\sum_i y_i H_{P_i}$ | （24.20） |
| **文字式** | $\text{颗粒热含量} = \text{颗粒质量流量}\displaystyle\sum_{i}\text{组分质量分数}_{i}\times\text{组分热含量}_{i}$ |  |

原文 $y_i$ 的定义行在 md 中缺符号，仅留 "= mass fraction of component i in particle"（`#L83058`），按上下文记作 $y_i$。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_{P_i} = \left[-H_{lat_{ref_i}}+H_{pyrol_i}+\displaystyle\int_{T_{ref}}^{T_p} C_{p_{p_i}}\,dT\right]$ | （24.21） |
| **文字式** | $\text{组分热含量}_{i} = \left[-\text{组分参考条件蒸发潜热}_{i}+\text{组分热解热}_{i}+\displaystyle\int_{\text{参考温度}}^{\text{颗粒温度}} \text{组分比热}_{i}\,dT\right]$ |  |

其中 $H_{pyrol_i}$ 为组分 $i$ 的热解热（J/kg）；$H_{lat_{ref_i}}$ 为组分 $i$ 在参考条件的蒸发潜热（J/kg）；$C_{p_{p_i}}$ 为组分 $i$ 的比热（J/kg/K）（`#L83068-#L83072`）。$H_{P_i}$ 为组分 $i$ 的热含量（`#L83060`）。

## 边界

- 原文重要提示：多表面反应模型不提供报告的 Heat Rate 节（`#L83048`）。
- 本页只给汇总报告口径的热含量定义，不推导 Theory Guide 中潜热与燃烧模型。

## 相关

- [[FluentDPM-热量能量与质量传递汇总字段]]：Change of Heat 正负号、式 24.22、收敛平衡检查。
- [[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]：各类型附加上报字段。
