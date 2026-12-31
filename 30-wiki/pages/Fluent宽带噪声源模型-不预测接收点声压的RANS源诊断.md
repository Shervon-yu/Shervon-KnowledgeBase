---
type: concept
title: Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断
question: Fluent 的宽带噪声源模型要什么流动数据、能给出什么、为什么不能当作接收点噪声预测？
description: 宽带噪声源模型面向无离散单频、声能连续分布宽频带的湍流噪声：用 RANS 得到的平均速度、湍动能与耗散率，结合半经验关联式与 Lighthill 声学类比，量化局部（单位面积或体积）对总声功率的贡献；含 Proudman 公式、喷流噪声源、边界层噪声源、线性化 Euler 方程源项、Lilley 方程源项。它只给声源诊断，不预测接收点处声压，也无需瞬态解，资源需求最低。
aliases: [broadband noise source models, 宽带噪声源模型, Proudman formula, Lilley source terms, LEE source terms]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.4
    lines: "#L77446-#L77541"
related: ["[[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]", "[[Fluent宽带噪声源模型计算流程与模型常数]]", "[[Fluent宽带噪声源后处理变量速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断

> 覆盖：《Ansys Fluent User's Guide》§23.4（#L77446-#L77538）

## 定义（单点断言）

宽带噪声源模型把 RANS 中可直接得到的统计湍流量（平均速度场、湍动能 $k$、耗散率 $\varepsilon$）与半经验关联式和 Lighthill 声学类比结合，算出各局部（单位表面积或单位体积）对总声功率的贡献，用于诊断哪部分流动是宽带噪声的主要来源；**这些源模型不预测接收点处的声压**（《Ansys Fluent User's Guide》§23.1.4 #L76668-#L76682；§23.4 #L77446-#L77538）。

## 判据/依据

- 适用噪声类型：流动无离散单频（tonal），声能连续分布在宽频带——统计湍流量+半经验关联+声学类比可揭示宽带噪声源（§23.1.4 #L76668）。
- 提供的源模型：Proudman 公式、喷流噪声源模型（jet noise source model）、边界层噪声源模型（boundary layer noise source model）、线性化 Euler 方程的源项、Lilley 方程的源项（#L76672-#L76680）。
- 输出量：局部单位表面积或单位体积对总声功率的贡献（#L76670）；后处理变量包括 Acoustic Power Level (dB)/Acoustic Power、Jet（轴对称模型仅）、Surface Acoustic Power Level (dB)/Surface Acoustic Power、Lilley’s Self-/Shear-/Total Noise Source、LEE Self-/Shear-/Total Noise X/Y/Z-Source（Z 仅 3D），详见 [[Fluent宽带噪声源后处理变量速查]]（§23.4.2 #L77500-#L77536）。
- 不预测接收点：原文明确“these source models do not predict the sound at receivers”（#L76682）。
- 不需要瞬态求解：与直接法、FW-H 不同，所有宽带源模型只需典型 RANS 提供的量（平均速度场、$k$、$\varepsilon$），故资源需求最低（#L76684-#L76688）。

## 适用范围与边界

- 仅作声源诊断/定位，不能替代接收点声压分析；需接收点声压时见 FW-H、波方程或直接法，比较见 [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]。
- 计算步骤与模型常数见 [[Fluent宽带噪声源模型计算流程与模型常数]]。

## 相关

- [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]
- [[Fluent宽带噪声源模型计算流程与模型常数]]
- [[Fluent宽带噪声源后处理变量速查]]
- [[Ansys Fluent User's Guide]]
