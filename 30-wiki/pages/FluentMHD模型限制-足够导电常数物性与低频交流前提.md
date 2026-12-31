---
type: concept
title: FluentMHD模型限制-足够导电常数物性与低频交流前提
question: 使用 Fluent MHD 模型有哪些前提与限制，为什么必须指定外加磁场本身、交流场为什么要求显式分辨每个周期？
description: §33.3.5：MHD 假定流体足够导电（忽略电荷密度与位移电流）、电磁物性只能常数各向同性、必须直接给外加磁场而不支持指定外加电流，AC 场面向较低频率且须显式时间分辨、未实现时间平均。
aliases: [MHD限制, MHD模型前提, MHD低频交流, MHD Limitations]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3.5 Limitations
  lines: "#L101836-#L101846"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD模型-导电流体定义兼容范围与求解域]]", "[[FluentMHD边界-壁面类型与材料可设置项速查]]", "[[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD模型限制-足够导电常数物性与低频交流前提

## 单点断言

Fluent MHD 模型建立在**流体足够导电**的假设上，从而可在 Maxwell 方程中忽略电荷密度项与位移电流项；对电导率勉强合格的流体，该假设可能不成立。此外，电磁物性只有**常数各向同性模型**可用，必须**直接指定施加的磁场**（不支持改为指定外加电流），且 AC 磁场功能面向**相对较低频率**，需要对每个周期做显式时间分辨，未实现高频效应的时间平均方法（§33.3.5 #L101840-#L101846）。

## 限制逐条对照

| 类别 | 手册限制原文要义 | 后果/适用边界 | 出处 |
|:---|:---|:---|:---|
| 导电性假设 | 假定流体足够导电，以便忽略 Maxwell 方程中的电荷密度项与位移电流项 | 对 marginally conductive fluids 该假设可能无效 | #L101840 |
| 电磁物性模型 | 只有常数、各向同性模型可用 | 足够强磁场会使常磁导率假设失效 | #L101842 |
| 多相体积分数 | 不依赖温度、组分浓度或场强 | 不能借体积分数体现这些依赖 | #L101842 |
| 场源指定 | 必须直接指定施加的磁场；不支持改为指定 imposed electrical current | 用 B0 的 Patch 或 Import（见外磁场页） | #L101844 |
| AC 频率设计 | 面向相对低频；需要显式时间分辨每个周期 | 高频效应所需时间步过小，计算代价可能过高 | #L101846 |
| 高频时间平均 | 未实现引入高频 MHD 效应的时间平均方法 | 不能靠周期平均替代逐周期求解 | #L101846 |
| 与其他模型联用 | 凝固、VOF 自由面、DPM、Eulerian 多相等各有其限制 | 须同时查阅这些特性的最新文档 | #L101838 |

## 边界与注意

- 上述是 MHD 能力自身限制；其他模型限制需分别查看对应文档（#L101838）。
- 物性在 MHD Model 的 Boundary Condition 标签中改：电导率可常数/温度函数/UDF，磁导率只能常数，见 [[FluentMHD边界-壁面类型与材料可设置项速查]]。
- 外磁场只能直接指定，施加入口见 [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]；正弦/方波时变定义见 [[FluentMHD外加磁场-正弦与方波磁场定义式]]。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD模型-导电流体定义兼容范围与求解域]]
- [[FluentMHD边界-壁面类型与材料可设置项速查]]
- [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]
- [[Ansys Fluent User's Guide]]
