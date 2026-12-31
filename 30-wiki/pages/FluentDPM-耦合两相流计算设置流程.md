---
type: concept
title: FluentDPM-耦合两相流计算设置流程
question: 在 Fluent 中从已收敛的连续相流场出发，设置耦合离散相两相计算要按什么顺序操作，Interaction with Continuous Phase、DPM Iteration Interval 如何影响计算，何时用 solve/dpmupdate？
description: 依据 Fluent 2024 R2 用户指南 §24.8.1.2.1（P-02 操作流程页）：步骤为①先解连续相流场；②在 Discrete Phase Model 对话框 Tracking 页启用 Interaction with Continuous Phase；
aliases: [Interaction with Continuous Phase, DPM Iteration Interval, solve/dpmupdate, coupled two-phase flow setup]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.8
    lines: "#L82403-#L82425"
related: ["[[FluentDPM-非耦合与耦合追踪计算的选择]]", "[[FluentDPM-相间交换项欠松弛默认值与线性增长]]", "[[FluentDPM-耦合计算的随机追踪次数规则]]", "[[FluentDPM-重置相间交换项-ResetDPMSources操作与语义]]", "[[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-耦合两相流计算设置流程

> 覆盖：《Ansys Fluent User's Guide》§24.8（#L82345-#L82528）。页型：P-02 操作流程页。

## 目标与前提

目标：运行耦合两相流计算，使离散相对连续相流场的动量、热量与质量交换被计入。前提：模型含预测耦合两相流时，应**从部分或完全收敛的连续相流场开始**，再建注射并设置耦合计算（`#L82403-#L82405`）。每个离散相迭代计算颗粒/液滴轨迹并更新各控制体内的相间动量、热量、质量交换，这些交换项在随后连续相迭代中影响连续相；离散相迭代按指定间隔穿插于连续相迭代中，直到连续相流场不再随计算变化（即满足所有收敛准则）；此时离散相轨迹也不再变化（`#L82407`）。

## 有序步骤

1. **求解连续相流场**（`#L82411`）。
2. **启用两相相互作用**：Discrete Phase Model 对话框（Tracking 页）勾选 **Interaction with Continuous Phase**（`#L82413`）。
3. **设置离散相迭代频率**：在 **DPM Iteration Interval** 填颗粒轨迹计算被引入连续相计算的频率；例如填 **5** 表示每第 5 次连续相迭代执行一次离散相迭代；最佳间隔取决于模型物理（`#L82415`）。**置 0 则 Fluent 不执行任何离散相迭代**（`#L82417-#L82419`）。
4. **启动计算**：照常经 Run Calculation 任务页启动耦合计算；控制台会随连续相与离散相迭代输出信息（原文控制台输出示例在 md 中缺失，`#L82423`）。
5. **随时单独推进离散相**（可选）：可用 TUI **`solve/dpmupdate`** 在任意时刻执行一次离散相计算（`#L82425`）。

## 完成判据与注意

- 收敛判据：连续相流场满足所有收敛准则、不再随进一步计算改变；此时离散相轨迹也不再改变（`#L82407`）。
- 耦合计算会计算**所有**已定义离散相注射，**不能只计算所定义注射的一个子集**；若定义了无质量（massless）颗粒注射，它们在耦合计算中**无效果**（`#L82401`）。
- 耦合计算的稳定性受相间交换项欠松弛与随机追踪次数影响，见 [[FluentDPM-相间交换项欠松弛默认值与线性增长]] 与 [[FluentDPM-耦合计算的随机追踪次数规则]]。

## 相关

- [[FluentDPM-非耦合与耦合追踪计算的选择]]：何时用耦合法。
- [[FluentDPM-相间交换项欠松弛默认值与线性增长]]：α 默认值、Discrete Phase Sources 与线性增长 TUI。
- [[FluentDPM-重置相间交换项-ResetDPMSources操作与语义]]：Reset DPM Sources。
- [[FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果]]：随机化初始化开关组合。
