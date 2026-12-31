---
type: concept
title: Fluent连续铸造-拉坯速度的三种建模策略选择
question: Fluent 模拟连续铸造时有哪三种拉坯速度处理方式，各自何时启用 Compute Pull Velocities、是否需要 patch，计算代价如何？
description: 用户指南 §27.2（P-05 选型页）：连续铸造可 ① 默认手动指定/全域 patch 常数或自定义拉坯速度（不启用 Compute Pull Velocities）；② 全程由 Fluent 根据速度边界条件计算（计算昂贵，仅当拉坯速度强烈依赖液固界面位置时推荐）；③ 只计算一次后关闭选项沿用首次迭代结果。
aliases: [continuous casting, pull velocity, Compute Pull Velocities, 拉坯速度, 连续铸造]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §27.2
    lines: "#L93516-#L93541"
related:
  - "[[Fluent凝固熔化模型-设置流程与关键门槛]]"
  - "[[Fluent凝固热浮力与溶质浮力-启用流程与条件]]"
  - "[[Fluent糊状区参数-阻尼曲线与振荡风险]]"
  - "[[Fluent液相分率欠松弛-更新公式与降低时机]]"
  - "[[Fluent凝固熔化-后处理变量与可用条件速查]]"
  - "[[Fluent空间离散格式的选择]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent连续铸造-拉坯速度的三种建模策略选择

> 覆盖：《Ansys Fluent User's Guide》§27.2（#L93516-#L93541）

## 定义

在 Fluent 的凝固/熔化计算中包含 pull velocities，可用于模拟连续铸造（continuous casting）（《Ansys Fluent User's Guide》§27.2，#L93518）。原文给出三种处理策略（#L93518-#L93540）。

## 三种策略对照（选型表）

| 策略 | Compute Pull Velocities | 额外设置 | 计算代价 / 适用条件 | 出处 |
|---|---|---|---|---|
| ① 指定常数或变动的拉坯速度（默认做法） | 不启用 | 初始化后通过 `Solution → Initialization → Patch...` patch 常数或自定义场函数；可接受对整个计算域 patch，因为只有液相分率 $\beta<1$ 时 patch 的拉坯速度才会被使用 | 无额外求解拉坯速度方程 | §27.2，#L93520-#L93530 |
| ② Fluent 在计算中按 §27.1 的 Equation 15.22 由速度边界条件持续计算 | 启用 | 除 §27.1 Setup Procedure 外无需额外输入或设置流程 | 计算昂贵；仅当拉坯速度强烈依赖液固界面位置时推荐 | §27.2，#L93532-#L93536 |
| ③ Fluent 只计算一次，随后沿用该值 | 先启用计算一轮迭代，再关闭并继续 | 无额外设置 | 后续计算使用首次迭代算出的拉坯速度 | §27.2，#L93538-#L93540 |

## 选择建议

- 默认且最简单：选策略 ①；若拉坯速度随位置变化明显，可先 patch 常数或自定义场函数（#L93520-#L93524）。
- 拉坯速度强烈依赖液固界面位置、且能接受额外计算成本：选策略 ②（#L93534）。启用 Compute Pull Velocities 及 Flow Iterations Per Pull Velocity Iteration 的位置见 §27.1（#L93458-#L93466）。
- 希望由 Fluent 算出一个非均匀分布但不想每步都付出昂贵求解：选策略 ③，跑一次迭代后关闭选项继续（#L93538-#L93540）。

## 适用范围与边界

- 三种策略的前提都是已在 Solidification/Melting 对话框中包含拉坯速度；不启用 Compute Pull Velocities 的默认路线需要初始化后手动 patch，patch 对整个域赋值只影响 $\beta<1$ 的单元（#L93522-#L93530）。
- 原文说明：Fluent 并非必须计算拉坯速度；采用策略 ② 的完整设置除 §27.1 外无新增步骤（#L93464、#L93536）。
- 未给出三种策略的量化精度或成本阈值；本页不补造。

## 相关

- [[Fluent凝固熔化模型-设置流程与关键门槛]]：Include/Compute Pull Velocities 与 Flow Iterations 选项。
- [[Fluent凝固热浮力与溶质浮力-启用流程与条件]]：与拉坯速度同属凝固过程的附加流动机制。
- [[Fluent糊状区参数-阻尼曲线与振荡风险]]：糊状区阻尼与收敛。
- [[Fluent液相分率欠松弛-更新公式与降低时机]]：连续铸造被列为可能出现收敛困难的场景。
- [[Fluent空间离散格式的选择]]：通用数值方法。
- [[Ansys Fluent User's Guide]]：出处原书。
