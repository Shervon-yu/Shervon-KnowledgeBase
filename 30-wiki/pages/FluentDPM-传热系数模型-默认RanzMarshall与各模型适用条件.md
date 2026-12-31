---
type: concept
title: FluentDPM-传热系数模型-默认RanzMarshall与各模型适用条件
question: Fluent DPM 默认用什么传热系数模型，constant-HTC、Nusselt-number、Tomiyama、Hughmark、Gunn 各适用于什么，何时下拉不可用、值为 0 代表什么？
description: 依据 Fluent 2024 R2 用户指南 §24.3.19.2，给出默认 Ranz-Marshall 适用于所有颗粒类型；constant-HTC（给体积传热系数常数）、Nusselt-number（由 Nu 算 HTC）、Tomiyama（湍动气泡流）、Hughmark、Gunn（高颗粒相体积分数，仅 DDPM）；0 表示不计对流换热；下拉仅在启用能量方程时可用；
aliases: [Heat Transfer Coefficient, Ranz-Marshall, constant-HTC, Nusselt-number, Tomiyama, Hughmark, Gunn]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L80483-#L80521"
related: ["[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]", "[[FluentDPM-耦合热质解的极限变化与限制因子]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-传热系数模型-默认RanzMarshall与各模型适用条件

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 默认模型与可选条件

带传热的 DPM 算例中，Fluent 使用 **Ranz-Marshall** 关联式计算传热系数（§24.3.19.2，`#L80483-#L80485`）。对**惰性颗粒、燃烧颗粒、或不含蒸发组分的多组分颗粒**，可在 Heat Exchange 组的 Heat Transfer Coefficient 下拉另选模型（`#L80487`）。

## 可选模型一览

| 模型 | 含义与适用 |
|:--|:--|
| **constant-HTC** | 指定体积传热系数的常数值 |
| **Nusselt-number** | 指定 Nusselt 数，由它计算传热系数 |
| **Tomiyama** | 适用湍动气泡流 |
| **Ranz-Marshall** | 默认的传热系数模型，**适用于所有颗粒类型** |
| **Hughmark** | 用 Hughmark 模型 |
| **Gunn** | 用 Gunn 模型；适用于**颗粒相体积分数高**的流动；**仅当启用 DDPM 时可用** |

（`#L80489-#L80511`。）

## 两个判据

- **值为 0**：constant-HTC 或 Nusselt-number 取 0 表示**不计对流换热**（`#L80517`）。
- **可用前提**：Heat Transfer Coefficient 下拉仅在 Energy 对话框启用能量方程时可用（`#L80521`）。

## 相关

- [[FluentDPM-颗粒类型与激活的定律]]：各类型激活的传热定律。
- [[FluentDPM-耦合热质解的极限变化与限制因子]]：热质方程的耦合求解。
- [[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]：辐射等物理选项。
