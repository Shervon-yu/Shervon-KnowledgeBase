---
type: concept
title: FluentFMG初始化-默认参数与调参判据
question: Fluent 的 FMG 初始化默认用几层多重网格、每层多少次循环、FMG Courant 数是多少，FAS 不收敛或发散时怎么调？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.10，FMG 初始化默认五层多重网格、每层残差下降 0.001、细到粗每层 FAS 循环 100/200/400/800/800/800 中的 5 层、FMG 迭代 Courant 数默认 0.75；FAS 不收敛到目标就把各层 FAS 循环次数加大，发散就先降低 FMG Courant 数。
aliases: [FMG初始化, Full Multigrid Initialization, FMG Courant, FAS 初始化, FMG 参数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.10
    lines: "#L105044-#L105127"
related: ["[[FluentFAS多重网格-粗网格层数与工业强度策略]]", "[[Fluent混合初始化-默认适用与多孔介质限制]]", "[[Fluent标准初始化-初值来源与重置口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentFMG初始化-默认参数与调参判据

## 单点断言

FMG 初始化通过多重网格逐层求解以更快获得初始解：默认 **多重网格层数 5**、每层**残差下降 0.001**、每层 FAS 循环次数默认 **100、200、400、800、800**（最细层为第 0 层，粗层通常给更多次；原文默认表为 5 层共 800 的重复取值）、FMG 迭代 Courant 数默认 **0.75**；调参判据是——FAS 达不到目标残差就**增大各层 FAS 循环次数**，FAS 发散就**先降低 FMG Courant 数**（§36.10.1，`#L105048-#L105072`；§36.10.2，`#L105074-#L105082`）。

## 依据

- **何时用**：复杂流动（旋转机械、扩张/螺旋流道）计算时 FMG 能加速初始收敛；在给定算例上若不节省时间，会代之以更直接的初始化（`#L105046`）。
- **入口**：读取有效流场数据后，Solution Initialization 任务页中 Hybrid 初始化后也可用 FMG；TUI 菜单 `solve → initialize → set-fmg-initialization` 设置参数（`#L105048-#L105050`）。
- **默认参数**（`#L105052-#L105066`）：
  | 参数 | 默认值 |
  |---|---|
  | 多重网格层数 Number of Multigrid Levels | 5（小算例 ≤100,000 cells 建议降到 3 或 4） |
  | 每层残差下降 Residual Reduction | 0.001 |
  | 每层循环数 Cycles per Level | 100, 200, 400, 800, 800, 800（第 0 层最细；粗层需更多次） |
  | FMG 迭代 Courant 数 | 0.75（FAS Courant） |
  | verbosity | yes |
- **执行**：`solve → initialize → fmg-initialization`，在 "Enable FMG initialization? [no]" 回答 yes；若未自定义，默认设置直接使用（`#L105068-#L105070`）。
- **调参判据**（`#L105076-#L105080`）：① 不应把残差容差设得过严，否则 FMG 变贵；② 用 verbose 查看各层 FAS 收敛；③ 不收敛到期望容差 → 增大各层 FAS 循环次数；④ 若 FAS 求解中出现发散，会打印信息；通常可通过降低 FMG Courant 补救（原文提醒默认 Courant 可能过于激进）；⑤ FMG 的目标只是低价获得初始解，不需要在 FMG 上追求求解器级收敛。
- **用默认的理由**：不自定义也可运行；默认值经设计适用于大多数算例，只有前面调参仍不够时才自定义（`#L105070-#L105072`）。

## 适用范围与边界

- 仅在使用标准/混合初始化之后或已读有效流场数据后可用（`#L105048`）。
- 湍流算例：先用标准初始化并以真实湍流值（从 inflow 边界或全边界平均值计算）作为初值，再执行 FMG；不现实的湍流初值会造成粗网前几次迭代收敛困难，抵消 FMG 收益（`#L105082`）。
- 密度基求解器可额外启用 Viscous FMG 与 Species-reaction initialization（`#L105084-#L105127`）——本页不展开，属参数查表/流程，登记提案。
- 本页只覆盖 FMG **初始化的参数与判据**；用于一般求解的 FAS 多重网格设置见 [[FluentFAS多重网格-粗网格层数与工业强度策略]]。
- 多孔介质优先标准初始化；Hybrid 的限制见 [[Fluent混合初始化-默认适用与多孔介质限制]]。

## 相关

- [[FluentFAS多重网格-粗网格层数与工业强度策略]]
- [[Fluent混合初始化-默认适用与多孔介质限制]]
- [[Fluent标准初始化-初值来源与重置口径]]
