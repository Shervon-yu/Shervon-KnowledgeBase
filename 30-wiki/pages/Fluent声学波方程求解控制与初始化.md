---
type: concept
title: Fluent声学波方程求解控制与初始化
question: 声学波方程模型的求解控制（子迭代、AMG、欠松弛）与声学场初始化（斜坡时间步）在 Fluent 中如何设置？
description: 启用波方程后 Solution Controls 多出 Acoustics Wave Equation Solver Controls。声学场需单独初始化并给声源项加载斜坡：Sound Potential 初值恒 0，Initialize Acoustics… 设斜坡步数；未初始化设置中启用则整体初始化也初始化声学但斜坡为 0；DEFINE_INIT 不可用，改 DEFINE_ON_DEMAND。
aliases: [Acoustics Wave Equation Solver Controls, Initialize Acoustics, acoustics ramping]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.3.2
    lines: "#L77320-#L77338"
  - book: Ansys Fluent User's Guide
    section: §23.3.3
    lines: "#L77340-#L77360"
related: ["[[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]", "[[Fluent声学波方程-源掩模与海绵区设置]]", "[[Fluent声学波方程后处理场变量]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent声学波方程求解控制与初始化

> 覆盖：《Ansys Fluent User's Guide》§23.3.2–§23.3.3（#L77320-#L77360）

## 求解控制（§23.3.2）

- 波方程模型激活时，`Solution Controls` 任务页多出 **Acoustics Wave Equation Solver Controls** 框（#L77322）。
- 参数 **Relative Convergence Criterion** 与 **Max Iterations/Time Step** 控制隐式波方程求解器的**子迭代**（sub-iterations）；需要子迭代来自式11.11基础 Laplacian 项离散的显式偏斜（skewness）修正以及人工粘性项（#L77330-#L77334）。
- 每个子迭代中，线性方程组由 **AMG 线性求解器**处理，使残差范数降低为原来的 **0.1 倍**；该因子可用 rp-variable `acoustics-waveeq/amg-alpha` 改变（#L77334）。
- 这三个算法参数的最优值可能依赖网格质量；模型积累更多经验后其默认值在未来版本可能变化（#L77334）。
- 波方程求解控制的 TUI 命令在相应菜单下（原文该菜单文字缺失，OCR 待核）；子菜单 `/expert` 可指定欠松弛因子以在低质量网格上强制收敛；**正常情形不推荐欠松弛**（#L77336-#L77338）。

## 声学场初始化（§23.3.3，P-02）

1. 波方程模型是在时间相关流动解发展起来之后才激活的；因此声学场需要**单独的初始化过程**，其中包括把式11.11中的声源项随时间**斜坡（ramping）加载**（#L77342）。
2. 启用模型后，`Solution Initialization` 任务页出现 `Sound Potential` 场与新按钮 **Initialize Acoustics…**；`Sound Potential` 初值应**始终保留为 0**（#L77342）。
3. 点 **Initialize Acoustics…** 打开 Acoustics Initialization 对话框，指定斜坡过程的**时间步数**（#L77342）；也可用 TUI `/solve/initialize/init-acoustics-options` 指定该步数（#L77350-#L77354）。
4. 之后可随时**单独重新初始化声学场**，因为它不影响瞬态流动解——流动解只是继续向前推进（#L77348）。
5. **未初始化设置中启用模型的注意**：若在未初始化的设置中启用波方程模型，则整个仿真的初始化也会初始化声学，但**斜坡时长被设为 0**；可通过单独重新初始化声学来重设斜坡过程（#L77356-#L77358）。
6. **UDF 限制**：`DEFINE_INIT` 类型 UDF **不能**用于初始化波方程模型；请改用 `DEFINE_ON_DEMAND`（#L77360）。

## 适用范围与边界

- 模型适用性见 [[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]。
- 后处理变量见 [[Fluent声学波方程后处理场变量]]。

## 相关

- [[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]
- [[Fluent声学波方程-源掩模与海绵区设置]]
- [[Fluent声学波方程后处理场变量]]
- [[Ansys Fluent User's Guide]]
