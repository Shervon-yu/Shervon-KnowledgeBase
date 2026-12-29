---
type: source
title: Rocky CFD Coupling Technical Manual
question: 《Rocky CFD Coupling Technical Manual》（2024 R2）的 DEM-CFD 耦合控制方程、相间力、传热、粗粒化与单向/双向耦合设置各节讲什么、入库状态如何？
description: Ansys《Rocky CFD Coupling Technical Manual》（2024 R2，96 页）入库页：9 章 30 个三级节逐节台账全部未建（第 6、7 章 h2 章题未解析）；本批按用户指令跳过建页。
aliases: [Rocky CFD Coupling Technical Manual, Rocky CFD 耦合技术手册, Rocky-CFD Coupling]
domain: 离散元
status: draft
confidence: high
sources:
  - book: Rocky CFD Coupling Technical Manual_Ansys_2024 R2_2024
    section: 全书
    lines: "#L1-#L2368"
related: ["[[颗粒与流体的相对运动阻力]]", "[[固体颗粒的分散与悬浮]]"]
supersedes: []
updated: 2026-12-16
---

# Rocky CFD Coupling Technical Manual

## 书目信息

| 项 | 内容 |
|:---|:---|
| 书名 | Rocky CFD Coupling Technical Manual |
| 著者 | Ansys（ANSYS, Inc.） |
| 版次 | 2024 R2（Release 2024 R2，July 2024） |
| 出版 | ANSYS, Inc. |
| 入库夹 | `Rocky CFD Coupling Technical Manual_Ansys_2024 R2_2024` |
| 正文 md | 2,368 行，96 个页锚点，140 个独立公式，29 张图（有题 19、整页无题 10） |
| 解析 | MinerU basic 档，2026-12-16 入库；验收通过（锚点 96、公式 140、图链 29=图文件 29、标题 OK） |
| 建页状态 | **全书未建页**：用户指令本批跳过建页，仅做解析入库与台账登记 |

## 这本书的定位

Ansys Rocky 与 Fluent 耦合的技术手册：第 1 章引言（颗粒-流体系统、建模难点、纯 CFD 的局限、为何 DEM-CFD 耦合、可用的耦合模式）；第 2 章控制方程（颗粒相模型、流体建模）；第 3 章颗粒-流体相互作用力（压力梯度力、曳力、虚拟质量力、升力、流体诱导扭矩、湍流弥散力）；第 4 章传热（流体-颗粒间传热）；第 5 章粗粒化模型（CGM 下的动量与传热）；第 6 章流体相计算、源项线性化、拉格朗日-欧拉映射、双向耦合算法、子步算法；第 7 章网格生成、仿真设置、单向耦合限制；第 8 章与 Fluent 双向耦合（总体信息、网格生成、CFD 设置、双向耦合限制）；第 9 章与 Fluent 双向半解析耦合（技术要点、非解析与半解析用法指南）。

## 章结构与覆盖概况

全书 9 章（解析出 h2 共 7 个；第 6、7 章章题未解析为 h2，正文直接从 6.1、7.1 开始）、h3 共 30 个、h4 72 个；本批 30 个三级节全部未建。

| 章 | 标题 | 起始行 | 节数 | 建页情况 |
|:---|:---|:---|:---:|:---|
| 第1章 | Chapter 1: Introduction | `#L260` | 5 | 未建（用户指令跳过建页） |
| 第2章 | Chapter 2: Governing equations | `#L376` | 2 | 未建（用户指令跳过建页） |
| 第3章 | Chapter 3: Particle-fluid interaction forces | `#L508` | 6 | 未建（用户指令跳过建页） |
| 第4章 | Chapter 4: Heat transfer | `#L1215` | 1 | 未建（用户指令跳过建页） |
| 第5章 | Chapter 5: Coarse Grain Model | `#L1349` | 10 | 未建（用户指令跳过建页） |
| 第8章 | Chapter 8: 2-way Fluent coupling | `#L1916` | 4 | 未建（用户指令跳过建页） |
| 第9章 | Chapter 9: 2-way Fluent semi-resolved coupling | `#L2088` | 2 | 未建（用户指令跳过建页） |
> 解析说明：TITLE-CHECK 验收 OK；但第 6 章（从 `### 6.1. Fluid phase calculation` #L1455 起）与第 7 章（从 `### 7.1. Mesh generation` #L1858 起）的 h2 章题在 md 中缺失（仅目录保留），正文未手改。个别标题缺空格（`1.2.Why`、`6.4.Two-way`、`9.1.Technical` 等）。

## 台账（逐节判定）

| 节 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| 1.1. Granular-fluid systems | #L272-#L293 | 未建 | 用户指令跳过建页；Chapter 1: Introduction 的 1.1. Granular-fluid systems。 | — |
| 1.2.Why is it so complicated to model these systems? | #L294-#L299 | 未建 | 用户指令跳过建页；Chapter 1: Introduction 的 1.2.Why is it so complicated to model these systems?。 | — |
| 1.3.Why not just CFD? | #L300-#L319 | 未建 | 用户指令跳过建页；Chapter 1: Introduction 的 1.3.Why not just CFD?。 | — |
| 1.4.Why couple DEM and CFD together? | #L320-#L339 | 未建 | 用户指令跳过建页；Chapter 1: Introduction 的 1.4.Why couple DEM and CFD together?。 | — |
| 1.5.What are the available DEM-CFD coupling modes? | #L340-#L381 | 未建 | 用户指令跳过建页；Chapter 1: Introduction 的 1.5.What are the available DEM-CFD coupling modes?。 | — |
| 2.1. Particle phase modeling | #L382-#L419 | 未建 | 用户指令跳过建页；Chapter 2: Governing equations 的 2.1. Particle phase modeling。 | — |
| 2.2. Fluids modeling | #L420-#L521 | 未建 | 用户指令跳过建页；Chapter 2: Governing equations 的 2.2. Fluids modeling。 | — |
| 3.1. Pressure gradient force | #L522-#L529 | 未建 | 用户指令跳过建页；Chapter 3: Particle-fluid interaction forces 的 3.1. Pressure gradient force。 | — |
| 3.2. Drag force | #L530-#L974 | 未建 | 用户指令跳过建页；Chapter 3: Particle-fluid interaction forces 的 3.2. Drag force。 | — |
| 3.3.Virtual mass force | #L975-#L1016 | 未建 | 用户指令跳过建页；Chapter 3: Particle-fluid interaction forces 的 3.3.Virtual mass force。 | — |
| 3.4. Lift force | #L1017-#L1084 | 未建 | 用户指令跳过建页；Chapter 3: Particle-fluid interaction forces 的 3.4. Lift force。 | — |
| 3.5. Fluid-generated torque | #L1085-#L1110 | 未建 | 用户指令跳过建页；Chapter 3: Particle-fluid interaction forces 的 3.5. Fluid-generated torque。 | — |
| 3.6.Turbulent dispersion force | #L1111-#L1252 | 未建 | 用户指令跳过建页；Chapter 3: Particle-fluid interaction forces 的 3.6.Turbulent dispersion force。 | — |
| 4.1. Heat transfer between fluid and particle | #L1253-#L1368 | 未建 | 用户指令跳过建页；Chapter 4: Heat transfer 的 4.1. Heat transfer between fluid and particle。 | — |
| 5.1. Momentum transfer using CGM | #L1369-#L1420 | 未建 | 用户指令跳过建页；Chapter 5: Coarse Grain Model 的 5.1. Momentum transfer using CGM。 | — |
| 5.2. Heat transfer using CGM | #L1421-#L1454 | 未建 | 用户指令跳过建页；Chapter 5: Coarse Grain Model 的 5.2. Heat transfer using CGM。 | — |
| 6.1. Fluid phase calculation | #L1455-#L1468 | 未建 | 用户指令跳过建页；第6章（h2 章题未解析） 的 6.1. Fluid phase calculation。 | — |
| 6.2. Source terms linearization | #L1469-#L1514 | 未建 | 用户指令跳过建页；第6章（h2 章题未解析） 的 6.2. Source terms linearization。 | — |
| 6.3. Lagrangian to Eulerian mapping | #L1515-#L1764 | 未建 | 用户指令跳过建页；第6章（h2 章题未解析） 的 6.3. Lagrangian to Eulerian mapping。 | — |
| 6.4.Two-way coupling algorithm | #L1765-#L1796 | 未建 | 用户指令跳过建页；第6章（h2 章题未解析） 的 6.4.Two-way coupling algorithm。 | — |
| 6.5. Sub-stepping algorithm | #L1797-#L1857 | 未建 | 用户指令跳过建页；第6章（h2 章题未解析） 的 6.5. Sub-stepping algorithm。 | — |
| 7.1. Mesh generation | #L1858-#L1865 | 未建 | 用户指令跳过建页；第7章（h2 章题未解析） 的 7.1. Mesh generation。 | — |
| 7.2. Simulation setup | #L1866-#L1895 | 未建 | 用户指令跳过建页；第7章（h2 章题未解析） 的 7.2. Simulation setup。 | — |
| 7.3. 1-way coupling limitations | #L1896-#L1917 | 未建 | 用户指令跳过建页；第7章（h2 章题未解析） 的 7.3. 1-way coupling limitations。 | — |
| 8.1. General information | #L1918-#L1935 | 未建 | 用户指令跳过建页；Chapter 8: 2-way Fluent coupling 的 8.1. General information。 | — |
| 8.2. Mesh generation | #L1936-#L1943 | 未建 | 用户指令跳过建页；Chapter 8: 2-way Fluent coupling 的 8.2. Mesh generation。 | — |
| 8.3. CFD simulation setup | #L1944-#L2037 | 未建 | 用户指令跳过建页；Chapter 8: 2-way Fluent coupling 的 8.3. CFD simulation setup。 | — |
| 8.4. 2-way coupling limitations | #L2038-#L2099 | 未建 | 用户指令跳过建页；Chapter 8: 2-way Fluent coupling 的 8.4. 2-way coupling limitations。 | — |
| 9.1.Technical aspects of the semi-resolved method | #L2100-#L2117 | 未建 | 用户指令跳过建页；Chapter 9: 2-way Fluent semi-resolved coupling 的 9.1.Technical aspects of the semi-resolved method。 | — |
| 9.2. Usage guidelines: Unresolved vs. Semi-Resolved | #L2118-#L2368 | 未建 | 用户指令跳过建页；Chapter 9: 2-way Fluent semi-resolved coupling 的 9.2. Usage guidelines: Unresolved vs. Semi-Resolved。 | — |

## 本书能回答什么

- DEM-CFD 耦合的控制方程、颗粒相与流体相建模假设。
- 颗粒-流体相间力（压力梯度力、曳力、虚拟质量力、升力、流体诱导扭矩、湍流弥散力）与传热关联式。
- 粗粒化（CGM）动量/传热缩放、双向耦合算法、子步算法与源项线性化。
- 单向、双向、半解析耦合的网格生成、CFD 设置边界条件与适用范围/限制。

## 本书不能回答什么

- Rocky 软件界面操作与 DEM 接触模型全量参数（另见 Rocky User Manual 入库页）。
- Fluent 求解器内部模型理论全貌（见 Fluent 理论手册入库页）。
- 本批未建任何知识页，具体公式逐项未提取。

## 图清单

共 29 张图（图链 29 = 图文件 29；有题 19、整页无题 10），详见 `30-wiki/figures/figures-Rocky CFD Coupling Technical Manual_Ansys_2024 R2_2024.md`。

## 与既有页的分工

- 化工原理的颗粒沉降与阻力分区 → [[颗粒与流体的相对运动阻力]]。
- 固液分散/悬浮的工程判据 → [[固体颗粒的分散与悬浮]]。
- DEM 软件操作与教程案例 → 既有 Rocky User Manual / Rocky Tutorial Guide 入库页。

## 溯源约定

本书引用统一写成 `《Rocky CFD Coupling Technical Manual》§节号（#L行号）`，行号是 `20-md/流体仿真/Rocky CFD Coupling Technical Manual_Ansys_2024 R2_2024.md` 的绝对行号（1 起）。
