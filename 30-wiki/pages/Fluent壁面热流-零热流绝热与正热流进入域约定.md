---
type: concept
title: Fluent壁面热流-零热流绝热与正热流进入域约定
question: Fluent 壁面 Heat Flux 边界条件中零热流与正热流分别代表什么，向计算域外净散热应给什么符号？
description: 依据 §51.7.23，Wall 的 Thermal Conditions 选 Heat Flux 时，零热流即绝热条件（无热量传递），正热流表示热量进入计算域；按此约定向域外净散热应给负热流（直接解读，原文未另列负例）。
aliases: [壁面热流符号, Heat Flux sign convention, 零热流绝热, adiabatic wall, Fluent wall heat flux 正负]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.7 Boundary Conditions Task Page
    lines: "#L145116-#L149685"
  - book: Ansys Fluent User's Guide
    section: §51.7.23 Wall Dialog Box (Thermal Tab)
    lines: "#L148890-#L148940"
related:
  - "[[Fluent壁面热条件-类型与输入项出现条件速查]]"
  - "[[Fluent模拟气液两相流的设置]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent壁面热流-零热流绝热与正热流进入域约定

## 单点断言

壁面 Thermal Conditions 选 **Heat Flux** 时：**热流为零即绝热条件（无热量传递）**；**热流为正值表示热量进入计算域**（§51.7.23，`#L148936`）。

## 依据

- 原文：“A specification of zero Heat Flux is simply the adiabatic condition (no heat transfer). A positive value of heat flux implies that heat enters into the domain.”（`#L148936`）
- 该输入项在 Thermal Conditions 选择 Heat Flux 时出现（`#L148898-#L148900`、`#L148934-#L148936`）；Thermal 页仅在能量方程开启时出现（`#L148890-#L148892`）。

## 适用范围与边界

- **直接推论**：按“正热流＝热量进入计算域”的约定，若要让热量从计算域净流出（向域外散热），应输入**负热流**；手册此处只写了零与正的例子，没有另列负热流例句，这一句是由约定直接读出。
- 符号约定只对 **Heat Flux** 这个 Thermal Conditions 类型成立；Temperature、Convection、Radiation、Mixed、Coupled、via System Coupling、via Mapped Interface 不能用本页的正负号规则解释（类型清单见 [[Fluent壁面热条件-类型与输入项出现条件速查]]）。
- 本页的符号是壁面热边界输入值的约定，不要直接套到 Flux Reports 中其他热流量报告项的正负口径上。
- 原文未给出正热流对应的内部能量方程符号项，本页不补推。

## 相关

- [[Fluent壁面热条件-类型与输入项出现条件速查]]
- [[Fluent模拟气液两相流的设置]]
- [[Fluent求解模式与分析能力范围]]
- [[Ansys Fluent User's Guide]]
