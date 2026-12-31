---
type: concept
title: Fluent非稳态扩散小火焰-启用前提与初始化规则
question: 启用 Unsteady Diffusion Flamelet 必须满足什么前提，初始化时应使用哪个按钮、Fluent 会自动改变哪些求解设置？
description: 非稳态扩散小火焰只能从有效且完全收敛的稳态扩散小火焰解启用；启用后 case 变瞬态，必须点 Initialize Unsteady Flamelet Probability 初始化概率，Fluent 自动关闭其他方程并设好时间步。
aliases: [Unsteady Diffusion Flamelet, 非稳态扩散小火焰启用, Initialize Unsteady Flamelet Probability]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.3.5
    lines: "#L72873-#L72904"
related: ["[[Fluent非稳态扩散小火焰-参数页键值速查]]", "[[Fluent扩散小火焰-生成与导入流程]]", "[[Fluent非预混燃烧-化学模型选型对照]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非稳态扩散小火焰-启用前提与初始化规则

> 覆盖：§20.1.3.5（#L72873-#L72904）

## 结论（单点断言）

Unsteady Diffusion Flamelet 不是独立初始化即可启动的模型：它只能在**有效的稳态扩散小火焰计算基础上**启用，且必须通过 Flamelet 选项卡的 **Initialize Unsteady Flamelet Probability** 按钮初始化概率标记方程；不能从模型树或 Solution Initialization 初始化（#L72873-#L72884、#L72898-#L72904）。

## 启用前必须满足的前提

1. 已有一个**完全收敛**的稳态扩散小火焰流场解；启用非稳态后，Fluent 把流动设为非稳态，并在冻结流场上后处理标记概率方程（#L72873-#L72876）。
2. Chemistry 选 **Unsteady Diffusion Flamelet**；若自稳态解切换，需保留其数据（#L72873-#L72876）。
3. 如需从先前保存的 case/data/unsteady flamelet 文件续算，使用 **Import Flamelet File for Restart...**（#L72873-#L72904）。

## 初始化与自动设置

- 点击 **Initialize Unsteady Flamelet Probability** 后：
  - 概率按 Flamelet 选项卡的初始分布设为 1（平均混合物分数高于初始概率下限）或 0（低于该下限）；
  - General 自动切到 Unsteady（瞬态）；
  - 除 **Unsteady Flamelet Probability** 外其它输运方程自动禁用；
  - Run Calculation 的时间步长被自动设好（#L72877-#L72904）。
- 初始化后照常执行时间推进；非稳态小火焰会在每个时间步更新（#L72898-#L72904）。

## 退出与复位

- 要停止非稳态小火焰并回到稳态小火焰模型，须在 Flamelet 相关选项里启用 **Steady**，并重新启用全部方程（#L72873-#L72876）。
- 若算到中途收敛失败或需要重新初始化，不应直接点普通初始化；应修正稳态基础解或按重启方式读入已保存数据（#L72873-#L72904）。
- 与柴油非稳态小火焰（Diesel Unsteady Flamelet）不同：后者没有本按钮，由每个时间步的 PDE 求解自动推进（#L72905-#L73002）。

## 相关

- [[Fluent非稳态扩散小火焰-参数页键值速查]]
- [[Fluent扩散小火焰-生成与导入流程]]
- [[Fluent非预混燃烧-化学模型选型对照]]
