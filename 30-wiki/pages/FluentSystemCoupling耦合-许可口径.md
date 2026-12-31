---
type: concept
title: FluentSystemCoupling耦合-许可口径
question: 使用 System Coupling 时 Fluent、Mechanical 等参与方与 System Coupling 基础设施各自需要怎样的许可？
description: 依据用户指南 §49.12，说明每个耦合参与方产品都需要独立许可，而 System Coupling 基础设施本身不额外要求许可，并指向 CC 用户指南的许可要求。
aliases: [system coupling license, product licensing, 许可]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.12
    lines: "#L133932-#L133937"
related: ["[[FluentSystemCoupling耦合-支持能力与限制]]", "[[FluentSystemCoupling耦合-运行方式与输入文件]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-许可口径

> 覆盖：《Ansys Fluent User's Guide》§49.12 Product Licensing Considerations when using System Coupling（`#L133932-#L133937`）。

## 单点断言

每个耦合参与方产品（如 Fluent、Mechanical）都需要**各自独立的许可**；**System Coupling 基础设施本身不要求额外许可**（`#L133932-#L133937`）。

## 依据

- 原文：“A distinct license is required for each coupling participant product, but no additional licenses are required for the System Coupling infrastructure itself.”（`#L133932-#L133937`）
- 具体适用许可见 System Coupling User's Guide 的 Coupled Analysis Licensing Requirements（`#L133932-#L133937`）。
- 作为参与方运行的入口与文件见 [[FluentSystemCoupling耦合-运行方式与输入文件]]；能力与限制见 [[FluentSystemCoupling耦合-支持能力与限制]]。

## 适用范围与边界

- 本页只转述许可口径，不涉及具体许可名或版本。

## 相关

- [[FluentSystemCoupling耦合-支持能力与限制]]：Fluent 侧能力与限制。
- [[FluentSystemCoupling耦合-运行方式与输入文件]]：运行路线。
- [[Ansys Fluent User's Guide]]：原书目录。
