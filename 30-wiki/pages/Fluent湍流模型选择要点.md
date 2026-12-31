---
type: concept
title: Fluent湍流模型选择要点
question: Fluent 的 RANS 湍流模型（Spalart-Allmaras、k-ε、k-ω、GEKO 等）各自适合什么流动，手册推荐与不推荐哪些选择？
description: 依据 Fluent 2024 R2 用户指南 §15.2.1，整理默认湍流模型、SA、k-ε、k-ω/BSL/SST、GEKO 与低雷诺数项的适用场合和限制。
aliases: [Fluent湍流模型, RANS模型选择, Spalart-Allmaras, k-ω SST, GEKO]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.2
    lines: "#L61493-#L61604"
related: ["[[Fluent空间离散格式的选择]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]", "[[Ansys Fluent Theory Guide]]", "[[Fluent加厚火焰模型-适用流动与反应设置]]"]
supersedes: []
updated: 2026-12-16
---

# Fluent湍流模型选择要点

## 定义

Fluent 提供 RANS、SRS 等湍流模型系列；§15.2 先讨论模型选择的一般原则，再分述 RANS 模型（来源：§15.2，`#L61493-#L61604`）。手册强调没有对所有问题都最优的单一湍流模型，需结合流动物理、已有工程经验、精度要求、计算资源与时间选择（`#L61495`）。

## 默认模型

从 Fluent 2020 R1 起，默认湍流模型为 $k$-$\omega$ SST，适用于大多数工程流动；它相比 $k$-$\varepsilon$ 产生较低的涡黏度，能更准确预测分离，但在某些情况下稳定性较差，可能需要调整求解设置（`#L61497`、`#L61557`）。默认模型仅在读入网格进入求解器时生效，不会改变已有 case 文件（`#L61501-#L61503`）。

## 主要 RANS 模型与适用性

| 模型 | 手册评价与适用条件 | 注意事项 |
|:--|:--|:--|
| Spalart-Allmaras | 单方程模型，为航空/航天壁面边界层设计，对逆压梯度边界层表现好，在透平机械中渐受欢迎 | 不宜作通用模型，对自由剪切流标定差（如射流误差大） |
| $k$-$\varepsilon$（Realizable 推荐） | 工业 CFD 主力，稳健、经济、对 wide range 湍流精度合理 | 对逆压梯度和边界层分离不敏感，常推迟/低估分离；推荐 Realizable，配合 Enhanced Wall Treatment 或 Menter-Lechner 近壁处理；光滑表面逆压分离流动不建议用 |
| 标准 $k$-$\omega$ | 可积到黏性底层，对逆压边界层与分离预测较好 | 对自由来流值敏感，手册一般不推荐 |
| BSL / SST $k$-$\omega$ | 为规避标准 $k$-$\omega$ 的自由来流敏感性而设计；SST 经标定可准确算光滑表面分离；航空流动常用，壁面边界层精度通常高于 SA | 默认 SST；低涡黏度可能带来稳定性问题 |
| GEKO | 单模型兼顾宽应用范围，含 4 个可调参数；默认强，一般只需调 $C_{SEP}$ 改变对边界层分离的敏感性；$C_{SEP}=1$ 近似 $k$-$\varepsilon$，1.75 接近 SST | 调参需高质量实验数据支撑，避免误调 |

（以上见 `#L61523-#L61603`。表中 $C_{MIX}$、$C_{NW}$、$C_{JET}$ 等参数的影响见 `#L61565-#L61597`。）

## 低雷诺数项与近壁处理

$k$-$\omega$ 模型的低雷诺数项（low-Re）可模拟层流-湍流转捩，但标定并不充分；对壁面边界层转捩，手册更推荐 SST 配合 Transition SST、Intermittency Transition 或 Transition $k$-$kl$-$\omega$ 模型，因此不鼓励使用 low-Re 项（`#L61557-#L61559`）。

各模型的完整控制方程与模型常数推导见 [[Ansys Fluent Theory Guide]]（理论手册，本批未建页）。
