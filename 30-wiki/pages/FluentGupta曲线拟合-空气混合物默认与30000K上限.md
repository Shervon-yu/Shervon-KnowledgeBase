---
type: concept
title: FluentGupta曲线拟合-空气混合物默认与30000K上限
question: Fluent 的 Gupta curve fits 适用于哪些混合气和多高温度范围，如何在材料对话框中启用，为什么其他混合气不可用？
description: §17.4：Gupta 曲线拟合用于最高 30000 K 的一温空气流动，是四种 air 混合气的默认物性方法；其他混合气缺数据不可用，可在材料中选 gupta-curve-fit 黏度/导热并查看系数。
aliases: [Gupta Curve Fits, gupta-curve-fit-viscosity, gupta-curve-fit-conductivity, Gupta曲线拟合]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.4 Modeling Transport Properties Using Gupta Curve Fits
  lines: "#L68109-#L68138"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent导热系数模型选型-流体与固体各向异性]]", "[[Fluent黏度模型选型-温度函数动能理论与非牛顿]]", "[[Fluent高超声速预定义混合气-大气类型与物种清单]]"]
supersedes: []
updated: 2026-12-31
---

# FluentGupta曲线拟合-空气混合物默认与30000K上限

## 适用温度范围

采用默认单温（one-temperature）方法模拟高超声速流时，Gupta curve fits 适用于温度最高至 **30,000 K**（§17.4 #L68111）。

## 默认适用与不可用范围

- **默认方法**：对空气类混合气 `air-2species-nitrogen`、`air-5species-park93`、`air-11species-park93`、`air-11species-gupta`，Gupta curve fits 是默认物性方法（§17.4.1 #L68123）。
- **不可用**：其他混合气因缺少数据，Gupta curve fits 不可用（#L68123）。
- 手册给出物种粘度 μ_i 与导热系数 k_f,i 的温度拟合式及对离子/电子在非极限电子压力下的修正（Eq.17.1–Eq.17.2，#L68113-#L68119）；本页只记录启用口径与范围，不复写系数表。

## 启用方法

1. 导入上述适用空气混合气之一（#L68125）。
2. 在 Species 的 Viscosity 与 Thermal Conductivity 方法处分别指定 `gupta-curve-fit-viscosity` 与 `gupta-curve-fit-conductivity`（#L68125）。
3. 选择后点击导热系数或粘度的 **Edit...**，可在 Gupta Curve Fit Conductivity/Viscosity 对话框查看系数（#L68131）。

## 边界

- 30,000 K 是手册对默认单温高超声速 Gupta 拟合的适用上限；不是所有气体模型或双温模型的通用温度限制。
- `gupta-mixing-law` 是混合物层面的另一选项，不等同于本页的 species Gupta curve fits；混合物选项见双温模型设置页。

## 相关

- [[Fluent导热系数模型选型-流体与固体各向异性]]
- [[Fluent黏度模型选型-温度函数动能理论与非牛顿]]
- [[Fluent高超声速预定义混合气-大气类型与物种清单]]
- [[Ansys Fluent User's Guide]]
