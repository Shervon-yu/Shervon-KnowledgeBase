---
type: concept
title: Fluent材料库与材料类型速查
question: Fluent 有哪六类材料，固体材料需要哪些物性，各内置材料数据库规模与许可条件是什么？
description: 依据 §8.1.1–§8.1.2，速查六类材料、固体材料物性要求（稳态压力基仅导热必需）、Fluent 与 GRANTA MDS 数据库规模及许可规则、材料副本独立性。
aliases: [材料类型, 材料数据库, GRANTA MDS, propdb.scm, 固体材料物性]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.1.1
    lines: "#L49408-#L49413"
  - book: Ansys Fluent User's Guide
    section: §8.1.2
    lines: "#L49414-#L49443"
related: ["[[Fluent材料创建编辑与用户数据库流程]]", "[[Fluent混合物材料-组分物性副本不自动传播]]", "[[FluentUDS扩散率-各向同性与各向异性选项速查]]", "[[Fluent辐射物性-吸收散射系数与WSGGM路径口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent材料库与材料类型速查

## 材料类型（§8.1.2，`#L49414-#L49443`）

| 材料类型 | 适用场景 | 说明 |
|---|---|---|
| fluid（流体） | 单相流、组分输运中的物种 | 按名称与物性关联，赋给单元区/边界条件 |
| solid（固体） | 固体导热、壳体/固体区 | 仅需少数物性（见下表） |
| mixture（混合物） | 物种输运 | 由各组分流体材料组成；从库复制混合材料时其全部组分自动一并复制（§8.1.3，`#L49505`） |
| combusting-particles | 离散相模型（DPM） | 仅创建对应颗粒注射后可用 |
| droplet-particles | DPM | 同上 |
| inert-particles | DPM | 同上 |

## 固体材料物性（§8.1.1，`#L49408-#L49413`）

- 需定义：**density、thermal conductivity、heat capacity**；模拟半透明介质时另需辐射物性。
- 热导率可给常数、温度函数或 UDF；比热可给常数或温度函数；**密度只能给常数**。
- 压力基求解器：稳态且无运动固体区时，固体的密度与比热**不参与计算**（不必需）；但比热仍列在固体物性列表中，稳态时仅用于后处理焓值。

## 内置数据库（§8.1.2）

| 数据库 | 规模/位置 | 许可与要点 |
|---|---|---|
| Ansys Fluent 全局材料库 | 约 **675** 种预定义材料；`…/fluent24.2.0/cortex/lib/propdb.scm` | 随 Fluent 自带；复制到本地后可改，不改全局库 |
| Ansys GRANTA MDS | **700+** 固体材料（GRANTA Materials Data for Simulation） | 需**独立许可**；许可保持 30 分钟或至程序关闭（先到者），再次访问重置计时；无许可时只显示描述不能复制（`#L49461-#L49464`、`#L49548-#L49569`） |
| 用户自定义材料库 | .scm 文件 | 可自建、批量复制、导出材料（流程见 [[Fluent材料创建编辑与用户数据库流程]]），`#L49630-#L49827` |

## 边界提示

- 材料是**纯流体**与**混合物组分**两种独立对象：编辑纯流体不会改到混合物中的同一组分，建议复制并重命名后再改（`#L49471`）。详见 [[Fluent混合物材料-组分物性副本不自动传播]]。
- 本地材料列表随 case 文件保存（`#L49596-#L49601`）。新材料仅对当前问题可用，不写回 Fluent 数据库（`#L49570-#L49595`）。
- 扩展物性的输入细则另见：UDS 扩散率 [[FluentUDS扩散率-各向同性与各向异性选项速查]]；辐射物性 [[Fluent辐射物性-吸收散射系数与WSGGM路径口径]]；固体各向异性导热 [[Fluent固体各向异性导热-六种张量选项与求解器限制]]。
- 出处：[[Ansys Fluent User's Guide]] §8.1.1–§8.1.2。
