---
type: concept
title: Fluent宏观颗粒模型MPM-适用条件与限制
question: Fluent 的宏观颗粒模型（MPM）适用于什么尺度与条件的颗粒流动，哪些场景禁止使用或须特殊处理？
description: MPM 的适用前提（颗粒占据多个网格单元、雷诺数低、密度比近 1、三维）与禁止/慎用场景、需人工处理的限制一览。
aliases: ["MPM适用条件", "宏观颗粒模型限制", "Macroscopic Particle Model"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §25.1–§25.2
    lines: "#L84288-#L84318"
related: ["[[Fluent宏观颗粒模型MPM-加载与启用流程]]", "[[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]]", "[[Fluent宏观颗粒模型MPM-曳力模型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宏观颗粒模型MPM-适用条件与限制

> 覆盖：《Ansys Fluent User's Guide》§25.1–§25.2（#L84288-#L84318）。页型：P-04 查表页。

## 查询对象与口径
查询键为适用前提、禁用场景与人工处理要求，判定口径取自 §25.1 与 §25.4 相关限制。

## 键值表


### 定义

MPM（Macroscopic Particle Model）是 Ansys Fluent 的附加模块（add-on module），基于一组 UDF 函数，用来模拟流体流动中宏观颗粒的输运、颗粒-颗粒与颗粒-壁面相互作用以及颗粒跟踪（《Ansys Fluent User's Guide》§25.1，`#L84290`）。

### 判据：适用条件

- **网格分辨率**：颗粒直径方向至少被 20–30 个流体网格解析（`#L84290`）。
- **流动条件**：手册明确 MPM 不是通用模型；对 $Re_p \ll 1$、流体与颗粒密度比 $\rho_f/\rho_p$ 在 1 量级的宏观颗粒运动给出好结果；其他 $Re_p$ 与密度比下曳力预测可能不准，此时仅当曳力不重要时可用（`#L84292`）。
- **维度**：MPM 只支持三维（3D）（§25.2，`#L84318`）。

### 限制（不得使用或须人工处理的场景）

| 限制项 | 手册说明 |
|:--|:--|
| 质量传递与辐射 | 不能模拟（`#L84296`） |
| 运动/变形网格 | 与 moving/deforming meshes 不兼容（`#L84298`） |
| 密堆积颗粒 | 不支持，因为每个颗粒时间步只处理一次碰撞事件（`#L84300`） |
| DPM 颗粒 | 与 DPM 颗粒之间无直接相互作用（碰撞）（`#L84302`） |
| 多相流模型耦合 | 可以耦合，但质量、动量、热量源项须手动设置（`#L84304`） |
| 颗粒跟踪子迭代 | 不支持在一个时间步内对 MPM 颗粒轨迹再做子迭代（`#L84308`） |
| 网格接口 | 与 mesh interfaces 不兼容（`#L84310`） |

### 适用范围与边界

上述适用条件是手册给出的经验范围，超出时曳力精度无保证（`#L84292`）；手册未给出误差上界。加载后的模型设置见 [[Fluent宏观颗粒模型MPM-曳力模型选择]] 与 [[Fluent宏观颗粒模型MPM-颗粒跟踪与初始化]]]。

## 相关
- [[Fluent宏观颗粒模型MPM-加载与启用流程]]
- [[Fluent宏观颗粒模型MPM-稳态与瞬态求解要求]]
- [[Fluent宏观颗粒模型MPM-曳力模型选择]]
- [[Ansys Fluent User's Guide]]
