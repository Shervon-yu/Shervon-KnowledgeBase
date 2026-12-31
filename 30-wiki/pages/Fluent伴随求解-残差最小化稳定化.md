---
type: concept
title: Fluent伴随求解-残差最小化稳定化
question: Fluent 伴随求解的残差最小化（Residual Minimization）稳定化采用什么算法，它保证什么、内存代价如何计算？
description: 依据用户指南 §48.2.3.2.1，说明残差最小化是 GMRES 型 Krylov 子空间最小残差法，保证总残差下降；内存约正比于方程数 ×（模态数 + 回收模态数），另有子迭代与 AMG 设置。
aliases: [adjoint residual minimization, adjoint GMRES, Krylov stabilization]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.3.2.1
    lines: "#L129928-#L129975"
related: ["[[Fluent伴随求解-稳定化方案]]", "[[Fluent伴随求解-耗散稳定化]]", "[[Fluent伴随求解器-离散伴随原理]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-残差最小化稳定化

> 覆盖：《Ansys Fluent User's Guide》§48.1.5（`#L128761-#L128779`）与 §48.2.3.2.1 的 Residual Minimization 部分（`#L129928-#L129975`）。

## 单点断言

残差最小化是 **GMRES 型的 Krylov 子空间最小残差法**，保证总伴随残差在迭代中下降（“精确”的残差下降，区别于耗散的近似稳定化），代价是内存开销大，且每个主迭代包含多个子迭代（一个子迭代约相当于一次常规伴随迭代）（`#L128761-#L128779`、`#L129928-#L129975`）。

## 依据

- 默认参数：Number of Modes=30（Krylov 子空间模态数；增大提高收敛速度、降低最终残差，但内存与单次迭代开销增加，超过某阈值后收敛率提升明显）；Number of Recycled Modes 约等于模态数的四分之一（每次迭代保留并复用到下一次的模态数）；AMG Iterations=3（每个子迭代中求解预处理子问题的 AMG 迭代次数）（`#L129928-#L129975`）。
- 内存峰值约正比于“伴随方程数 ×（模态数 + 回收模态数）”，Apply 时打印内存估计；内存效率分析见原书 Text Command List（内存分析段，`#L129949-#L129953`）。
- 子迭代次数：首个子迭代等于模态数，之后等于模态数减回收模态数；该格式不要求 AMG 把内层残差降一个数量级，只要求不发散（`#L129928-#L129975`）。
- 启用时机：先不加稳定化运行，待伴随残差开始发散时再用残差最小化；Blended 策略会自动完成该切换（`#L129969-#L129975`）。

## 适用范围与边界

- 只有在启用残差最小化时，Initialize Stabilization 才会出现在对话框中（`#L130062-#L130066`）。
- 策略选择与耗散参数见 [[Fluent伴随求解-稳定化方案]]；耗散机理见 [[Fluent伴随求解-耗散稳定化]]；残差监控见 [[Fluent伴随求解-停止判据与残差诊断]]。

## 相关

- [[Fluent伴随求解-稳定化方案]]：None/Blended/自动化切换与默认参数对照。
- [[Fluent伴随求解器-离散伴随原理]]：被最小化残差的伴随方程。
- [[Fluent伴随求解-耗散稳定化]]：低内存的替代稳定化。
