---
type: source
title: Rocky Technical Manual
question: 《Rocky Technical Manual》（2024 R2）的 DEM 物理模型、柔性颗粒、统计模块与数值实现各章讲什么、入库状态如何？
description: Ansys《Rocky Technical Manual》（2024 R2，112 页）入库页：5 章 19 个三级节、56 个四级节，逐节台账全部未建；本批按用户指令跳过建页。
aliases: [Rocky Technical Manual, Rocky 技术手册, Rocky DEM 技术手册]
domain: 离散元
status: draft
confidence: high
sources:
  - book: Rocky Technical Manual_Ansys_2024 R2_2024
    section: 全书
    lines: "#L1-#L2634"
related: ["[[颗粒与流体的相对运动阻力]]", "[[固体颗粒的分散与悬浮]]"]
supersedes: []
updated: 2026-12-16
---

# Rocky Technical Manual

## 书目信息

| 项 | 内容 |
|:---|:---|
| 书名 | Rocky Technical Manual |
| 著者 | Ansys（ANSYS, Inc.） |
| 版次 | 2024 R2（Release 2024 R2，July 2024） |
| 出版 | ANSYS, Inc. |
| 入库夹 | `Rocky Technical Manual_Ansys_2024 R2_2024` |
| 正文 md | 2,634 行，112 个页锚点，172 个独立公式，66 张图（有题 38、整页无题 28） |
| 解析 | MinerU basic 档，2026-12-16 入库；验收通过（锚点 112、公式 172、图链 66=图文件 66、标题 OK） |
| 建页状态 | **全书未建页**：用户指令本批跳过建页，仅做解析入库与台账登记 |

## 这本书的定位

Ansys Rocky 技术手册：第 1 章 DEM 介绍；第 2 章 Rocky 中的物理模型（接触力模型、黏附力模型、滚动阻力模型、破碎模型、磨损模型、热模型、粗粒化模型）；第 3 章柔性颗粒（柔性颗粒类型、关节模型、单元阻尼、关节断裂模型）；第 4 章统计模块（统计类型、碰撞统计模块、CFD 耦合颗粒统计、能量谱模块）；第 5 章杂项（接触检测、时间步计算、筛分粒径计算、颗粒取向）。

## 章结构与覆盖概况

全书 5 章（h2 共 5 个）、h3 共 19 个、h4 56 个；本批 19 个三级节全部未建。

| 章 | 标题 | 起始行 | 节数 | 建页情况 |
|:---|:---|:---|:---:|:---|
| 第1章 | Chapter 1: Introduction to DEM | `#L247` | 0 | 未建（用户指令跳过建页） |
| 第2章 | Chapter 2: Physical models in Rocky | `#L273` | 7 | 未建（用户指令跳过建页） |
| 第3章 | Chapter 3: Flexible particles in Rocky | `#L1301` | 4 | 未建（用户指令跳过建页） |
| 第4章 | Chapter 4: Statistics modules in Rocky | `#L1797` | 4 | 未建（用户指令跳过建页） |
| 第5章 | Chapter 5: Miscellaneous Topics | `#L2350` | 4 | 未建（用户指令跳过建页） |
> 解析说明：TITLE-CHECK 验收 OK；个别标题缺空格（`2.5.Wear model`、`5.2.Timestep calculations` 等），章节导言段未单列标题，均未手改 20-md。

## 台账（逐节判定）

| 节 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| 2.1. Contact force models | #L277-#L568 | 未建 | 用户指令跳过建页；Chapter 2: Physical models in Rocky 的 2.1. Contact force models。 | — |
| 2.2. Adhesive force models | #L569-#L666 | 未建 | 用户指令跳过建页；Chapter 2: Physical models in Rocky 的 2.2. Adhesive force models。 | — |
| 2.3. Rolling resistance models | #L667-#L734 | 未建 | 用户指令跳过建页；Chapter 2: Physical models in Rocky 的 2.3. Rolling resistance models。 | — |
| 2.4. Breakage models | #L735-#L946 | 未建 | 用户指令跳过建页；Chapter 2: Physical models in Rocky 的 2.4. Breakage models。 | — |
| 2.5.Wear model | #L947-#L1004 | 未建 | 用户指令跳过建页；Chapter 2: Physical models in Rocky 的 2.5.Wear model。 | — |
| 2.6.Thermal model | #L1005-#L1128 | 未建 | 用户指令跳过建页；Chapter 2: Physical models in Rocky 的 2.6.Thermal model。 | — |
| 2.7. Coarse-grain model | #L1129-#L1306 | 未建 | 用户指令跳过建页；Chapter 2: Physical models in Rocky 的 2.7. Coarse-grain model。 | — |
| 3.1. Flexible particle types | #L1307-#L1396 | 未建 | 用户指令跳过建页；Chapter 3: Flexible particles in Rocky 的 3.1. Flexible particle types。 | — |
| 3.2. Joint models | #L1397-#L1604 | 未建 | 用户指令跳过建页；Chapter 3: Flexible particles in Rocky 的 3.2. Joint models。 | — |
| 3.3. Element damping | #L1605-#L1652 | 未建 | 用户指令跳过建页；Chapter 3: Flexible particles in Rocky 的 3.3. Element damping。 | — |
| 3.4. Joint breakage models | #L1653-#L1802 | 未建 | 用户指令跳过建页；Chapter 3: Flexible particles in Rocky 的 3.4. Joint breakage models。 | — |
| 4.1. Statistics types in Rocky | #L1803-#L1926 | 未建 | 用户指令跳过建页；Chapter 4: Statistics modules in Rocky 的 4.1. Statistics types in Rocky。 | — |
| 4.2. Collision statistics modules | #L1927-#L2193 | 未建 | 用户指令跳过建页；Chapter 4: Statistics modules in Rocky 的 4.2. Collision statistics modules。 | — |
| 4.3. CFD coupling particle statistics | #L2194-#L2237 | 未建 | 用户指令跳过建页；Chapter 4: Statistics modules in Rocky 的 4.3. CFD coupling particle statistics。 | — |
| 4.4. Energy spectra modules | #L2238-#L2351 | 未建 | 用户指令跳过建页；Chapter 4: Statistics modules in Rocky 的 4.4. Energy spectra modules。 | — |
| 5.1. Contact detection | #L2352-#L2405 | 未建 | 用户指令跳过建页；Chapter 5: Miscellaneous Topics 的 5.1. Contact detection。 | — |
| 5.2.Timestep calculations | #L2406-#L2459 | 未建 | 用户指令跳过建页；Chapter 5: Miscellaneous Topics 的 5.2.Timestep calculations。 | — |
| 5.3. Sieve size calculation | #L2460-#L2493 | 未建 | 用户指令跳过建页；Chapter 5: Miscellaneous Topics 的 5.3. Sieve size calculation。 | — |
| 5.4. Particle orientation | #L2494-#L2634 | 未建 | 用户指令跳过建页；Chapter 5: Miscellaneous Topics 的 5.4. Particle orientation。 | — |

## 本书能回答什么

- DEM 接触力、黏附、滚动阻力、破碎、磨损、热与粗粒化（CGM）各物理模型的公式与参数含义。
- 柔性颗粒的建模类型、关节模型、单元阻尼与关节断裂。
- Rocky 的碰撞/CFD 耦合颗粒统计、能量谱模块与时间步/筛分粒径/接触检测等数值实现细节。

## 本书不能回答什么

- Rocky 的 GUI 操作与教程案例（见 Rocky User Manual 与 Rocky Tutorial Guide 入库页）。
- Rocky 与 Fluent 耦合的相间力/传热/数据交换流程（见 [[Rocky CFD Coupling Technical Manual]]）。
- 本批未建任何知识页，具体公式未逐项提取。

## 图清单

共 66 张图（图链 66 = 图文件 66；有题 38、整页无题 28），详见 `30-wiki/figures/figures-Rocky Technical Manual_Ansys_2024 R2_2024.md`。

## 与既有页的分工

- 化工原理中的颗粒沉降与阻力分区 → [[颗粒与流体的相对运动阻力]]。
- 固液分散/悬浮的工程判据 → [[固体颗粒的分散与悬浮]]。
- Rocky 软件操作与 DEM-CFD 耦合 → 既有 Rocky 入库页与 [[Rocky CFD Coupling Technical Manual]]。

## 溯源约定

本书引用统一写成 `《Rocky Technical Manual》§节号（#L行号）`，行号是 `20-md/流体仿真/Rocky Technical Manual_Ansys_2024 R2_2024.md` 的绝对行号（1 起）。
