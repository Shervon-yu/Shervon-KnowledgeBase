---
type: concept
title: FluentSystemCoupling耦合-力与位移的传递定义
question: Fluent 通过 System Coupling 传给结构求解器的壁面力如何计算，Operating Pressure 与 Reference Pressure 分别如何进入公式？
description: 依据用户指南 §49.4.1，说明壁面力 F=(p+p_raise−p_ref)A+F_viscous+F_particle 的各符号口径，以及 Reference Pressure=0 传表压、设为负工作压力传绝压、浮力开启时静水压力项不含在力中。
aliases: [force transferred from wall, wall force coupling, reference pressure system coupling]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.4.1
    lines: "#L133225-#L133355"
related: ["[[FluentSystemCoupling耦合-可传递变量速查]]", "[[FluentSystemCoupling耦合-多孔跳跃边界力传递]]", "[[FluentSystemCoupling耦合-增量位移传递口径]]", "[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-力与位移的传递定义

> 覆盖：《Ansys Fluent User's Guide》§49.4.1（`#L133225-#L133355`）。

## 单点断言

Fluent 传到 System Coupling 的壁面力为

$$ \mathbf{F}=(p+p_{\rm raise}-p_{\rm ref})\,\mathbf{A}+\mathbf{F}_{\rm viscous}+\mathbf{F}_{\rm particle}\tag{49.1}$$

其中 $p$ 为 Fluent 表压，$p_{\rm raise}$ 为开启 Floating Operating Pressure 时的压力抬升，$p_{\rm ref}$ 为 Reference Pressure（不同于 Operating Pressure，默认取值为 0 时传表压，取为 −工作压力的对应值时传绝对压力），$\mathbf{A}$ 为面面积矢量，$\mathbf{F}_{\rm viscous}$ 为黏性力矢量，$\mathbf{F}_{\rm particle}$ 为颗粒力矢量；若开启浮力，因 Operating Density 非零产生的静水压力项**不**计入该力，要计入须把 Operating Density 设为 0（`#L133225-#L133355`；计算力与力矩见 Theory Guide）。

## 依据

- $p_{\rm raise}$、$p_{\rm ref}$ 与表压的符号口径由原文公式（49.1）给出（`#L133225-#L133355`）。
- 开浮力时静水压力项被排除，这一口径直接影响结果与 Mechanical 侧压力载荷（`#L133225-#L133355`）。
- Reference Pressure 在 Operating Conditions 对话框中设置；壁面力只在开到 System Coupling 的面区上传递（见 [[FluentSystemCoupling耦合-Fluent侧设置要点]]）。

## 适用范围与边界

- 仅针对壁面区；多孔跳跃与单元区的传力口径见 [[FluentSystemCoupling耦合-多孔跳跃边界力传递]] 与 [[FluentSystemCoupling耦合-可传递变量速查]]。
- 绝对/表压示例另见 [[FluentSystemCoupling耦合-力参考压力设置示例]]。

## 相关

- [[FluentSystemCoupling耦合-可传递变量速查]]：力/位移等变量白名单。
- [[FluentSystemCoupling耦合-多孔跳跃边界力传递]]：porous jump 两种情形的力。
- [[FluentSystemCoupling耦合-增量位移传递口径]]：位移是增量而非总量。
