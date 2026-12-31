---
type: concept
title: Fluent湿蒸汽收敛调试流程
question: Fluent 湿蒸汽计算不收敛时如何调整松弛因子、初场与时间步？
description: 湿蒸汽收敛调试：湿蒸汽方程欠松弛（密度基 0.8、压力基 0.6）、先建立无冷凝初场、继续降低 Flow Courant/动量松弛/Time Scale Factor、改一阶、NPS 后再 MP 的顺序。
aliases: ["湿蒸汽收敛", "湿蒸汽求解策略"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.8.2.4.3
    lines: "#L93048-#L93078"
related: ["[[Fluent湿蒸汽模型设置与求解策略]]", "[[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湿蒸汽收敛调试流程

> 覆盖：《Ansys Fluent User's Guide》（#L93048-#L93078）。页型：P-02 操作流程页。

## 目标与前提
湿蒸汽模型求解发散或残差不降，且已核查边界/解限。

## 有序步骤
按原文收敛策略逐条调整。

### 收敛策略（§26.8.2.4.3 `#L93048-#L93078`）

1. 降低湿蒸汽方程欠松弛因子：默认**密度基 0.8、压力基 0.6**（Solution → Controls → Controls）。
2. 先算**无冷凝**初场：Equations 对话框中取消勾选 **Wet Steam**（仍按蒸汽物性算流动），收敛后再开启湿蒸汽方程计算。
3. 仍不收敛：密度基或关闭伪瞬态的耦合压力基降低 Flow Courant Number；分离压力基降低动量欠松弛；关闭伪瞬态的耦合压力基降低 Run Calculation 的 Time Scale Factor。
4. 改用**一阶离散格式**（Solution Methods）。
5. 汽轮机算例用 Mixing Plane（MP）界面收敛困难时：先用 **No Pitch-Scale（NPS）** 界面收敛，再切回 MP 继续计算。

## 完成判据与注意
先有无冷凝稳定初场，再逐步降温湿度/时间步；不要跳过一阶过渡。

## 相关
- [[Fluent湿蒸汽模型设置与求解策略]]
- [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]
- [[Ansys Fluent User's Guide]]
