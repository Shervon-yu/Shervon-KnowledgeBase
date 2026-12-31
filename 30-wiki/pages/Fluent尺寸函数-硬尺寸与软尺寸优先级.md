---
type: concept
title: Fluent尺寸函数-硬尺寸与软尺寸优先级
question: 尺寸函数之间冲突时，硬尺寸与软尺寸的优先级是什么？
description: 依据 §7.2，硬尺寸（curvature/proximity/BOI 以 Hard 给出）覆盖一切其他尺寸；未给 hard 时，重叠的软尺寸取最细。meshed 默认是软尺寸。
aliases: [hard sizing, soft sizing, 尺寸函数优先级]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2
    lines: "#L20580-#L21079"
related: ["[[Fluent尺寸函数-曲率与法向角]]", "[[Fluent尺寸函数-邻近间隙与面邻近选项]]", "[[Fluent默认尺寸函数的缺省参数]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent尺寸函数-硬尺寸与软尺寸优先级

> 覆盖：《Ansys Fluent User's Guide》§7.2（`#L20580-#L21079`）

## 单点断言

尺寸函数冲突时：**Hard 尺寸覆盖任何其他尺寸（含其他 hard）；未指定 hard 时，软尺寸（soft）之间取限制最强者（最小尺寸）**。

## 依据

- **Soft** 是尺寸函数的默认行为：若某处软尺寸小于其他假设尺寸则被采用，否则忽略（`#L20788`）。
- **Hard** 尺寸优先于其他所有尺寸；与另一个 hard 尺寸重叠时，后定义的生效或结果不可预期，故**不要在同一位置放两个 hard 尺寸**（`#L20770-#L20786`）。
- **Meshed** 尺寸默认是软行为（Release 15 之前为硬行为）（`#L20752-#L20760`）。
- 曲率、邻近、BOI 等函数在 Create/Edit 对话框均可选 Hard 或 Soft 类型。

## 边界

- 想让局部加密“强制生效”才用 Hard；Hard 过多会造成尺寸突变、恶化体网格，优先用软尺寸加全局最小尺寸控制。

## 相关

- [[Fluent尺寸函数-曲率与法向角]]
- [[Fluent尺寸函数-邻近间隙与面邻近选项]]
- [[Fluent默认尺寸函数的缺省参数]]
- [[Fluent尺寸场-计算后的锁定与缩放周期滤镜]]
