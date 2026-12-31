---
type: concept
title: FluentICEMCFD质量-0至2取值与换算
question: Fluent 的 ICEM CFD Quality 质量度量如何换算为报告值，0、1、2 各对应什么状态，适用于面还是单元？
description: 依据 §6.3.3.4：ICEM CFD Quality 只适用于单元不适用于面，报告值=1−Ansys ICEM CFD 原生质量；报告范围 0–2，对应原生 1、0、−1，0 为完美无畸变、1 退化、>1 无效（如凹单元/二面角>180°/负体积）。
aliases: [ICEM CFD Quality, 原生质量换算, 0至2]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（ICEM CFD Quality 定义与取值）
    lines: "#L20052-#L20060"
  - book: Ansys Fluent User's Guide
    section: §6.3.3.4（取值含义）
    lines: "#L20086-#L20088"
related: ["[[FluentICEMCFD质量-单元类型底层指标速查]]", "[[Fluent网格偏斜度-取值分级速查]]", "[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentICEMCFD质量-0至2取值与换算

> 覆盖：《Ansys Fluent User's Guide》§6.3.3.4 ICEM CFD Quality 的换算与取值（#L20052-#L20060、#L20086-#L20088）

## 单点断言

Fluent 报告的 **ICEM CFD Quality = 1 − ANSYS ICEM CFD 原生质量**；该度量**只适用于单元（cells），不适用于面（faces）**，报告值越小越好（0 最佳），报告范围 0–2（§6.3.3.4 #L20054、#L20060、#L20088）。

## 依据

### 换算与取值表（#L20060、#L20088）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\mathrm{Quality}=1-\mathrm{ICEM\ CFD\ Quality}$ | （6.3-1） |
| **文字式** | $\text{报告质量}=1-\text{Ansys ICEM CFD 原生质量}$ |  |

| Fluent 报告值 | 对应 ICEM CFD 原生值 | 状态（#L20088） |
|---|---|---|
| 2 | −1 | invalid（无效） |
| 1 | 0 | degenerate（退化） |
| 0 | 1 | perfect, non-distorted（完美、无畸变） |

- 报告范围 **0–2**；ICEM CFD 原生范围 **−1 到 1**（#L20088）。
- 报告值 0 为完美无畸变；1 退化；**>1 无效**，例如凹单元、二面角 >180° 或负体积单元（#L20088）。

## 适用范围与边界

- 方向与原生值相反：报告值越小越好；不要把报告值 2 解读为高质量（#L20060、#L20088）。
- 只适用于 cells，不能报告 faces（#L20054）。
- 各单元类型计算该原生质量所用底层指标（tetra 用 skewness，hexa/pyramid/prism 用 Determinant 等）另见 [[FluentICEMCFD质量-单元类型底层指标速查]]（#L20054-#L20084）；更多细节原文指向 ANSYS ICEM CFD Help Manual，不复述（#L20086）。

## 相关

- [[FluentICEMCFD质量-单元类型底层指标速查]]：各单元类型底层指标及 Determinant/Warp 定义。
- [[Fluent网格偏斜度-取值分级速查]]：四面体 skewness 的 Fluent 分级。
- [[FluentCheckQuality-默认指标与详细级别]]：质量报告入口。
- [[Fluent网格质量评价指标]]：求解器侧质量指标。
- [[Ansys Fluent User's Guide]]：§6.3.3.4 原文。
