---
type: concept
title: Fluent辐射模型对话框-默认值与出现条件速查
question: Fluent 2024 R2 的 Radiation Model、View Factors and Clustering、Solar Calculator 对话框有哪些模型选项、默认值和出现条件？
description: 依据 §51.4.4–§51.4.7，速查辐射模型选项、DTRM/S2S/DO 迭代默认值、角系数聚类默认 10/Resolution 10 与 Solar Load 仅 3D。
aliases: [Radiation Model Dialog Box, View Factors and Clustering, Participating Boundary Zones, Solar Calculator, Fluent辐射模型]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.4 Models Task Page
    lines: "#L134468-#L141595"
  - book: Ansys Fluent User's Guide
    section: §51.4.4–§51.4.7 Radiation, View Factors and Clustering, Participating Boundary Zones, Solar Calculator
    lines: "#L136138-#L136551"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent湍流模型对话框-默认值与适用条件速查]]"
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent组分模型对话框-默认值与条件速查]]"
  - "[[Fluent离散相模型对话框-默认值与条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent求解方法任务页-格式默认值与出现条件速查]]"
supersedes: []
updated: 2026-12-31
---

# Fluent辐射模型对话框-默认值与出现条件速查

> 覆盖《Ansys Fluent User's Guide》§51.4.4–§51.4.7（`#L136138-#L136551`）。本页按辐射模型对话框、角系数/聚类、参与边界区与太阳计算器的控件名查默认值和出现条件；辐射传热理论与 DO/P1 等模型选型不在此页。

## 查询对象与口径

- Radiation Model 对话框的模型单选决定后面出现的选项组；本表条件均按原文“仅…时出现/可用”照录。
- 表中默认值仅指原文明确写为 default 的数字或状态；无数值的下拉选项仅列可选值。

## 键值表：Radiation Model 对话框

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Radiation Model | Off；Rosseland；P1；DTRM；S2S；DO；MC | 模型选择；后附各模型子选项 | `#L136154-#L136178` |
| Energy Iterations per Radiation Iteration | **默认 10** | 仅 DTRM/S2S/DO 的 Iter Params；表示每 10 次能量迭代做一次辐射更新 | `#L136190-#L136192` |
| Maximum Number of Radiation Iterations | **默认 5** | 仅 DTRM/S2S/DO；每次全局迭代中辐射计算的最大迭代次数，残差达标会提前停 | `#L136194-#L136196` |
| Target Number of Histories | 数值输入 | MC 模型参数 | `#L136200-#L136220` |
| View Factors & Clustering | 按钮（Settings…） | 仅 S2S 模型可用 | `#L136222-#L136226` |
| Angular Discretization | Theta Divisions、Phi Divisions、Theta Pixels、Phi Pixels | 仅 DO 模型可用 | `#L136228-#L136240` |
| Non-Gray Model | Number of Bands 等 | 仅 P1/DO/MC；Number of Bands 非零时出现波长区间表 | `#L136256-#L136262` |
| Solar Load | Model：Off；Solar Ray Tracing；DO Irradiation | **仅 3D**；选 DO Irradiation 前需先选 DO 辐射模型 | `#L136264-#L136290` |
| Solar Calculator | 按钮 | 打开 Solar Calculator 对话框 | `#L136290-#L136294` |

## 键值表：View Factors and Clustering

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Clustering | Manual；Automatic | 角系数聚类方式 | `#L136338-#L136352` |
| Maximum Faces per Surface Cluster（Automatic） | **默认 10** | 自动聚类时每个表面簇最大面数 | `#L136352-#L136358` |
| View Factors Basis | Face to Face；Cluster to Cluster | Cluster to Cluster 仅 3D 可用 | `#L136360-#L136366` |
| Method | Hemicube；Ray Tracing | 3D/轴对称/2D 可用性随方法而异 | `#L136368-#L136374` |
| Resolution | **默认 10** | Hemicube 方法参数 | `#L136376-#L136380` |
| Subdivisions | **默认 5** | 仅 Hemicube 且 View Factors Basis=Face to Face 可用 | `#L136382-#L136386` |
| Normalized Separation Distance | **默认 5** | Hemicube 方法参数 | `#L136388-#L136392` |

## 键值表：Participating Boundary Zones 与 Solar Calculator

| 键（控件/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Maximum Distance from Critical Zone | 数值 | 用于查找参与辐射的边界区 | `#L136456-#L136470` |
| To All Other Zones / To Participating Zones | 只读/可编辑目标区 | 先 Compute 自动挑选，再可手工调 To Participating Zones | `#L136472-#L136486` |
| Non-Participating Boundary Zones Temperature | 温度输入 | 非参与辐射边界区的温度 | `#L136488-#L136492` |
| Solar Calculator | Global Position（Longitude、Latitude、Timezone）；Date and Time；Mesh Orientation（North/East vectors）；Solar Irradiation Method（Theoretical Maximum / Fair Weather Conditions）；Sunshine Factor | 按地理位置、日期时间、网格朝向与天气计算太阳辐射；Sunshine Factor 对云量线性折减 | `#L136494-#L136551` |

## 未定项与边界

- 原文 Radiation Model 的选择项、DO 角度离散默认值等没有在所列文本中以“default”给出；本页不补猜数字。
- Solar Calculator 的经纬度/时区具体范围在 OCR 文本中未完整呈现，本页只列键名与含义，不列不存在的范围值。

## 相关

- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent湍流模型对话框-默认值与适用条件速查]]
- [[Fluent组分模型对话框-默认值与条件速查]]
- [[Fluent离散相模型对话框-默认值与条件速查]]
- [[Fluent求解方法任务页-格式默认值与出现条件速查]]
- [[Ansys Fluent User's Guide]]
