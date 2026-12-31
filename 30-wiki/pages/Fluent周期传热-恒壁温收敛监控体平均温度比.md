---
type: concept
title: Fluent周期传热-恒壁温收敛监控体平均温度比
question: 定壁温周期传热时用哪个无量纲量监控收敛，它如何定义、在 Fluent 里对应哪个报告量？
description: 依据 §16.4.5，恒壁温周期传热可用体平均温度比 θ=(T_wall−T_bulk,inlet)/(T_wall−T_bulk,exit)（式 16.21）监控收敛；在 Report Plot 中加入周期体平均温度比（periodic-bulk-temperature-ratio）曲线，确认达到收敛解。
aliases: [periodic-bulk-temperature-ratio, 周期传热收敛监控, bulk temperature ratio periodic]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.4.5 Monitoring Convergence
    lines: "#L66754-#L66760"
related:
  - "[[Fluent周期传热-先流场后能量分步求解流程]]"
  - "[[Fluent周期传热-恒壁温与恒热流的温度标度]]"
  - "[[Fluent周期传热-稳态周期温度场设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent周期传热-恒壁温收敛监控体平均温度比

## 定义

仅用于**指定温度（定壁温）**的周期传热（`#L66756`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\theta=\dfrac{T_{wall}-T_{bulk,inlet}}{T_{wall}-T_{bulk,exit}}$ | （16.21） |
| **文字式** | $\text{体平均温度比}=\dfrac{\text{壁面温度}-\text{入口体平均温度}}{\text{壁面温度}-\text{出口体平均温度}}$ |  |

## Fluent 操作

- 计算过程中创建 **report plot** 并包含 `bulk temperature ratio (periodic-bulk-temperature-ratio)`，观察其收敛以确认达到收敛解（`#L66760`）。
- 其余监控统计方法见 Monitoring Statistics（`#L66760`）。

## 边界

- 恒热流工况原文未给同类无量纲比，应采用常规残差/监视量；原文仅对定壁温给出该指标（`#L66756`）。

## 相关

- [[Fluent周期传热-先流场后能量分步求解流程]]
- [[Fluent周期传热-恒壁温与恒热流的温度标度]]
- [[Fluent周期传热-稳态周期温度场设置流程]]
