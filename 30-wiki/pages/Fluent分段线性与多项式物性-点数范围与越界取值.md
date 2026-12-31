---
type: concept
title: Fluent分段线性与多项式物性-点数范围与越界取值
question: 多项式、分段线性、分段多项式与 NASA-9 温变物性各允许输入多少系数、点或区间，温度越界时取什么值？
description: 依据 §8.2.1–§8.2.4，速查多项式最多 8 系数、分段线性最多 50 点且越界取端点值、分段多项式最多 3 段、NASA-9 最多 8 段及各输入步骤。
aliases: [Polynomial Profile, Piecewise-Linear Profile, NASA-9 输入, 温度越界取值]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.2.1
    lines: "#L49876-#L49903"
  - book: Ansys Fluent User's Guide
    section: §8.2.2
    lines: "#L49904-#L49935"
  - book: Ansys Fluent User's Guide
    section: §8.2.3
    lines: "#L49936-#L49965"
  - book: Ansys Fluent User's Guide
    section: §8.2.4
    lines: "#L49966-#L50003"
related: ["[[Fluent温度相关物性-函数类型与温度单位口径]]", "[[Fluent比热容-定义方式与混合物混合律]]", "[[Fluent求解限制-绝对压力温度与正性速率限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent分段线性与多项式物性-点数范围与越界取值

| 函数类型 | 关键限制（§8.2.1–§8.2.4） | 输入要点 |
|---|---|---|
| polynomial | 系数 **最多 8 个**；系数个数=阶数+1（1 个=A₁ 为 0 阶常数；2 个为 1 阶线性） | Polynomial Profile 对话框：Coefficients 个数，1,2,3… 对应 A₁,A₂,A₃…（例 8.5：ρ(T)=1000−0.02T，2 系数）；选 Primary Independent Variable 并输 Min/Max 预览（`#L49876-#L49903`） |
| piecewise-linear | 最多 **50 个点**；数据对**必须按温度递增顺序输入，求解器不排序**；当 T 超过指定 Tmax 取 Tmax 对应值，低于 Tmin 取 Tmin 对应值 | Piecewise-Linear Profile 对话框设 Points 数，逐点输数据对（示例黏度 Fig 8.13/8.14）（`#L49904-#L49935`） |
| piecewise-polynomial | 最多 **3 个区间**；区间须按温度递增输入、求解器不排序；每段最多 **8 个系数**；Coefficients 1,2,3…对应每段 A₁,A₂… 或 B₁,B₂… | Piecewise-Polynomial Profile 对话框：Ranges 数、每段 Min/Max 温度、Coefficients 个数与数值（例 8.6 两段 Cp 拟合 300–1000 K、1000–5000 K）（`#L49936-#L49965`） |
| nasa-9-piecewise-polynomial（仅 Cp） | 最多 **8 个区间**；区间按温度递增；每段最多 **8 个系数**；用于极高温/高超声速及双温度模型 | 在 Cp 下拉选 nasa-9-piecewise-polynomial；对话框固定 Cp=Temperature 变量，Static Temperature 自动作自变量；可调 Count 控制曲线平滑度、拖动缩放；Coefficients 1.. 对应 A₁..（`#L49966-#L50003`） |

## 边界提示

- 用多项式前应设求解限制（Solution Limits）使多项式返回值物理有效（如密度非负），见 [[Fluent求解限制-绝对压力温度与正性速率限制]]（`#L49856-#L49860`）。
- 温度单位口径：多项式/分段多项式变量恒为 K 或 Rankine，系数须按此输入，见 [[Fluent温度相关物性-函数类型与温度单位口径]]。
- 数据来源：[[Ansys Fluent User's Guide]] §8.2.1–§8.2.4。
