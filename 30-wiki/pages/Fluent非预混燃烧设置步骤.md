---
type: concept
title: Fluent非预混燃烧设置步骤
question: Fluent 非预混燃烧模型在启用前要满足什么条件，问题类型有哪些选项，单混合分数问题的标准设置流程是什么？
description: 依据 Fluent 2024 R2 用户指南 §20.1.1，说明非预混燃烧的前置条件、问题类型选项与六步查表建模流程。
aliases: [非预混燃烧, Non-Premixed Combustion, diffusion flamelet, equilibrium chemistry]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1
    lines: "#L72547-#L72673"
related: ["[[Fluent湍流模型选择要点]]", "[[Fluent空间离散格式的选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-15
---

# Fluent非预混燃烧设置步骤

## 定义

非预混燃烧模型用混合分数描述反应系统；启用前需先在 Viscous 模型中开启湍流计算，非绝热情形还要开启传热（及必要时的辐射）（来源：§20.1.1.1，`#L72595-#L72607`）。

## 问题类型选项

Species Model 对话框（Chemistry 选项卡）中需选择（§20.1.1.2，`#L72609-#L72625`）：

- **非预混或部分预混**模型选项；
- **化学平衡、稳态扩散火焰面、非稳态扩散火焰面、柴油非稳态火焰面**之一；
- **绝热或非绝热**建模选项；
- （仅平衡模型）是否加入 secondary stream；
- （仅平衡模型）燃料和/或第二股气流组成是否用经验给定。

## 单混合分数问题的设置流程

手册给出的六步流程（§20.1.1.3，`#L72627-#L72673`）：

1. 选择化学描述：chemical equilibrium、steady diffusion flamelet、unsteady diffusion flamelet 或 diesel unsteady flamelet。
2. 指明问题为绝热或非绝热。
3. 仅稳态扩散火焰面模型：若自行生成火焰面，导入火焰面文件或合适的 CHEMKIN 机理文件。
4. 定义反应系统各股气流的化学边界组分；若导入火焰面，则此步不适用。
5. 仅稳态扩散火焰面模型：若要生成火焰面，计算组分质量分数、密度、温度随混合分数和标量耗散率变化的火焰面状态关系。
6. 计算最终化学查表（look-up table）：在给定的平均混合分数、混合分数方差以及可能的焓和标量耗散率上积分，得到平均组分质量分数、密度和温度。

查表是理论指南中相应积分式的存储结果；Fluent 计算时由平均混合分数、混合分数方差以及（若考虑）平均焓和平均标量耗散率查表得到平均组分质量分数、密度和温度（`#L72663-#L72671`）。若含 secondary stream（第二混合分数），需在单混合分数前两步的基础上，用理论指南的相应公式准备瞬时属性查表（`#L72673`）。

## 平衡化学模型

化学平衡模型由混合分数按化学平衡假设计算各组分浓度；相对于 Eddy-Dissipation 模型，可计入中间组分和解离反应，从而更真实地预测火焰温度；选择平衡化学时可启用 rich flammability limit（RFL）选项（§20.1.2，`#L72675-#L72689`）。
