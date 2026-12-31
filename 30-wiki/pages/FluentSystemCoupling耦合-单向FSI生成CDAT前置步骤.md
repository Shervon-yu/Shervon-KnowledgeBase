---
type: concept
title: FluentSystemCoupling耦合-单向FSI生成CDAT前置步骤
question: 做 Fluent-Mechanical 单向 FSI 把 Fluent 的 Solution 单元连到 Mechanical（Static Structural）的 Setup 单元前，为什么必须先让 Fluent 求解器跑一次迭代？
description: 依据用户指南 §49.6 重要提示，单向 FSI 连接 Fluent Solution 单元到 Mechanical（Static Structural）Setup 单元前须先跑一次 Fluent 迭代，以生成所需 CDAT 文件使 CFD 表面可供 Mechanical 使用。
aliases: [CDAT file, one-way FSI, static structural coupling, 单向FSI]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.6
    lines: "#L133426-#L133765"
related: ["[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]", "[[FluentSystemCoupling耦合-运行方式与输入文件]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-单向FSI生成CDAT前置步骤

> 覆盖：《Ansys Fluent User's Guide》§49.6（`#L133426-#L133765`）。

## 单点断言

做 Fluent–Mechanical 的**单向 FSI** 时，在把 Fluent 的 Solution 单元连接到 Mechanical（Static Structural）的 Setup 单元**之前**，必须先在 Fluent 求解器中运行**一次迭代**：这一步会生成所需的 **CDAT 文件**，使 CFD 表面可以被 Mechanical 读取使用（`#L133426-#L133765`）。

## 依据

- 手册在 §49.6 开头的 Important 提示中明确给出该前置动作与原因（`#L133426-#L133765`）。
- 单向 FSI 属 Fluent–Mechanical 耦合最佳实践范围；通用连接与运行方式见 [[FluentSystemCoupling耦合-运行方式与输入文件]]。
- 双向 FSI 的位移/力传递口径见 [[FluentSystemCoupling耦合-力与位移的传递定义]] 与 [[FluentSystemCoupling耦合-增量位移传递口径]]。

## 适用范围与边界

- 只适用于单向 FSI 连接工序；双向耦合的最佳实践见 [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]。
- 该步骤不替代 SC 的 `.scp` 生成；后者见运行方式页。

## 相关

- [[FluentSystemCoupling耦合-运行方式与输入文件]]：Workbench 连接与运行。
- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：FSI 病态排查。
- [[FluentSystemCoupling耦合-支持能力与限制]]：能力与限制。
