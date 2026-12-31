---
type: howto
title: Fluent周期传热-先流场后能量分步求解流程
question: 周期传热为什么推荐先关闭能量方程求周期流场、再冻结流场只解能量方程，具体如何操作？
description: 依据 §16.4.4，最有效的是顺序求解：在 Solution → Controls → Equations... 关闭能量方程，先解连续性、动量（可选湍流）到收敛得周期流场；初始化温度场时取入口体平均温度与壁温的中间值；再回到 Equations 关闭流动方程、打开能量方程，只解能量到收敛得周期温度场。也可流动与传热同时求解，但上述顺序法更高效。
aliases: [Solution Strategies for Periodic Heat Transfer, sequential periodic heat transfer, 周期传热求解策略]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.4.4 Solution Strategies for Periodic Heat Transfer
    lines: "#L66734-#L66752"
related:
  - "[[Fluent周期传热-稳态周期温度场设置流程]]"
  - "[[Fluent周期传热-恒壁温收敛监控体平均温度比]]"
  - "[[Fluent周期传热-约束条件]]"
supersedes: []
updated: 2026-12-31
---

# Fluent周期传热-先流场后能量分步求解流程

## 做法（§16.4.4，`#L66734-#L66752`）

1. 打开 `Solution → Controls → Equations...`，**关闭能量方程**（`#L66738-#L66740`）。
2. 求解其余方程——连续性、动量以及可选的湍流参数——至收敛，得到周期流场（`#L66742`）。
3. 初始化提示：在开始计算前初始化流场时，温度场用**入口体平均温度与壁温的平均值**初始化（`#L66746`）。
4. 回到 Equations 对话框，**关闭流动方程、打开能量方程**（`#L66748`）。
5. 只求解能量方程至收敛，得到所需的周期温度场（`#L66750`）。

## 为什么这样做

- 原文明确：虽然也可以把流动与传热同时求解，但上述顺序法更高效（`#L66752`）；因为周期流场冻结后能量方程线性、无需再反复迭代流场（`#L66736`）。

## 边界

- 初始化温度取中间值只针对第 3 步的定壁温/加热方向；实际求解仍需在 Periodic Conditions 填 Upstream Bulk Temperature。

## 相关

- [[Fluent周期传热-稳态周期温度场设置流程]]
- [[Fluent周期传热-恒壁温收敛监控体平均温度比]]
- [[Fluent周期传热-约束条件]]
