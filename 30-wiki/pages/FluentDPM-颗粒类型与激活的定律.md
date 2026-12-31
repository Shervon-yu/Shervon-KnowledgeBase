---
type: concept
title: FluentDPM-颗粒类型与激活的定律
question: Fluent DPM 的五种颗粒类型（Massless、Inert、Droplet、Combusting、Multicomponent）各服从哪些定律、在什么模型条件下可选、应配什么密度混合律？
description: 依据 Fluent 2024 R2 用户指南 §24.3.2，给出五种颗粒类型的物理含义与激活定律表（Inert 1,6；Droplet 1,2,3,6；Combusting 1,4,5,6 可加 Wet Combustion；
aliases: [particle types, massless, inert particle, droplet particle, combusting particle, multicomponent particle, DPM laws]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L78958-#L80879"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]", "[[FluentDPM-自定义颗粒定律与UDF入口]]", "[[FluentDPM-Madabhushi破碎推荐常数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-颗粒类型与激活的定律

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 五种颗粒类型与定律表

颗粒类型在定义初始条件时指定，可选类型取决于已定义的物理模型范围（§24.3.2，`#L79120-#L79122`）：

| 颗粒类型 | 含义 | 激活的定律 |
|:--|:--|:--|
| **Massless（无质量）** | 随连续相流动与温度运动的离散元，无质量、无物性、不受力；可赋 User-Defined Law；所有模型可用 | — |
| **Inert（惰性）** | 服从力平衡（Theory Guide 式 12.1），按 Law 1 被加热/冷却；所有模型可用 | 1、6 |
| **Droplet（液滴）** | 连续气相中的液滴，服从力平衡；先 Law 1 加热/冷却，再 Law 2 汽化、Law 3 沸腾 | 1、2、3、6 |
| **Combusting（燃烧）** | 固体颗粒，先惰性加热（Law 1），再脱挥发分（Law 4），然后非均相表面反应（Law 5）；不可挥发部分再按 Law 6 惰性加热；勾 Wet Combustion 可在脱挥发分前加入按 Law 2、3 蒸发/沸腾的物料 | 1、4、5、6（+2、3） |
| **Multicomponent（多组分）** | 含多组分/物种混合物的颗粒；各组分守恒方程、能量方程与表面汽液平衡构成耦合微分方程组；蒸发/沸腾用 Law 7，挥发分全部蒸发后可参与化学反应（Law 8） | 7、8 |

（`#L79124-#L79154`。）

## 各类型的可用条件与物性设置

- **Droplet**：仅当正在模拟传热，且至少有两个化学组分激活，或非预混/部分预混燃烧模型激活时可用；选 Droplet 时应使用**理想气体定律**定义气相密度（`#L79132`）。
- **Combusting**：仅当正在模拟传热，且至少两个化学组分激活，或非预混燃烧模型激活时可用；同样应使用理想气体定律定义气相密度（`#L79134`）。
- **Multicomponent**：选 particle-mixture 材料类型时应使用**体积加权混合律（volume weighted mixing law）**定义颗粒混合物密度；Law 7 用于蒸发与沸腾组分，Law 8 用于与化学反应耦合（`#L79136-#L79138`）。
- **Massless**：只需定义注射位置（单注射）或首末点位置（group），速度由求解器取注射点处连续相速度（§24.3.3–24.3.5，`#L79195`、`#L79227`、`#L79363`）。

## 相关

- [[FluentDPM-汽化压力选项与压力相关沸腾]]：Law 2 与 Law 3 的切换条件。
- [[FluentDPM-注射类型与初始条件概述]]：创建注射与指定类型。
- [[FluentDPM-自定义颗粒定律与UDF入口]]：Custom 定律替换标准定律。
