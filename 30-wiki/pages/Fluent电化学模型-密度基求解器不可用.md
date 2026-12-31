---
type: concept
title: Fluent电化学模型-密度基求解器不可用
question: Fluent 的 Electrochemical 模型能否与 density-based solver 一起使用？
description: 依据 §19.1.3，Electrochemical 模型不能与 density-based solver 配合使用；开启电化学模型还会同时启用 electric potential 求解器。
aliases: [electrochemical not available density-based, Fluent electrochemical solver limitation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70941-#L70969"
related: ["[[Fluent模型兼容性限制]]", "[[Fluent求解模式与分析能力范围]]", "[[Ansys Fluent User's Guide]]", "[[Fluent水腐蚀预工具-环境与机理文件速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电化学模型-密度基求解器不可用

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

Electrochemical 模型**不能与 density-based solver 一起使用**（`#L70965-#L70969`）。

## 依据

- 手册在 Electrochemical 模型说明末尾明确：density-based solver 不可用于电化学模型（`#L70965-#L70969`）。
- 开启 Electrochemical 模型时，Fluent 自动启用 electric potential solver；该模型用于 electrolyte-electrode wall surfaces（`#L70941-#L70969`）。

## 边界

- 本页结论是求解器兼容性；不要据此推断 pressure-based 下所有模型均可组合。
- 电化学变量与反应细节不在本句范围。

## 相关

- [[Fluent模型兼容性限制]]：其他模型与求解器互斥。
- [[Fluent求解模式与分析能力范围]]：压力基/密度基总体范围。
- [[Ansys Fluent User's Guide]]：原书来源。
