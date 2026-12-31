---
type: concept
title: FluentDPM-壁面撞击传热与颗粒壁面热交换选项
question: Fluent DPM 的 Particle-Wall Heat Exchange 选项在哪里启用、对哪些边界类型与哪些颗粒生效，与壁膜同时存在时怎样计算，燃烧颗粒何时该选项才有效？
description: 依据 Fluent 2024 R2 用户指南 §24.4.5，说明 Particle-Wall Heat Exchange 在 Wall 对话框 DPM 页启用，仅对壁面边界、非稳态颗粒追踪且启用能量方程时可用，适用于 reflect、wall-jet、wall-film；对有壁膜时反射颗粒与壁面直接换热而不计液膜；适用于惰性、液滴与多组分颗粒，不适用于飞溅颗粒；
aliases: [Particle-Wall Heat Exchange, particle-wall impingement heat transfer, DPM 壁面传热]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.4
    lines: "#L81104-#L81120"
related: ["[[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]", "[[FluentDPM-传热系数模型-默认RanzMarshall与各模型适用条件]]", "[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-壁面撞击传热与颗粒壁面热交换选项

> 覆盖：《Ansys Fluent User's Guide》§24.4（#L80880-#L81287）

## 启用位置与可用前提（§24.4.5）

在 Wall 对话框 DPM 页勾 **Particle-Wall Heat Exchange**，即可对 **reflect、wall-jet、wall-film** 边界条件启用颗粒-壁面热交换（`#L81106`）。该选项**仅对壁面边界条件、非稳态颗粒追踪、且启用能量方程**时可用（`#L81106`）。理论见 Theory Guide "Particle–Wall Impingement Heat Transfer"（`#L81120`）。

## 适用范围与例外

| 情形 | 处理 |
|:--|:--|
| 颗粒在带 wall-film DPM 条件的壁面反射 | 颗粒-壁面热交换直接按颗粒与壁面计算，**不计存在的壁膜**（`#L81114`） |
| 颗粒类型 | 对撞击壁面的所有**惰性、液滴、多组分**颗粒应用该模型（`#L81116`） |
| 飞溅颗粒 | 模型**不适用**于飞溅颗粒（`#L81116`） |
| wall-film 处于 Rebound Regime | 模型适用，假定颗粒撞壁与否与液膜是否存在无关（`#L81116`） |
| wall-film 处于 Splashing regime | 沉积的质量分数与已有液膜混合，飞溅颗粒保持撞击液滴的温度（`#L81116`） |
| 燃烧颗粒 | 仅当 Set Injection Properties 启用 **Wet Combustion Model** 且颗粒液相分数非零时计算壁面传热；否则 Particle-Wall Heat Exchange **无效**（`#L81118`） |

## 相关

- [[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]：reflect/wall-jet/wall-film 类型。
- [[FluentDPM-传热系数模型-默认RanzMarshall与各模型适用条件]]：颗粒-流体对流换热系数模型。
- [[FluentDPM-颗粒类型与激活的定律]]：燃烧模型与定律。
- [[FluentDPM-壁面侵蚀模型-七种模型的参数与默认值]]：同一壁面 DPM 页的侵蚀设置。
