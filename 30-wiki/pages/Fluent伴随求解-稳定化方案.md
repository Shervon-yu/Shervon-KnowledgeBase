---
type: concept
title: Fluent伴随求解-稳定化方案
question: Fluent 伴随求解的耗散（Dissipation）与残差最小化（Residual Minimization）两类稳定化策略各是什么、默认参数多少、按什么条件切换与初始化？
description: 依据用户指南 §48.2.3.2.1，按选择任务—候选对照—推荐分支整理 None/Blended 与耗散、残差最小化两类的机理、默认参数、启用与切换时机。
aliases: [adjoint stabilization, Stabilized Strategy, Dissipation, Residual Minimization, 伴随稳定化]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.3.2.1
    lines: "#L129862-#L129975"
related: ["[[Fluent伴随求解-耗散稳定化]]", "[[Fluent伴随求解-残差最小化稳定化]]", "[[Fluent伴随求解器-离散伴随原理]]", "[[Fluent伴随残差诊断-不收敛原因与命令]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-稳定化方案

> 覆盖：《Ansys Fluent User's Guide》§48.1.5（`#L128759-#L128779`）与 §48.2.3.2.1 Stabilization Strategies, Schemes, and Settings（`#L129862-#L129975`）。

## 选择任务与约束

伴随方程线性，高雷诺数、强剪切、复杂几何下小尺度不稳定会增长并波及全计算域；需在 Stabilization Settings 对话框选一类或混合两类稳定化（`#L128761-#L128779`、`#L129862-#L129888`）。约束是 Stabilization Settings 对话框内的 Type、格式与默认参数；数值不收敛的其它原因（网格、流场、模型）不在本选择内。

## 候选×准则对照

| 候选 | 机理 | 默认参数 | 代价与边界 |
|:--|:--|:--|:--|
| None | 只用当前单一格式（Current Scheme） | Damping Factor=1、Damping Relaxation=0.9、Damping Order=2、Suppression 启用；Number of Modes=30、Number of Recycled Modes≈模态数/4、AMG Iterations=3 | 无稳定化；残差发散时不适用 |
| Dissipation（耗散） | 非线性阻尼＋跟踪标记只作用不稳定区；耗散阶比伴随空间阶高一阶，故不影响形式精度 | 同上耗散四项（`#L129890-#L129926`） | 干预最小、最省资源；强耗散区留斑点/条纹，可后处理平滑（`#L129926`） |
| Residual Minimization（残差最小化） | GMRES 型 Krylov 子空间最小残差法；保证总伴随残差迭代下降 | 模态数 30、回收模态≈1/4、AMG 迭代 3 个（`#L129928-#L129975`） | 内存峰值约∝方程数×(模态数+回收模态数)；每主迭代含多个子迭代，一个子迭代≈一次常规伴随迭代（`#L129949-#L129953`） |
| Blended（混合策略） | 先执行第一种格式（None 或 Dissipation），再切换到第二种（Residual Minimization） | Auto Detection? 自动切换；也可用 Iterations 指定第一种格式迭代数作显式切换点，并设第二种格式 Max Iterations | 第一次计算后后续计算默认从第二种格式开始；残差跳变（如网格变形后）点 Initialize Strategy 从头开始（`#L129862-#L129888`） |

## 推荐分支

- 先不加稳定化运行；待伴随残差开始发散时再用残差最小化，Blended 策略会自动完成该切换（`#L129969-#L129975`）。
- 需要自动从耗散过渡到残差最小化时选 Blended + Auto Detection；需要固定切换点则显式给 Iterations。
- 复杂算例用对话框 **Complex Case** 按钮：先用耗散压制局部发散模态，再用残差最小化，可能需更多迭代或更大阻尼因子（如 100）（`#L129862-#L129888`）。
- 对话框 Default 恢复默认；Initialize Stabilization 只在启用残差最小化时出现（`#L130062-#L130066`）；Initialize Strategy 只在 Blended 模式出现（`#L129862-#L129888`）。

## 验证与检查要求

- 总体伴随残差应单调下降或停滞；否则用 Initialize Stabilization 清除已识别不稳定模态（不改变当前伴随解）（`#L130064-#L130066`）。
- 残差不下沉时先按 [[Fluent伴随残差诊断-不收敛原因与命令]] 排查流场收敛、网格质量、边界条件与不支持的模型；流场状态决定伴随解（[[Fluent伴随求解器-离散伴随原理]]）。
- 耗散与残差最小化的机理细节分别见 [[Fluent伴随求解-耗散稳定化]]、[[Fluent伴随求解-残差最小化稳定化]]。

## 相关

- [[Fluent伴随求解-耗散稳定化]]：耗散阻尼的作用方式与代价。
- [[Fluent伴随求解-残差最小化稳定化]]：Krylov 残差下降与内存口径。
- [[Fluent伴随求解-停止判据与残差诊断]]：残差监控与默认判据。
