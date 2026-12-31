---
type: concept
title: FluentDPM-热量能量与质量传递汇总字段
question: DPM 汇总报告的 Elapsed Time、Mass Transfer Summary、Energy Transfer Summary 各列是什么含义；稳态与非稳态分别报告热率还是时间积分能量，正负号怎么规定，耦合计算中总净热量变化如何用来判断两相耦合是否收敛？
description: 依据 Fluent 2024 R2 用户指南 §24.9.3.2–24.9.3.5（P-01 断言页）：稳态报热率 H_p 与 Change of Heat，非稳态报时间积分能量 E_p=∫H_p dt（式24.22）与 Change of Energy；Change of Heat 为正表示热从连续相被颗粒吸收，为负表示颗粒向连续相放热；
aliases: [Energy Transfer Summary, Mass Transfer Summary, Change of Heat sign, Equation 24.22, DPM Sensible Enthalpy Source balance]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L82972-#L83082"
related: ["[[FluentDPM-轨迹汇总报告设置与存储规则]]", "[[FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分]]", "[[FluentDPM-轨迹归宿类型速查]]", "[[FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-热量能量与质量传递汇总字段

> 覆盖：《Ansys Fluent User's Guide》§24.9.3.2–§24.9.3.5.1（#L82972-#L83095）。页型：P-01 断言页。

## 单点断言

DPM 汇总报告的**能量传递**中，**Change of Heat 为正表示热量由连续相流出并被颗粒吸收，为负表示颗粒向连续相释放热量**；稳态报告热率 $H_p$，非稳态报告时间积分能量 $E_p$；耦合计算中总净热量变化应与全部流体单元 DPM Sensible Enthalpy Source 之和的相反值平衡，否则表示两相耦合未收敛（`#L83076`、`#L83080-#L83082`、`#L83147`）。

## 依据

### 1. 轨迹时间（§24.9.3.2，`#L82972-#L82978`）

- Number 列：每种归宿的颗粒数；经不同 zone 逃逸或滞留的颗粒算不同归宿，分列（`#L82974`）。
- Min、Max、Avg、Std Dev：颗粒在域内停留（逃逸/中止/蒸发/滞留前）的轨迹耗时最小、最大、平均与标准差（`#L82974-#L82978`）。
- 报告右侧给出耗时最小与最大轨迹的注射名与索引（可能需滚动查看）（`#L82978`）。

### 2. 质量传递汇总（§24.9.3.3，`#L82980-#L82984`）

- 对全部液滴或燃烧颗粒按归宿报告总初始、终止质量流量及变化（Initial、Final、Change 列），据此可知从颗粒传给连续相的质量（`#L82982`）。
- 非稳态追踪：报告的是已到达该归宿的颗粒流在**当前流动时刻的时间积分质量流量**；**不含仍在域内被追踪的颗粒**（`#L82984`）。

### 3. 能量传递汇总（§24.9.3.4，`#L82986-#L82988`）

- 报告颗粒传给连续相的热量；分两节：稳态为 **Heat Rate** 与 **Change of Heat**；非稳态颗粒追踪为 **Energy** 与 **Change of Energy**（`#L82988`）。
- Heat Rate/Energy 节对所有颗粒类型相同；另一节报告各传递过程引起的热量变化，随颗粒类型而异（`#L82988`）。
- 稳态：按归宿列颗粒流的热率与热量变化；非稳态：列已到达某归宿的流的时间积分热率与变化，不含仍在域内追踪的颗粒（`#L82988`）。

### 4. 热率与能量口径（§24.9.3.5，`#L82990-#L83082`）

- 各归宿颗粒的总初始、终止热含量列于 Initial、Final（`#L82992`）；颗粒热含量 $H_p$ 按惰性/液滴/燃烧/多组分公式计算，见 [[FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分]]。
- **正负号**：Change of Heat 为**正**：热量从连续相被排出并被颗粒吸收；为**负**：热量从颗粒释放给连续相（`#L83076`）。
- **分量**：Sensible heat 对所有颗粒类型报告；Latent heat 对液滴、燃烧、多组分颗粒报告；heat of Reaction 仅对燃烧颗粒报告；Total change = 颗粒流初始态与终止态之差（`#L83076`）。
- **时间积分能量（式 24.22，`#L83080-#L83082`）**：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $E_P = \displaystyle\int_0^{t_s} H_P(t)\,dt$ | （24.22） |
| **文字式** | $\text{能量}_{P} = \displaystyle\int_{0}^{t_s} \text{热率}_{P}(t)\,dt$ |  |

其中 $E_P$ 为从时刻 0 到当前流动时刻 $t_s$（原文上限印作 $ts$）的时间积分能量，$H_P(t)$ 为颗粒流热率随时间函数；原文对非稳态追踪报告该积分能量（`#L83080-#L83082`）。稳态则报告热率 $H_p$（`#L83080`）。

### 5. 耦合收敛自检（§24.9.3.5.1 Important，`#L83147`）

- 耦合计算中，对**所有稳态流动类型**，Energy Transfer Summary 报告的 Total Net Change of Heat 应与**全部流体单元 DPM Sensible Enthalpy Source 之和的相反数**平衡。
- 若不平衡：说明耦合离散—连续相计算**尚未收敛**，需要**更多 DPM 相迭代**。

### 6. 重要例外（`#L83048`）

- **多表面反应模型（multiple surface reactions model）不提供报告的 Heat Rate 节**（"The Heat Rate section of the report is not provided for the multiple surface reactions model"）。

## 相关

- [[FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分]]：$H_p$ 的式 24.15–24.21。
- [[FluentDPM-汇总报告附加段-燃烧多组分与再注入]]：燃烧/多组分附加上报。
- [[FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径]]：DPM Sensible Enthalpy Source 等源项变量。
