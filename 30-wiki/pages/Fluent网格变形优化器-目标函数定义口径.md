---
type: concept
title: Fluent网格变形优化器-目标函数定义口径
question: Fluent 网格变形优化器为何要把目标函数写成 current 减 target 并令优化器最小化，UDF 与 Scheme 两种写法各自的名字与设置是什么？
description: 依据用户指南 §48.5，说明内置优化器通过 DEFINE_ON_DEMAND 的 objective_function（或 Scheme 的 objective-function）把 morpher/objective_function 设为“当前值−目标值”，由优化器最小化它。
aliases: [objective_function, mesh morpher objective, rpvar morpher/objective_function]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.5
    lines: "#L132448-#L132478"
related: ["[[Fluent网格变形优化器-非梯度优化算法选型]]", "[[Fluent网格变形优化器-变形区域控制点与优化设置]]", "[[Fluent网格变形优化器-优化器设置与文件默认值速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格变形优化器-目标函数定义口径

> 覆盖：《Ansys Fluent User's Guide》§48.5（`#L132448-#L132478`）。

## 单点断言

内置优化器的目标是**最小化** `morpher/objective_function` 的值，所以用户自定义的 objective_function 应把该 rpvar 设为 **（当前价值 − 目标值）**，而不是直接返回观测量本身（`#L132448-#L132478`）。

## 依据

- 读入 case 后，内置优化器需要目标函数：UDF、Scheme 源文件或基于输出参数的自定义函数；NEWUOA 要求 UDF 形式（`#L132448-#L132478`）。
- **UDF 写法**：用 `DEFINE_ON_DEMAND` 宏，函数名必须为 `objective_function`；在函数末尾把 `rpvar morpher/objective_function` 设为 current−target；在 Compiled UDFs 对话框编译，Library Name 用 libudf。
- **Scheme 写法**：过程名必须为 `objective-function`，同样设置 rpvar morpher/objective-function 为 current−target。
- 目标值应是观测量的期望值（如目标升力/压降等，取自 Report Definitions 的输出参数）。

## 适用范围与边界

- 只对内置优化器（compass/newuoa/powell/rosenbrock/simplex/torczon）必要；Optimizer=none 或 workbench 时不需要该目标函数（`#L132478-#L132510`、`#L132620-#L132640`）。
- 目标函数的取值来自流动求解后输出参数，优化器每设计阶段解流动并检查目标（`#L132446-#L132478`）。

## 相关

- [[Fluent网格变形优化器-非梯度优化算法选型]]：使用目标函数的六种算法。
- [[Fluent网格变形优化器-优化器设置与文件默认值速查]]：目标函数在 Optimizer 页的定义入口。
- [[Fluent网格变形优化器-变形区域控制点与优化设置]]：整体操作流程。
