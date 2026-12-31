---
type: concept
title: Fluent高超声速物性选型-按最高温度三档
question: 按流场最高温度选择 Fluent 高超声速物性、热力学模型与预定义混合气时，低于 1000 K、1000–10000 K 与高于 10000 K 三档各应如何设置？
description: §17.10.1：按最高温度分三档：<1000 K 一温并忽略反应（nasa-9-piecewise-polynomial 比热）；1000–10000 K 两温并选含 5 物种的 air/火星混合气；>10000 K 两温并选 air-11species-park93 或 gupta 以含电离。
aliases: [Hypersonic Gas Properties, 高超声速气体物性, 最高温度选型, mars-8species-park93]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.10 Best Practices (17.10.1 Setting Up Gas Properties)
  lines: "#L68613-#L68720"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent高超声速预定义混合气-大气类型与物种清单]]", "[[Fluent双温模型-启用流程与物性混合律设置]]", "[[FluentGupta曲线拟合-空气混合物默认与30000K上限]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent高超声速物性选型-按最高温度三档

## 按最高温度分档

手册建议按预期**最高温度**选择气体物性与物理模型（§17.10.1 #L68625-#L68633）：

| 流场最高温度 | 热力学/化学状态 | 推荐物性与模型 |
|---|---|---|
| **低于 1000 K** | 可用单温模型，化学反应可忽略 | 材料选 **air**；Specific Heat 选 `nasa-9-piecewise-polynomial`；Viscosity 与 Thermal Conductivity 均选 `kinetic-theory`（#L68629） |
| **1000 K 至 10,000 K** | 可处于热化学非平衡 | 启用**双温模型**；混合气选 `air-5species-park93`、`mars-5species-mckenzie` 或 `mars-8species-park93`；启用 **Volumetric reactions**（#L68631） |
| **高于 10,000 K** | 可部分电离 | 启用**双温模型**；混合气选 `air-11species-park93` 或 `air-11species-gupta`；启用 **Volumetric reactions**（#L68633） |

## 边界与原文写法说明

- 1000 K 与 10,000 K 是手册最佳实践分档边界；实际反应与电离程度还取决于压力、停留时间与化学机理，不能把分档视为严格物理阈值。
- 表中间档 `mars-8species-park93` 按 §17.10.1 原文记录；§17.3 预定义混合气清单写 `mars-8species-park`（#L68095），两处命名差异见 B15-report 待决问题。地球大气推荐优先使用手册明确列出的空气混合气。
- 分档选型后仍需按 §17.5 设置双温物性与化学反应；求解器推荐见 [[Fluent高超声速求解推荐设置-FMG初始化与监测后处理]]。

## 相关

- [[Fluent高超声速预定义混合气-大气类型与物种清单]]
- [[Fluent双温模型-启用流程与物性混合律设置]]
- [[FluentGupta曲线拟合-空气混合物默认与30000K上限]]
- [[Ansys Fluent User's Guide]]
