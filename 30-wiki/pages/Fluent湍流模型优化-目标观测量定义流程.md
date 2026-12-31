---
type: concept
title: Fluent湍流模型优化-目标观测量定义流程
question: 用 Fluent 伴随做湍流模型优化时，如何把实验/高保真数据或目标常数定义成观测量，UDM 数据怎样写出读入？
description: 依据用户指南 §48.2.2.5，按目标场（Target-volume-integral 与 UDM）与目标常数（Force→Linear Combination Sum 取负目标值→unary abs）两条路线给出步骤与 TUI。
aliases: [turbulence adjoint observable, target-volume-integral, turbulence model optimization observable]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.2.5
    lines: "#L129606-#L129645"
related: ["[[Fluent伴随求解-观测量定义与表达式约束]]", "[[Fluent湍流模型优化-在线与离线策略选型]]", "[[Fluent梯度优化器-设置与运行流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流模型优化-目标观测量定义流程

> 覆盖：《Ansys Fluent User's Guide》§48.2.2.5（`#L129606-#L129645`）。

## 目标与前提

目标是让 RANS（GEKO）结果逼近实验或高保真数据，观测量定义为两者之差；需已有目标数据或目标常数，并进入 Design → Gradient-Based → Observable...（`#L129606-#L129644`）。

## 有序步骤

1. 准备目标数据：取自实验，或由高分辨率 RANS/时间平均 SBES 导出到 UDM；TUI `/adjoint/utilities/interpolate/write-data` 写出数据、`/adjoint/utilities/interpolate/read-data` 读入数据（`#L129610-#L129618`）。
2. 目标为**场**（速度/压力场）：创建 Volume Integral 观测量 → 积分类型选 **Target-volume-integral**（$\int(\phi-\text{UDM})^2\,\mathrm{d}\Omega$ 形式的模），并指定目标 UDM 位置（`#L129620-#L129626`）。
3. 目标为**常数**（如目标升力 5000）：先对相应物理量（如 Force）建观测量 → 选 **Linear Combination**，组合类型 Sum，系数/分量/幂次取 1，Constant 取目标值的负数（如 −5000）→ 再加一元操作 **absolute value**，使偏差最小化（`#L129626-#L129644`）。
4. 确认观测量已完整定义并出现在可用列表（`#L129242-#L129252`），再进入 [[Fluent梯度优化器-设置与运行流程]] 选择 turbulence model optimization 并运行。

## 完成判据与注意

- 观测量须完整定义才会列入选择列表；一次伴随计算只用高亮的一个观测量（见 [[Fluent伴随求解-一次只选一个观测量与灵敏度符号]]）。
- 可用变量与观测量类型清单见 [[Fluent伴随求解-观测量定义与表达式约束]]；表达式限制见 [[Fluent伴随求解-表达式约束]]。
- 在线/离线两种优化策略见 [[Fluent湍流模型优化-在线与离线策略选型]]。

## 相关

- [[Fluent伴随求解-观测量定义与表达式约束]]：Volume Integral、Linear Combination、Unary operation 的输入项。
- [[Fluent湍流模型优化-在线与离线策略选型]]：用这些观测量驱动哪种优化流程。
- [[Fluent梯度优化器-设置与运行流程]]：优化器入口与运行步骤。
