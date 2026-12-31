---
type: concept
title: FluentDPM-注射物性-曳力律的可用条件与必填参数
question: Fluent DPM 始终可用的四种曳力律是什么，dynamic-drag、Grace 与 Ishii-Zuber、以及 DDPM 专用的七种曳力律各在什么条件下才可用，哪些曳力律需要额外输入？
description: 依据 Fluent 2024 R2 用户指南 §24.3.19.1，给出始终可用 spherical、nonspherical（须 Shape Factor ≤1）、Stokes-Cunningham（须 Cunningham 修正因子）、high-Mach-number；dynamic-drag 仅当液滴破碎模型+非稳态追踪；
aliases: [drag laws, spherical, nonspherical, Stokes-Cunningham, high-Mach-number, dynamic-drag, Grace, Ishii-Zuber, Wen-Yu, Gidaspow]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L80419-#L80482"
related: ["[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀]]", "[[FluentDPM-Madabhushi破碎推荐常数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-注射物性-曳力律的可用条件与必填参数

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 始终可用的四种曳力律（§24.3.19.1）

在 Set Injection Properties 的 Physical Models 页 Drag Law 指定；每种注射可选其自己的曳力律（`#L78314-#L78316`、`#L80419-#L80431`）：

| 曳力律 | 附加输入要求 |
|:--|:--|
| **spherical** | 无额外输入 |
| **nonspherical** | 须指定颗粒**形状因子（Shape Factor）**，其值不得超过 1 |
| **Stokes-Cunningham** | 须指定 **Cunningham 修正因子 $C_c$** |
| **high-Mach-number** | 无额外输入 |

（`#L80421-#L80431`、`#L80479-#L80481`。）

## 条件可用的曳力律

| 曳力律 | 可用条件 |
|:--|:--|
| **dynamic-drag** | 仅当使用某液滴破碎模型并配合**非稳态追踪**时可用；无额外输入 |
| **Grace、Ishii-Zuber** | 用于气泡形状可变的气液流；**仅当在 Operating Conditions 对话框中指定了重力向量的大小与方向**时可用 |
| **Wen-Yu、Gidaspow、Syamlal-OBrien、Huilin-Gidaspow、Gibilaro、EMMS、Filtered** | 仅当启用 **DDPM** 且流型为稠密气固时可用；模型不校验流动是否真为稠密气固，由用户判断；适用于稠密气固流；均无额外输入 |

（`#L80433-#L80477`。）

## 边界注意

- **无需额外输入**的完整列表：spherical、high-Mach-number、dynamic-drag、Wen-Yu、Gidaspow、Syamlal-OBrien、Huilin-Gidaspow、Gibilaro、EMMS、Filtered（`#L80455-#L80477`）。
- **Madabhushi 破碎模型**只能配 dynamic-drag（选中模型时自动切换）或 UDF 指定曳力律（`#L80679`）；一般用破碎模型时也可考虑 dynamic drag（`#L80725`）。

## 相关

- [[FluentDPM-破碎模型-各模型必填参数与默认值]]：dynamic-drag 与破碎的关系。
- [[FluentDPM-颗粒类型与激活的定律]]：颗粒类型。
- [[FluentDPM-Madabhushi破碎推荐常数]]：Madabhushi 与 dynamic-drag。
