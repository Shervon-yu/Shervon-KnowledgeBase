---
type: concept
title: Fluent网格显示-框选方向决定包含与接触
question: Fluent 图形窗口框选 surfaces/volumes 时，从左向右与从右向左拖动各选中什么；Box Select Add 与 Toggle 对已有选择怎样作用？
description: 依据 §6.2.5：鼠标从左向右拖动只选完全被框包围的表面或体，从右向左拖动选与框有任何接触的表面或体；Add 把新选择追加到先前选择，Toggle 对已选框中的对象取消选择；这些鼠标功能仅用于图形窗口。
aliases: [Box Select, Box Select Add, Box Select Toggle, box selection]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.2
    lines: "#L18925-#L19563"
  - book: Ansys Fluent User's Guide
    section: §6.2.5
    lines: "#L19406-#L19438"
related: ["[[Fluent2D网格工作流-边连通性着色规则]]", "[[Fluent网格质量评价指标]]", "[[Fluent表面网格诊断-并行与体网格后不可用]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格显示-框选方向决定包含与接触

> 覆盖：《Ansys Fluent User's Guide》§6.2.5（#L19406-#L19438）

## 查询对象与口径

查询 Fluent 图形窗口对 surfaces/volumes 做鼠标框选的**拖动方向**与**集合操作**。方向规则对 `Box Select`、`Box Select Add`、`Box Select Toggle` 三者相同（#L19428、#L19432、#L19438）。

## 键值表

| 键 | 对应选择语义 | 出处 |
|---|---|---|
| 从左向右（left to right）拖动 | 只选**完全被选择框包围**（completely enclosed within the box）的 surfaces 与 volumes | #L19428 |
| 从右向左（right to left）拖动 | 选择**与选择框有任何接触**（in contact with the box）的 surfaces 或 volumes | #L19428 |
| `Box Select` | 执行框选；原文该句未单独说明是否替换旧选择 | #L19426-#L19428 |
| `Box Select Add` | 每次选择**追加到先前选择**（added to the previous），而不是替换 | #L19432 |
| `Box Select Toggle` | 若框选覆盖一个**已经选中**的 surface，会将其取消选择（de-selected） | #L19438 |

## 未定项

- `Box Select` 对旧选择的替换语义原文未在该句明确说明；不要由 Add/Toggle 反推（#L19428）。
- 这些鼠标功能**只适用于图形窗口**；显示 XY plot 或 histogram 时鼠标按钮行为不同（#L19408）。
- 点击图形窗口任一鼠标按钮会使其成为活动窗口；鼠标映射在 `File → Preferences → Navigation` 设置，更改后 Theme 变为 Custom（#L19408-#L19422）。

## 相关

- [[Fluent2D网格工作流-边连通性着色规则]]：另一类网格显示颜色编码。
- [[Fluent表面网格诊断-并行与体网格后不可用]]：表面网格诊断与显示限制。
- [[Fluent网格质量评价指标]]：网格质量背景。
- [[Ansys Fluent User's Guide]]：§6.2.5 原文。
