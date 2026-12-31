---
type: concept
title: Fluent组分顺序-最后组分不求解输运方程
question: Fluent 组分列表中的最后一种物种在求解中扮演什么角色，是否求解它的输运方程？
description: 依据 §19.1.1.4，Fluent 把组分列表最后一种物种视为 bulk（最丰富）组分，不求解它的输运方程；可用 Last Species 按钮将其移到末尾。
aliases: [last species bulk, last species transport equation not solved, Last Species button]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69897-#L69910"
related: ["[[FluentCHEMKIN导入-末位物种必须最丰]]", "[[Fluent组分增删-边界与求解设置重置]]", "[[Ansys Fluent User's Guide]]", "[[Fluent组分入口-首组分显式与末组分闭合]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent组分顺序-最后组分不求解输运方程

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

Fluent 将物种列表中**最后一种物种当作 bulk（最丰富）物种**，并**不求解该物种的输运方程**（`#L69897-#L69902`）。

## 依据

- 手册在 Species 面板说明：最后一种物种是 bulk species，其输运方程不被求解（`#L69897-#L69902`）。
- 可用 **Last Species** 按钮把选中组分移到列表末尾（`#L69902`）。
- 因 bulk 应为最丰富物种，CHEMKIN 机理最后一项也须是最丰富物种（见导入页）。

## 边界

- “末位=bulk=不求解”是 Fluent 列表约定；改变最后物种会改变被求解方程集合，其他后果另见增删重置页。
- 本页不重复 bulk 数值阈值或控制方程。

## 相关

- [[FluentCHEMKIN导入-末位物种必须最丰]]：机理文件导入前的顺序要求。
- [[Fluent组分增删-边界与求解设置重置]]：改变物种列表的后果。
- [[Ansys Fluent User's Guide]]：原书来源。
