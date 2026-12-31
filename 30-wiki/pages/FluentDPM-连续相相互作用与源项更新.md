---
type: concept
title: FluentDPM-连续相相互作用与源项更新
question: Fluent DPM 启用 Interaction with Continuous Phase 后，DPM Iteration Interval 与 Update DPM Sources Every Flow Iteration 各控制什么，源项什么时候更新？
description: 依据 Fluent 2024 R2 用户指南 §24.2.1，说明 DPM 源项在每个 DPM 迭代计算一次、两次之间保持不变，DPM Iteration Interval 增大提高稳态稳定性但可能增加收敛迭代，Update DPM Sources Every Flow Iteration 每次流动迭代按 Theory Eq 12.512–12.514 更新源项而不重追颗粒、非稳态默认且推荐。
aliases: [Interaction with Continuous Phase, DPM Iteration Interval, Update DPM Sources Every Flow Iteration, DPM sources]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L77840-#L78957"
related: ["[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[FluentDPM-节点基平均与源项线性化]]", "[[FluentDPM-与其他模型及并行方法的兼容性限制]]", "[[Fluent多相流模型设置流程与体积分数格式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-连续相相互作用与源项更新

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 定义与入口

当离散相与连续相交换质量、动量或能量时，应启用 **Interaction with Continuous Phase**（`Setup → Models → Discrete Phase → Continuous Phase Interaction → On`）；启用后出现 **DPM Iteration Interval**，控制颗粒被追踪的频率（§24.2.1，`#L77874-#L77884`）。

## 单点断言：源项何时计算与更新

- **DPM 源项在每个 DPM 迭代（DPM Iterations）计算**；两次 DPM 迭代之间施加到流动方程的 DPM 源项保持恒定；求解器实际采用的源项量由 Solution Control 中的**欠松弛因子**控制（`#L77884`）。
- 稳态模拟中**增大 DPM Iteration Interval 提高稳定性，但可能需要更多迭代才收敛**（`#L77886`）。
- **Update DPM Sources Every Flow Iteration** 启用时，源项在每个流动求解器迭代按 Theory Guide 式 12.512–12.514 依次更新，**不重复追踪颗粒**；对非稳态模拟该选项是默认且推荐的——只要每个时间步的流动迭代次数足够，它可保证完整 DPM 源项在一个时间步内被消耗（`#L77888`）。
- 该选项启用时，报告类别 Discrete Phase Sources 中给出的 DPM 源项值就是**完整源项**（`#L77892`）。

## 适用范围与边界

- 源项更新是否充分，取决于 DPM 欠松弛因子与更新频率的配合；未启用逐流动迭代更新时，应保证 DPM Iteration Interval 相对 Max Iterations/Time Step 足够小（§24.2.2，`#L78974`）。
- 源项加到哪些方程、以何种符号，由两相耦合关系决定；线性化源项见 [[FluentDPM-节点基平均与源项线性化]]。

## 相关

- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：Coupled DPM 的定义。
- [[FluentDPM-节点基平均与源项线性化]]：源项线性化与节点基平均。
- [[Fluent多相流模型设置流程与体积分数格式]]：多相模型中的相间作用。
