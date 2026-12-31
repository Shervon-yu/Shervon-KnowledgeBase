---
type: concept
title: Fluent伴随求解-一次只选一个观测量与灵敏度符号
question: Fluent 一次伴随计算能同时用几个观测量，Evaluate/Write 做什么，Sensitivity Orientation 如何决定灵敏度正负号？
description: 依据用户指南 §48.2.2，说明一次伴随计算只使用高亮选中的一个观测量，Evaluate 打印当前值、Write 写文件，Sensitivity Orientation=Maximize 时正灵敏度方向为观测量增大方向。
aliases: [observable sensitivity orientation, Maximize, 伴随灵敏度方向]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.2
    lines: "#L129586-#L129604"
related: ["[[Fluent伴随求解-观测量定义与表达式约束]]", "[[Fluent伴随求解-表达式约束]]", "[[Fluent伴随求解-观测导数后处理与场变量]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-一次只选一个观测量与灵敏度符号

> 覆盖：《Ansys Fluent User's Guide》§48.2.2（`#L129586-#L129604`）。

## 单点断言

可定义多个观测量，但**每次伴随计算只使用 Observable 列表中当前高亮选中的一个**；Evaluate 计算其当前值并打印到控制台，Write... 可把结果写到命名文件；**Sensitivity Orientation 选 Maximize 时**，正灵敏度方向表示观测量增大的方向——要改进解就沿灵敏度矢量方向调整，对标量场则在灵敏度为正处增大、为负处减小（`#L129586-#L129604`）。

## 依据

- 后处理场的正负号由 Sensitivity Orientation 决定（`#L129594-#L129604`）；读取形灵敏度云图前先核对方向（`#L130146-#L130156`）。
- 观测量类型与输入见 [[Fluent伴随求解-观测量定义与表达式约束]]；表达式限制见 [[Fluent伴随求解-表达式约束]]。
- 多目标多工况的优化在 [[Fluent梯度优化器-设置与运行流程]] 中由优化器逐个工况、逐个观测量计算。

## 适用范围与边界

- 本页只说明选择与符号口径；后处理场变量的物理含义见 [[Fluent伴随求解-观测导数后处理与场变量]]。
- 梯度优化器可自动轮换观测量与工况，不要求手工逐个求解（`#L131362-#L131380`）。

## 相关

- [[Fluent伴随求解-观测量定义与表达式约束]]：观测量类型与变量类别。
- [[Fluent伴随求解-观测导数后处理与场变量]]：带符号的灵敏度场变量。
- [[Fluent伴随求解-停止判据与残差诊断]]：观测量确定后如何监控伴随残差。
