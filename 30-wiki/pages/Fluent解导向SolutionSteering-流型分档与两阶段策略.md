---
type: concept
title: Fluent解导向SolutionSteering-流型分档与两阶段策略
question: Fluent 的 Solution Steering 在什么求解器下可用，流型分档的 Mach 数口径是什么，Stage 1/Stage 2 各做什么，First- to Higher-Order Blending 默认多少？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.22，Solution Steering 是密度基隐式稳态求解器的专家系统：只能用于密度基隐式稳态且数据有效时；
aliases: [Solution Steering, 解导向, 流型分档, First- to Higher-Order Blending, 两阶段策略]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.22
    lines: "#L108054-#L108264"
related: ["[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[FluentFMG初始化-默认参数与调参判据]]", "[[Fluent密度基求解器-CASM与发散抑制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent解导向SolutionSteering-流型分档与两阶段策略

> 页型：P-05 选型对照页（流型分档选择 + 两阶段策略）。覆盖 §36.22（`#L108054-#L108264`）。

## 选择任务与约束

- **可用条件**（§36.22.1，`#L108068-#L108072`；§36.22.3 表，`#L108114-#L108122`）：Solution Steering 只适用于**密度基隐式稳态**求解器（Solver Type = Density Based、Formulation = Implicit、Time Formulation = Steady），且数据有效（已读数据文件或已初始化）；默认关闭，启用 Run Calculation 任务页的 Solution Steering 选项。
- 启用后需选：Flow Type（流型）、最大期望精度 First- to Higher-Order Blending，然后 Calculate；也可改迭代步数或 More Settings... 自定义（`#L108181-#L108191`）。

## 流型分档（选择指南）

| 档位 | 判据（原文为简单指南，无严格 Mach 分界） |
|---|---|
| Incompressible | 不可压，即密度为常数（`#L108080`） |
| Subsonic | 可压且 M<0.75（`#L108082`） |
| Transonic | 可压且 0.65<M<1.2（`#L108084`） |
| Supersonic | 可压且 1.10<M<2.5（`#L108086`） |
| Hypersonic | 可压且 2.0<M（`#L108088`） |

注意：这些区间有重叠，原文明确"There is no exact Mach number cut-off for these regions"，只是帮助选流型的指南（`#L108090-#L108092`）。所选流型决定两个阶段所用的参数（`#L108076`）。

## 两阶段策略（候选 × 准则对照）

| 阶段 | 做什么 | 目的 |
|---|---|---|
| Initialization | 迭代开始前执行 FMG 初始化（Use FMG Initialization 默认启用）（`#L108096-#L108098`、`#L108201-#L108203`） | 获得尽可能好的初始解 |
| Stage 1 | 在恒定低 CFL 下把解逐步从一阶精度推进到最高精度（用户指定，通常为二阶）；Duration = 该阶段迭代数，CFL 取 Courant Number 组的 Initial 值（`#L108102-#L108104`、`#L108231-#L108233`） | 从困难的初始阶段走向收敛，确保最大稳定性 |
| Stage 2 | 通过定期调整 CFL 推动解快速收敛并防发散；按固定间隔监视/分析残差历史决定增减 CFL；CFL 更新可在 Stage 1 结束后立即开始（Immediately，默认）或滞后 After 若干迭代；更新频率由 Courant Number Update Interval 定义（`#L108106-#L108110`、`#L108235-#L108241`） | 快速收敛且防发散 |

- **Courant Number**：Initial 为起始 CFL、Maximum 为允许的最大 CFL；算法不允许超过 Maximum，但在解发散时允许低于 Initial；若选 Linear Ramp-up，Stage 2 的主动 CFL 调控被"在指定 Iterations 内从 Initial 线性升到 Maximum"取代，仍可在检测到发散时自动降低 CFL（`#L108243-#L108247`）。
- **Explicit Under-Relaxation Factor**：由所选 Flow Type 决定，一般无需改动（`#L108227-#L108229`）。

## 推荐分支与注意

- 默认设置足够时：选流型 → 保持 Blending = 100% → 用默认 FMG 初始化 → 点击 Calculate（`#L108185-#L108191`）。
- 达不到二阶收敛时：把 First- to Higher-Order Blending 调到小于 100%（典型 75% 或 50%）以降低期望精度；若 Solution Methods 中流动方程未选 Second Order Upwind，该混合因子会置灰；默认 100%（`#L108205-#L108207`）。
- FMG Settings 页可改多重网格层数、每层循环数与 FMG Courant 数；其默认值由所选流型、网格大小与维数决定，Default 可恢复默认（`#L108253`）。
- Run Calculation 页的 Courant Number 字段为不可编辑的当前 CFL 显示（`#L108209-#L108211`）。

## 验证与检查

- Stage 2 以残差历史为依据自动调 CFL（`#L108110`）；收敛仍按 §36.21.1 除残差外监测阻力/换热系数等积分量（`#L107836`）。
- 若需手动控制 CFL/精度增长，可改 Stage 1 Duration、Initial/Update Interval/Linear Ramp-up 等参数，改错用 Steering Settings 的 Default 恢复（`#L108249-#L108251`）。

## 相关

- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[FluentFMG初始化-默认参数与调参判据]]
- [[Fluent密度基求解器-CASM与发散抑制]]
