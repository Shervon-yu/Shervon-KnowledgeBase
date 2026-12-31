---
type: concept
title: FluentMSMD电池模型-三种子模型选型与建模流程
question: Fluent 电池模型的 MSMD 方法是什么？NTGK-DCIR、ECM、Newman P2D 三种电化学子模型如何选型，通用建模流程有哪几步？
description: MSMD 多尺度多域把整电池视为正交各向异性连续体，网格无需解析微观结构，求两个电势方程；子模型有 NTGK/DCIR（经验最简）、ECM（半经验动态有限）、Newman P2D（物理最全但贵）；另有 CHT/FMU-CHT/Circuit Network 均匀热源法；建模通用流程10步。
aliases: [MSMD, Multi-Scale Multi-Domain, NTGK, Equivalent Circuit Model, Newman P2D, Fluent电池模型简介]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.1
    lines: "#L95657-#L95712"
related: ["[[FluentMSMD电池模型-设置流程总览]]", "[[Fluent电池-后处理变量-MSMD核心场与热源速查]]", "[[Fluent电势与锂电-后处理变量清单]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMSMD电池模型-三种子模型选型与建模流程

> 覆盖：§31.1 Introduction（#L95657-#L95712）

## MSMD 方法是什么

- Fluent 电池模型用于模拟单体电池或电池包的电化学与热行为 #L95657-#L95660。
- **MSMD（Multi-Scale Multi-Domain）**把整个电池当作**正交各向异性连续体**处理，网格无需解析电极微观结构；求解**两个电势方程**并得到分布式热源 #L95660-#L95680。
- MSMD 下可选三种电化学子模型，另有三种均匀热源处理方式（CHT coupling、FMU-CHT coupling、Circuit Network）#L95669-#L95690。

## 三种电化学子模型选型

| 子模型 | 定位 | 特点 | 出处 |
|:---|:---|:---|:---:|
| NTGK/DCIR | 经验模型 | 最简单、输入最少；连续解两电势；不能准确捕捉动态（惯性）响应 | #L95690-#L95705 |
| ECM（Equivalent Circuit Model） | 半经验模型 | 动态预测能力有限 | #L95705-#L95708 |
| Newman P2D | 物理模型 | 最全面、计算最贵、需要大量基础输入 | #L95708-#L95712 |

> 以上定位亦见 §31.2.3.1 Model Options 的 E-Chemistry Models 说明；本页只做选型入口。

## 通用建模流程（10 步）

1. 启动 Fluent；2. 读入网格；3. 必要时缩放网格；4. 加载电池模块并用 **Battery Model** 设置参数；5. 设置材料物性；6. 设置操作条件；7. 设置边界条件；8. 计算；9. 保存 case 与 data；10. 后处理 #L95685-#L95712。

## 边界

- MSMD 的限制（电池型号一致、nPmS 连接、导电区连续等）见 [[FluentMSMD电池模型-限制清单]]。
- 仅需电极尺度详细充放电物理时改用详细锂离子电池模型 §30.2，而不是 MSMD #L94806-#L94810。

## 相关

- [[FluentMSMD电池模型-设置流程总览]]
- [[Fluent电池-后处理变量-MSMD核心场与热源速查]]
- [[Fluent电势与锂电-后处理变量清单]]
