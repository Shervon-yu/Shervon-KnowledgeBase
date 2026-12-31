---
type: concept
title: Fluent网格变形优化器-优化器设置与文件默认值速查
question: Fluent 网格变形优化器 Optimizer 页各参数的默认值是什么，文件保存与初始化方法的选项如何取值？
description: 依据用户指南 §48.5，以键值表列出 Maximum Number of Designs、迭代数、正交质量下限、Save Every/Maximum Number Retained、三种变形后初始化方法及 Execute Commands/Monitor 的可得性限制。
aliases: [optimizer settings reference, maximum number of designs, initialize after morphing]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.5
    lines: "#L132834-#L132930"
related: ["[[Fluent网格变形优化器-变形区域控制点与优化设置]]", "[[Fluent网格变形优化器-非梯度优化算法选型]]", "[[Fluent网格变形优化器-目标函数定义口径]]", "[[Fluent网格变形优化器-控制点分布选型]]", "[[Fluent网格变形优化器-任务范围与六算法速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格变形优化器-优化器设置与文件默认值速查

> 覆盖：《Ansys Fluent User's Guide》§48.5 Optimizer 页（`#L132834-#L132930`）。

## 查询对象与口径

Optimizer 页供选优化器与目标函数、设迭代/质量/保存/初始化/命令/监控；默认值取自手册所述默认（`#L132834-#L132930`）。

## 键值表

| 键 | 值/规则 |
|:--|:--|
| Optimizer 下拉 | compass、newuoa、powell、rosenbrock、simplex、torczon、none（手动变形）、workbench（仅从 Workbench 启动时可用） |
| Objective Function Definition... | 三种来源：User-Defined Function、Scheme Procedure、Custom Calculator（用输出参数自建函数） |
| Maximum Number of Designs | 优化器经历的最多设计阶段数（不是控制台 Run 编号） |
| Maximum Iterations per Design | 每设计阶段内流动求解的最大迭代数 |
| Optimizer Convergence Criteria | 收敛判据；NEWUOA 另有 Initial Parameter Variation（初始参数变化量，给定初始计算中参数允许变化的幅度，不是严格上下限） |
| Min. Orthogonal Quality | 默认开启拒绝差质量网格；质量低于给定值则拒绝该设计并进入下一设计阶段，可取 0–1（0 最差）；建议用 Report Quality 查看初始网格后设更低值 |
| Save Every | 默认 0 = 不存中间文件；否则按设计迭代频次保存 |
| Maximum Number Retained | 超出后覆盖最早的文件 |
| File Name | 根名；迭代号自动追加；默认扩展名 .cas.h5/.dat.h5；可含路径 |
| Initialize Data After Morphing | 由 Solution Initialization 值重设全场 |
| Continue with Current Data | 保留上一设计阶段值（收敛迭代更少）；中途发散时重初始化并重试 |
| Read Data File After Morphing | 从 Data File Name 读数据（收敛更快；不能与 newuoa 同用） |
| Initial Commands / End Commands | 可用除 newuoa 外；Initial 在变形后流动求解前执行；End 在每设计阶段收敛后执行；命令用分号分隔；%i 文件名在默认重初始化下可能重复覆盖（Continue with Current Data 不重置迭代数，无重复） |
| Monitor... | Optimization History Monitor（plot/write/clear）；除 newuoa 外 |

## 未定项与例外

- 多数按钮（Check、Summary、Optimize）需先在 General 确认启用 morpher/optimizer；首次进入时对话框会询问（`#L132466-#L132480`）。
- 网格检查报告不反映未点 Deform 的设置；Reset 恢复原始网格（`#L132650-#L132664`）。
- 目标函数写法见 [[Fluent网格变形优化器-目标函数定义口径]]；算法选择见 [[Fluent网格变形优化器-非梯度优化算法选型]]。

## 相关

- [[Fluent网格变形优化器-变形区域控制点与优化设置]]：完整流程。
- [[Fluent网格变形优化器-非梯度优化算法选型]]：六种算法。
- [[Fluent网格变形优化器-参数值与运动口径]]：手动与内置优化器下的参数值语义。
