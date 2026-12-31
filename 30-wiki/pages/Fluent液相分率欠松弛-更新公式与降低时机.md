---
type: concept
title: Fluent液相分率欠松弛-更新公式与降低时机
question: Fluent 凝固/熔化模型中液相分率如何用欠松弛因子更新，什么情况下应降低 Liquid Fraction Update，为什么不建议随意改默认值？
description: 用户指南 §27.4（P-01 单点断言，式 27.1，L93570-L93587）：液相分率按 β_{n+1}=β_n+α_β Δβ 从上一迭代更新，α_β 是 Solution Controls 的 Liquid Fraction Update 欠松弛因子；多数情况无需改默认值，稳态、连续铸造、多组分凝固或糊状区常数较大出现收敛困难时可降低以改善收敛。
aliases: [Liquid Fraction Update, liquid fraction under-relaxation, 液相分率更新, 凝固欠松弛]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §27.4
    lines: "#L93570-#L93587"
related:
  - "[[Fluent凝固熔化模型-设置流程与关键门槛]]"
  - "[[Fluent糊状区参数-阻尼曲线与振荡风险]]"
  - "[[Fluent连续铸造-拉坯速度的三种建模策略选择]]"
  - "[[Fluent凝固热浮力与溶质浮力-启用流程与条件]]"
  - "[[Fluent压力速度耦合算法与欠松弛]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent液相分率欠松弛-更新公式与降低时机

> 覆盖：《Ansys Fluent User's Guide》§27.4（#L93570-#L93587）

## 定义

Fluent 在 Solution Controls 页面用欠松弛因子更新液相分率；在 Under-Relaxation Factors 下设置 Liquid Fraction Update 的数值，即设置下式中的 $\alpha_{\beta}$（《Ansys Fluent User's Guide》§27.4，#L93574-#L93582）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\beta_{n+1}=\beta_{n}+\alpha_{\beta}\,\Delta\beta$ | （27.4-1） |
| **文字式** | $\text{液相分率}_{n+1}=\text{液相分率}_{n}+\text{液相分率欠松弛因子}\times\Delta\text{液相分率}$ |  |

**符号说明**：$\beta_{n}$ 为本次迭代的液相分率，$\beta_{n+1}$ 为下一迭代更新后的液相分率，$\alpha_{\beta}$ 为 Liquid Fraction Update 欠松弛因子，$\Delta\beta$ 为本次迭代预测的液相分率变化量（#L93582-#L93584）。$\alpha_{\beta}$ 无单位，取值来自 Solution Controls 页面输入（#L93580）。

## 何时调整

| 情形 | 建议 | 出处 |
|---|---|---|
| 一般情况 | 多数情况下无需修改 $\alpha_{\beta}$ 默认值 | §27.4，#L93586 |
| 出现收敛困难 | 降低 $\alpha_{\beta}$ 可改善解收敛；收敛困难常见于稳态计算、连续铸造模拟、多组分凝固模拟，以及使用较大糊状区常数的模拟 | §27.4，#L93586 |

## 适用范围与边界

- 原文未给出 $\alpha_{\beta}$ 的默认数值或具体下调步长；本页不补造，需在 Fluent 的 Liquid Fraction Update 字段查看/设置。
- 欠松弛是液相分率更新式的系数，不是湍流/动量方程的通用欠松弛；其效果与糊状区参数 $A_{mush}$ 过大带来的稳定性风险有关（见 [[Fluent糊状区参数-阻尼曲线与振荡风险]]）。
- 在求解耦合流动传热前，可先 patch 初始温度或求解稳态导热作为初始条件；耦合问题可稳态或瞬态求解，但由于问题非线性，多数情况下更倾向瞬态方法（#L93572）。初始条件选择不改变本页欠松弛更新式。

## 相关

- [[Fluent凝固熔化模型-设置流程与关键门槛]]：模型启用与材料/边界设置。
- [[Fluent糊状区参数-阻尼曲线与振荡风险]]：大 $A_{mush}$ 导致收敛困难与振荡。
- [[Fluent连续铸造-拉坯速度的三种建模策略选择]]：连续铸造是收敛困难场景之一。
- [[Fluent凝固热浮力与溶质浮力-启用流程与条件]]：凝固中浮力驱动流设置。
- [[Fluent压力速度耦合算法与欠松弛]]：欠松弛的通用概念。
- [[Ansys Fluent User's Guide]]：出处原书。
