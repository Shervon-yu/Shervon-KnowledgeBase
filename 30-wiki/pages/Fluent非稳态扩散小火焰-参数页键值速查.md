---
type: concept
title: Fluent非稳态扩散小火焰-参数页键值速查
question: 非稳态扩散小火焰的 Flamelet 选项卡有哪些输入项，它们的默认值或取值口径是什么？
description: 查表：非稳态扩散小火焰 Flamelet 页的网格点数、初始概率混合物分数下限、最大标量耗散、Courant 数与瞬态小火焰数五个键，以及各自默认值或设定口径。
aliases: [Unsteady Flamelet 参数, 非稳态小火焰 Fluent 页, Number of Flamelets, Courant Number flamelet]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.3.5
    lines: "#L72877-#L72904"
related: ["[[Fluent非稳态扩散小火焰-启用前提与初始化规则]]", "[[Fluent扩散小火焰-生成与导入流程]]", "[[Fluent非预混燃烧-化学模型选型对照]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非稳态扩散小火焰-参数页键值速查

> 覆盖：§20.1.3.5（#L72877-#L72904）中 Flamelet 选项卡的五个关键键值，以及柴油非稳态小火焰的入口说明。

## 查询对象与口径

对象：Species Model → Chemistry 选 **Unsteady Diffusion Flamelet** 后出现的 Flamelet 选项卡。数值为 Fluent 2024 R2 手册所列默认值或推荐口径（#L72877-#L72904）。

| 键（界面项） | 默认值 / 取值口径 | 含义与影响 |
|:---|:---|:---|
| Number of Grid Points in Flamelet | 手册未在此处给数值默认；须按火焰面厚度与所需分辨率填写 | 一维层流小火焰解在混合物分数方向上的网格点数；越大越厚分辨率越高但更慢（#L72877-#L72884） |
| Mixture Fraction Lower Limit for Initial Probability | 无固定默认；必须设为**高于化学计量混合物分数**的值 | 初始时，平均混合物分数高于该值的区域标记概率置 1，低于则置 0（#L72885-#L72888） |
| Maximum Scalar Dissipation | 无固定默认；需按物理工况估计 | 限制一维瞬态小火焰的瞬时标量耗散，防止在高标量耗散下熄火出现非物理高耗散解；过大可能引入非物理熄灭（#L72888-#L72893） |
| Courant Number | **1** | 用于自动确定解标记概率方程的时间步长；越大时间步越少、数值误差越大；应小到结果不再随更小值变化（#L72893-#L72897） |
| Number of Flamelets | 无固定默认（按需设定） | 计算过程中生成的瞬态层流小火焰数；每个小火焰对应求解一个标记概率方程（式 8.57）（#L72897-#L72904） |

## 使用顺序

1. 填好上述五项（以及非稳态所需的其它 Flamelet 选项，如是否启用自动网格细化，见 §20.1.6 #L73383-#L73460）。
2. 点击 **Initialize Unsteady Flamelet Probability**：Fluent 初始化所有小火焰的标记概率，自动切换为瞬态、关闭除 Unsteady Flamelet Probability 外的方程，并设置 Run Calculation 的时间步长（#L72877-#L72884、#L72901-#L72904）。
3. 在 Run Calculation 中执行时间推进；每步后处理可查看标记概率场（#L72890-#L72904）。

## 边界

- 本页不适用于 **Diesel Unsteady Flamelet**：柴油模型不使用 Courant Number 驱动的概率初始化流程，而由内燃机时间步逐小火焰计算；其 Flamelet 页键包括 Number of Grid Points、Number of Unsteady Flamelets、Set Flamelet Parameters 等（#L72905-#L73002）。
- 参数只在稳态扩散小火焰解基础上启用非稳态后生效；初始概率的专用按钮必须在切换后点击，不可用树形菜单或 Solution Initialization 代替（#L72873-#L72904）。
- 表中“无固定默认”表示手册该节未列默认值，不是零值或自动值。

## 相关

- [[Fluent非稳态扩散小火焰-启用前提与初始化规则]]
- [[Fluent扩散小火焰-生成与导入流程]]
- [[Fluent非预混燃烧-化学模型选型对照]]
