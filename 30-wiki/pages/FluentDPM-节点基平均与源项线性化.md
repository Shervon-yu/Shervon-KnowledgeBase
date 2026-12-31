---
type: concept
title: FluentDPM-节点基平均与源项线性化
question: Fluent DPM 的源项线性化公式是什么、带来什么数值收益，为何与节点基平均在非 DDPM 下互斥，哪些 UDF 会使线性化自动关闭？
description: 依据 Fluent 2024 R2 用户指南 §24.2.7.5，给出 S_DPM,φ=S_const+S_lin·φ、勾 Linearize Source Terms 提升稳态稳定性并允许瞬态更大时间步与欠松弛；非 DDPM 下与 Enable Node Based Averaging 互斥；
aliases: [Linearize Source Terms, source linearization, linearized-dpm-species-source-terms, linearized-dpm-mixture-fraction-source-terms, DPM source terms]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78842-#L78880"
related: ["[[FluentDPM-节点基平均-核函数与默认项]]", "[[FluentDPM-连续相相互作用与源项更新]]", "[[FluentDPM-追踪数值格式与AccuracyControl]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-节点基平均与源项线性化

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 源项线性化公式

离散相动量、能量与组分源项可对单元变量 $\phi$ 线性化（§24.2.7.5，`#L78844-#L78846`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_{DPM,\phi}=S_{const}+S_{lin}\,\phi$ | （24.6） |
| **文字式** | $\text{离散相源项}_{\phi}=\text{常数源项}+ \text{线性化系数}\times\text{单元变量}_{\phi}$ |  |

在 Numerics 页勾 **Linearize Source Terms** 启用（`#L78848`）。

## 收益与互斥

- **数值收益**：线性化显著提高稳态流动的数值稳定性；对瞬态流动通常允许 DPM 模型使用更大的时间步长与更大的欠松弛因子（`#L78850`）。
- **互斥**：对非 DDPM 情形，勾选 Linearize Source Terms 时 **Enable Node Based Averaging 不可用**（反之亦然）（`#L78848`；另见 `#L78818`）。线性化可与 Update DPM Sources Every Flow Iteration 组合使用（`#L78868`）。

## 物种/组分源项的细则

- 若使用 species transport 模型，可用 `define/models/dpm/interaction/linearized-dpm-species-source-terms?` 关闭离散相组分源项线性化（默认开启）（`#L78852-#L78854`）。
- 对非预混或部分预混燃烧，混合物分数与惰性组分（若启用）的 DPM 源项可在勾 Linearize Source Terms 后用 `define/models/dpm/interaction/linearized-dpm-mixture-fraction-source-terms? yes` 线性化；作为前提，混合物分数方程中的 DPM 源项以混合物分数的函数而非 DPM 质量来表述，输入 no 会自动禁用其线性化（`#L78856-#L78866`）。

## 不兼容的 UDF（自动禁用线性化）

混合物分数与惰性组分的线性化源项不兼容以下 UDF 宏：`DEFINE_DPM_HEAT_MASS`、`DEFINE_DPM_LAW`、`DEFINE_DPM_SOURCE`；若算例使用其中任一 UDF，线性化会被自动禁用（`#L78870-#L78880`）。

## 相关

- [[FluentDPM-节点基平均-核函数与默认项]]：与线性化互斥的节点基平均。
- [[FluentDPM-连续相相互作用与源项更新]]：DPM 源项的更新频率。
- [[FluentDPM-追踪数值格式与AccuracyControl]]：Numerics 页其他控制。
