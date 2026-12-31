---
type: concept
title: Fluent伴随求解-耗散稳定化
question: Fluent 伴随求解的耗散（Dissipation）稳定化靠什么抑制不稳定、为什么说它不影响形式精度，代价是什么？
description: 依据用户指南 §48.1.5 与 §48.2.3.2.1，说明耗散稳定化引入非线性阻尼并用跟踪标记只作用于不稳定区域，耗散空间阶高一阶，强耗散区可能留斑点条纹。
aliases: [adjoint dissipation, Dissipation stabilization, 伴随耗散阻尼]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.3.2.1
    lines: "#L129862-#L129926"
related: ["[[Fluent伴随求解-稳定化方案]]", "[[Fluent伴随求解-残差最小化稳定化]]", "[[Fluent伴随求解器-离散伴随原理]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-耗散稳定化

> 覆盖：《Ansys Fluent User's Guide》§48.1.5（`#L128759-#L128779`）与 §48.2.3.2.1 的 Dissipation 部分（`#L129890-#L129926`）。

## 单点断言

耗散稳定化在伴随方程中引入**非线性阻尼**，并用跟踪标记把阻尼只作用于识别出的不稳定区域（`#L128761-#L128779`）：耗散的空间阶通常比伴随方程空间阶**高一阶**，故不改变形式精度；但它干预伴随解，强耗散区可能留下斑点或条纹（后处理易平滑），是两类稳定化中更省资源的一种。

## 依据

- 不稳定的来源：伴随方程线性，对高雷诺数、强剪切或复杂几何中的小尺度不稳定，解的增长没有内在限制，少数单元不稳定会波及整个计算（`#L128761-#L128779`）。
- 耗散默认参数：Damping Factor=1、Damping Relaxation=0.9、Damping Order=2、Suppression 默认启用；耗散项 Damping Relaxation<1 使更新更慢更稳，Damping Order 越高耗散越强越局域（`#L129890-#L129926`）。
- 与残差最小化的对比及策略选择（None/Blended/自动化切换）见 [[Fluent伴随求解-稳定化方案]]。

## 适用范围与边界

- 耗散是“近似”稳定化：它抑制不稳定而非精确保证总残差单调下降（后者是残差最小化，见 [[Fluent伴随求解-残差最小化稳定化]]）。
- 耗散只解决迭代不稳定；流场未收敛、网格差或模型不支持的问题见 [[Fluent伴随残差诊断-不收敛原因与命令]]。

## 相关

- [[Fluent伴随求解-稳定化方案]]：何时启用、如何与残差最小化混合。
- [[Fluent伴随求解器-离散伴随原理]]：耗散所稳定化的伴随方程。
- [[Fluent伴随求解-观测导数后处理与场变量]]：Artificial Dissipation 场变量。
