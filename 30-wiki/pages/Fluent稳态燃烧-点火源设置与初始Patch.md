---
type: concept
title: Fluent稳态燃烧-点火源设置与初始Patch
question: Fluent 进行稳态有限速率或 PDF 燃烧计算时为什么需要点火源，点火源可以用什么方式建立？
description: 依据 §19.1.3，稳态有限速率化学与 PDF 输运计算必须提供点火源，否则冷态不反应；常用点火源为热壁面、入口或火花，或把局部高温燃料/氧化剂/产物混合物的 Patch 初始化，初始 Patch 只加速收敛、不改变最终稳态解。
aliases: [steady combustion ignition source, ignition patch, Fluent steady species ignition]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L70415-#L70421"
related: ["[[Fluent稳态反应流-冷流到点火两步求解]]", "[[Fluent非预混燃烧设置步骤]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent稳态燃烧-点火源设置与初始Patch

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 单点断言

稳态有限速率化学与 PDF 输运燃烧计算**必须有点火源**，否则冷态混合气不会发生反应；可用热表面、入口、火花，或对局部高温混合气做初始 Patch（`#L70415-#L70421`）。

## 依据

- 对 steady-state species transport 或 PDF transport，需要 ignition source 才能启动燃烧（`#L70415-#L70417`）。
- 常见点火源包括 hot surface、inlet、spark；也可 patch 一个区域为高温 fuel/oxidizer/product mixture（`#L70417-#L70419`）。
- 初始 Patch 只影响收敛速度/路径，不改变最终稳态解（`#L70419-#L70421`）。

## 边界

- “初始 Patch 不影响最终解”的表述限定稳态问题；非稳态燃烧的初始场本身是解的一部分，不能套用。
- 点火源位置与数值需按几何和入口工况设置，手册此段未给出通用温度数值。

## 相关

- [[Fluent稳态反应流-冷流到点火两步求解]]：先冷流后反应的启动流程。
- [[Fluent非预混燃烧设置步骤]]：非预混燃烧建模路线。
- [[Ansys Fluent User's Guide]]：原书来源。
