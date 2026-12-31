---
type: concept
title: Fluent欧拉壁膜-求解控制参数与时间步速查
question: Fluent 欧拉壁膜（EWF）在 Solution Method and Control 标签中有哪些时间/空间离散选项、Maximum Thickness、Coupled Solution、稳态与瞬态时间步设置及报告间隔规则？
description: 用户指南 §29.4：EWF 时间离散（高阶显式默认阶数 2）、空间迎风选项、Maximum Thickness、Coupled Solution、稳态/瞬态膜时间步、Per Flow Iterations、隐式子迭代与 DPM 步频参数。
aliases: [EWF solution controls, High Order Explicit, Maximum Thickness, Per Flow Iterations, Sub-Time Steps, Curvature Smoothing]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.4
    lines: "#L94282-#L94367"
related:
  - "[[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]"
  - "[[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]"
  - "[[Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提]]"
  - "[[Fluent欧拉壁膜-膜壁边界与初始条件速查]]"
  - "[[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]"
  - "[[Fluent欧拉壁膜-VOF转捩方向与阈值判据]]"
  - "[[Fluent空间离散格式的选择]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-求解控制参数与时间步速查

> 覆盖：《Ansys Fluent User's Guide》§29.4（#L94282-#L94367）

## 定义

EWF 的求解控制位于 Eulerian Wall Film 对话框的 **Solution Method and Control** 标签，包含时间/空间离散、最大膜厚、稳态/瞬态膜时间步、隐式子迭代与 DPM 耦合频率等（《Ansys Fluent User's Guide》§29.4，#L94284、#L94298）。

## 离散与厚度控制

| 项目 | 选项 / 规则 | 出处 |
|---|---|---|
| Time 离散格式 | First Order Explicit、High Order Explicit、First Order Implicit、Second Order Implicit | §29.4，#L94302 |
| High Order Explicit 默认阶数 | 默认离散阶数为 **2**；原文称可通过 TUI 命令提高到 3 或 4，但命令在源 md 中为空（#L94304-#L94306），本页不补造 | §29.4，#L94304 |
| Continuity/Momentum/Energy/Scalar 空间离散 | First Order Upwind 或 Second Order Upwind | §29.4，#L94308 |
| Maximum Thickness | 限制膜厚；超过该值处从膜中移除材料 | §29.4，#L94310-#L94312 |
| Coupled Solution | 仅在 Solve Momentum 选中时可选择 | §29.4，#L94314 |
| Curvature Smoothing | 仅在 Surface Tension 选中时可选择，并可指定 Smoothing Level 与 Smoothing Factor | §29.4，#L94316 |

## 稳态算例（仅 Figure 29.3 情形）

EWF 模型**始终是瞬态**；即使主流动为稳态，也要为液膜指定时间推进（#L94318-#L94320）：

- 指定液膜专用的 Time Step；或
- 选 Adaptive Time Stepping，指定 Max Courant Number、Initial Time Step、Film time step Increase Factor 与 Decrease Factor；**Increase/Decrease Factor 都必须大于 1**（#L94322-#L94330）。

## 瞬态算例

| 参数 | 规则 | 出处 |
|---|---|---|
| Per Flow Iterations | 每个流动时间步内，膜求解在第一个流动迭代被调用，随后按 Per Flow Iterations 定义的流动迭代间隔调用；若输入 **0**，膜求解在该流动时间步结束时调用 | §29.4，#L94336-#L94338 |
| Sub-Time Steps / Adaptive | 指定 main flow time step 的 Sub-Time Steps；或选 Adaptive Time Stepping 设 Max Courant Number、Initial Sub-Time Step、Increase/Decrease Factor（两者 >1） | §29.4，#L94340-#L94350 |
| Reporting Interval | 液膜计算报告间隔；**第一个和最后一个 sub-time step 总是被报告** | §29.4，#L94352-#L94354 |
| 隐式时间格式（First/Second Order Implicit）专属 | 指定 Sub-Iteration Stop（低于该值膜子迭代停止）、film Sub-Iterations 数、Reporting Interval；**第一个和最后一个 sub-iteration 总是被报告** | §29.4，#L94356-#L94364 |
| DPM 耦合（DPM Coupling 启用时） | 指定 Film Steps per DPM Step 与 Relaxation Factor；这些控制仅当 DPM 对话框的 Interaction with Continuous Phase 禁用时可用 | §29.4，#L94366 |

## 适用范围与边界

- 稳态/瞬态两套时间控制只在各自 Figure 29.3/29.4 情形出现；但 EWF 物理上始终按瞬态膜方程推进，因此稳态主流动也要给膜时间步（#L94318-#L94320、#L94334）。
- 隐式子迭代停止阈值与子迭代数是 first/second order implicit 时间离散专属（#L94356）。
- 原文未列出各离散选项的默认值，也未给出 Increase/Decrease Factor 或 Sub-Iteration Stop 的具体数值；本页不补造（#L94302-#L94366）。
- VOF 耦合时 Maximum Thickness 还会触发 Film-to-VOF 转捩（#L94582），见 [[Fluent欧拉壁膜-VOF转捩方向与阈值判据]]。

## 相关

- [[Fluent欧拉壁膜-建模总流程与网格区域操作顺序]]：Solution Controls 在七步流程中的位置。
- [[Fluent欧拉壁膜-求解选项与动量项启用条件速查]]：Solve Momentum/Surface Tension 等开关。
- [[Fluent欧拉壁膜-Spreading与Surface-Tension项的启用前提]]：Surface Tension 与 Curvature Smoothing 关联。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：膜边界、初始条件与相变入口。
- [[Fluent欧拉壁膜-DPM耦合注射命名与材料一致性]]：DPM 耦合前置条件。
- [[Fluent欧拉壁膜-VOF转捩方向与阈值判据]]：Maximum Thickness 触发的 VOF 转捩。
- [[Fluent空间离散格式的选择]]：空间离散通用背景。
- [[Ansys Fluent User's Guide]]：出处原书。
