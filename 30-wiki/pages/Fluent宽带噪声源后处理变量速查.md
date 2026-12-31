---
type: concept
title: Fluent宽带噪声源后处理变量速查
question: 宽带噪声源模型在 Acoustics… 后处理类别下提供哪些变量，哪些仅轴对称或仅三维可用？
description: Acoustics… 类别有 Acoustic Power Level (dB) 与 Acoustic Power；Jet 两变量（仅轴对称）；Surface 两变量；Lilley 与 LEE 的 Self/Shear/Total 源；LEE 另有 X/Y 及仅三维的 Z-Source。
aliases: [Acoustic Power Level, Lilley noise source variables, LEE noise source variables]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.4.2
    lines: "#L77498-#L77538"
related: ["[[Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断]]", "[[Fluent宽带噪声源模型计算流程与模型常数]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宽带噪声源后处理变量速查

> 覆盖：《Ansys Fluent User's Guide》§23.4.2（#L77498-#L77538）

## 后处理变量速查（P-04，Acoustics… 类别）

| 变量 | 适用条件 | 出处 |
|:---|:---|:---|
| Acoustic Power Level (dB) | 通用 | #L77502 |
| Acoustic Power | 通用 | #L77504 |
| Jet Acoustic Power Level (dB) | 仅轴对称模型（axisymmetric models only） | #L77506 |
| Jet Acoustic Power | 仅轴对称模型 | #L77508 |
| Surface Acoustic Power Level (dB) | 通用 | #L77510 |
| Surface Acoustic Power | 通用 | #L77512 |
| Lilley’s Self-Noise Source | 通用 | #L77514 |
| Lilley’s Shear-Noise Source | 通用 | #L77516 |
| Lilley’s Total Noise Source | 通用 | #L77518 |
| LEE Self-Noise X-Source | 通用 | #L77520 |
| LEE Shear-Noise X-Source | 通用 | #L77522 |
| LEE Total Noise X-Source | 通用 | #L77524 |
| LEE Self-Noise Y-Source | 通用 | #L77526 |
| LEE Shear-Noise Y-Source | 通用 | #L77528 |
| LEE Total Noise Y-Source | 通用 | #L77530 |
| LEE Self-Noise Z-Source | 仅三维模型（3D models only） | #L77532 |
| LEE Shear-Noise Z-Source | 仅三维模型 | #L77534 |
| LEE Total Noise Z-Source | 仅三维模型 | #L77536 |

## 适用范围与边界

- 这些变量是单位表面积/体积对总声功率的局部贡献与 Lilley/LEE 源项，**不是接收点处声压**（§23.1.4 #L76670-#L76682）。
- 变量含义与来源模型见 [[Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断]]；模型常数与流程见 [[Fluent宽带噪声源模型计算流程与模型常数]]。

## 相关

- [[Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断]]
- [[Fluent宽带噪声源模型计算流程与模型常数]]
- [[Ansys Fluent User's Guide]]
