---
type: concept
title: FluentSystemCoupling耦合-双向热耦合HTC常数参考温度口径
question: 双向热耦合收敛慢时 Fluent 为什么会改用常数参考温度计算换热系数，如何开启、该参考温度取多少、何时不适用？
description: 依据用户指南 §49.5，说明近壁温接近壁温时默认 HTC 计算不代表主流温度导致收敛慢，可用 use-tref-in-htc-calculation? 以 Reference Values 的 Temperature 为常数参考温度，宜取接近流体主流温度，强变主流温度时不适用。
aliases: [use-tref-in-htc-calculation, HTC reference temperature, 热耦合收敛慢]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.5
    lines: "#L133356-#L133425"
related: ["[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[FluentSystemCoupling耦合-可传递变量速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-双向热耦合HTC常数参考温度口径

> 覆盖：《Ansys Fluent User's Guide》§49.5 Heat Transfer（`#L133356-#L133425`）。

## 单点断言

双向热耦合收敛慢时，当 HTC 计算所用的近壁温度值接近壁温、不能很好代表自由流温度（常见于网格第一层节点就落在边界层内），可让 Fluent 改用**基于常数、用户指定参考温度**的换热系数送给 System Coupling（定义同场变量 Surface Heat Transfer Coef.）；开关 TUI 为 `/define/models/system-coupling-settings/htc-calculation-settings/htccalculation-methods/use-tref-in-htc-calculation?`，参考温度在 Reference Values 任务页的 Temperature 字段设，**建议接近流体主流温度**（`#L133356-#L133425`）。

## 依据

- Fluent 已扩展按壁面函数与 y+ 计算 HTC，默认近壁法（`#L133356-#L133425`）。
- **注意（不适用）**：若耦合壁面的自由流温度沿壁强烈变化，用常数参考温度算 HTC 可能不合适（`#L133356-#L133425`）。
- 双向热耦合需要开 Thermal 页 System Coupling 开关（见 [[FluentSystemCoupling耦合-Fluent侧设置要点]]）；可传的 HTC 变量见 [[FluentSystemCoupling耦合-可传递变量速查]]。

## 适用范围与边界

- 本页仅讲 HTC 计算参考温度的一个可选口径；默认近壁法仍是起点。
- 传热数据（温度、热流率、换热系数）输入输出方向见 [[FluentSystemCoupling耦合-可传递变量速查]]；支持能力与限制见 [[FluentSystemCoupling耦合-支持能力与限制]]。

## 相关

- [[FluentSystemCoupling耦合-Fluent侧设置要点]]：开启开关与 TUI。
- [[FluentSystemCoupling耦合-支持能力与限制]]：时间平均 HTC 等能力。
- [[FluentSystemCoupling耦合-可传递变量速查]]：换热系数变量名与方向。
