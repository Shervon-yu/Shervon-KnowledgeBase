---
type: concept
title: Fluent比热容-定义方式与混合物混合律
question: 能量方程开启时比热容 Cp 有哪几种定义方式，动能理论与混合物质量分数平均如何计算，默认空气值是多少？
description: 依据 §8.7，给出 Cp 的单位与默认空气值 1006.43 J/(kg·K)、常数/温变三函数/NASA-9、动能理论式 eq8.67、混合物混合律 eq8.68 与燃烧推荐温变 Cp。
aliases: [比热容, 比热, Specific Heat, Cp, mixing-law Cp]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.7
    lines: "#L51208-#L51293"
related: ["[[Fluent分段线性与多项式物性-点数范围与越界取值]]", "[[Fluent动能理论物性-所需LJ参数与自由度速查]]", "[[Fluent导热系数模型选型-流体与固体各向异性]]", "[[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent比热容-定义方式与混合物混合律

能量方程激活时必须定义比热容，单位 SI 为 **J/(kg·K)**、英制 BTU/(lb_m·°R)，入口 Setup → Materials；**燃烧应用推荐温变比热**（§8.7，`#L51208-#L51237`）。

| 方式 | 内容 |
|---|---|
| 常数 | 默认空气 **1006.43 J/(kg·K)**（§8.7.1，`#L51238-#L51243`） |
| 温度函数 | piecewise-linear（8.63）、piecewise-polynomial（8.64）、**nasa-9-piecewise-polynomial**（8.65，仅 Cp 可用，极高温/高超声速与双温度模型）、polynomial（8.66）；输入规则见 [[Fluent分段线性与多项式物性-点数范围与越界取值]]（§8.7.2，`#L51244-#L51267`） |
| 动能理论 | 需已用 ideal-gas：$c_{p,i}=\tfrac12\dfrac{R}{M_{w,i}}(f_i+2)$（8.67），f_i 为能量储存模式数（自由度），在 Create/Edit Materials 的 Cp 下拉选 kinetic-theory 并输入（§8.7.3，`#L51268-#L51275`） |
| 组分相关 | mixture 材料 Cp 下拉选 **mixing-law**，并为各物种定义 Cp（常数/温变/动能理论）；$c_p=\sum_i Y_i c_{p,i}$（8.68），质量分数平均（§8.7.4，`#L51276-#L51293`） |

## 边界提示

- 固体材料的比热可给常数或温度函数（见 [[Fluent材料库与材料类型速查]]）；压力基稳态固体比热仅用于后处理焓（§8.1.1）。
- 动能理论总体要求见 [[Fluent动能理论物性-所需LJ参数与自由度速查]]；焓/熵定义见 [[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]]。
- 出处：[[Ansys Fluent User's Guide]] §8.7。
