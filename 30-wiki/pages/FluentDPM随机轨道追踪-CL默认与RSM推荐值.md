---
type: concept
title: FluentDPM随机轨道追踪-CL默认与RSM推荐值
question: Fluent DPM 随机轨道追踪中的 Time Scale Constant C_L 默认是多少，使用 RSM 湍流模型时推荐取多少？
description: 依据 §52.2.110：DPM 随机轨道追踪用 DRW 模型计入湍流速度脉动对颗粒轨迹的影响；Time Scale Constant 即 Theory Guide 式 12.24 的 C_L，默认 0.15；若使用 RSM，推荐 0.3。
aliases: [Stochastic Tracking, Time Scale Constant, C_L, DRW, Discrete Random Walk]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.110（Set Injection Properties，Stochastic Tracking）
    lines: "#L167930-#L167952"
related:
  - "[[Fluent多相流模型设置流程与体积分数格式]]"
  - "[[Fluent湍流模型选择要点]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentDPM随机轨道追踪-CL默认与RSM推荐值

《Ansys Fluent User's Guide》§52.2.110（#L167930-#L167952）给出离散相随机轨道追踪中 **Time Scale Constant** 的符号、默认值与 RSM 条件下的推荐值。

## 定义

- **Stochastic Tracking**：在湍流流动中开启随机轨道追踪，使用 **DRW（Discrete Random Walk）模型**把湍流速度脉动对颗粒轨迹的影响计入（§52.2.110 #L167932-#L167934）。
- **Time Scale Constant**：手册明确它是 Theory Guide 式 12.24 中的常数 $C_L$（#L167950-#L167952）。

## 判据 / 计算

| 条件 | $C_L$ 取值 | 来源 |
|:---|:---|:---|
| 默认值（未特指 RSM） | **0.15** | §52.2.110 #L167952 |
| 使用 RSM（Reynolds Stress Model）湍流模型 | **推荐 0.3**（a value of 0.3 is recommended） | §52.2.110 #L167952 |

**读法**：Time Scale Constant 的默认值为 0.15；当使用 RSM 时，手册建议改为 0.3（#L167952）。0.3 是特定于 RSM 的推荐值，不是全局默认。

## 适用范围与边界

- 本页数值只适用于 **DPM 随机轨道追踪（DRW）中的 Time Scale Constant $C_L$**；不要把它当作任意湍流模型的通用常数，也不要与 Madabhushi 等破碎模型常数混用。
- 手册把默认值 0.15 与“若使用 RSM 推荐 0.3”放在同一句；默认并不等于对所有湍流模型最优，RSM 是明确的推荐条件（#L167952）。
- 同一对话框还有 Discrete Random Walk Model、Random Eddy Lifetime、Number of Tries 等独立设置（#L167936-#L167948）；它们不等同于 $C_L$。
- 本页不重建 Theory Guide 式 12.24 的形式，也不推断未列出的其他湍流模型推荐值。

## 相关

- [[Fluent多相流模型设置流程与体积分数格式]]：DPM 注入设置与多相流流程。
- [[Fluent湍流模型选择要点]]：RSM 等湍流模型的选择背景。
- [[Ansys Fluent User's Guide]]
