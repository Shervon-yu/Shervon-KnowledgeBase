---
type: concept
title: FluentNOx湍流PDF模式-混合分数须与Soot一致
question: 同时启用 NOx 与 Soot 模型时，Turbulence Interaction Mode 的 PDF Mode 有什么一致性要求？
description: 若在 NOx 或 Soot 任一模型对话框的 PDF Mode 中选了 mixture fraction，则所有其他相关对话框也必须选 mixture fraction；该选项仅非预混或部分预混燃烧可用，选后 NOx 率会预先列表以加速计算。
aliases: [mixture fraction PDF mode, PDF Mode一致性, NOx Soot PDF模式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.1.1.11
    lines: "#L75888-#L75902"
related: ["[[FluentNOx模型参数与后处理变量速查]]", "[[FluentNOx模型后处理流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentNOx湍流PDF模式-混合分数须与Soot一致

> 覆盖：《Ansys Fluent User's Guide》§22.1.1.11（#L75888-#L75902）

## 定义

NOx 模型 Turbulence Interaction Mode 标签页的 PDF Mode 决定计入哪些湍流脉动来求平均 NOx 生成率；其中 `mixture fraction` 基于混合物分数脉动（《Ansys Fluent User's Guide》§22.1.1.11 #L75880-#L75888）。

## 判据/规则

- **一致性要求（P-01 断言）**：当把 NOx 与其他污染物（如 Soot）模型一起建模时，应比较 NOx Model 对话框与 Soot Model 对话框 Turbulence Interaction Mode 组的 PDF Mode 选项；**只要任一对话框选了 mixture fraction，则其他所有对话框也必须选 mixture fraction**（#L75890-#L75892）。
- `mixture fraction` 选项仅当采用非预混（non-premixed）或部分预混（partially premixed）燃烧模型时可用（#L75894）。
- 选 mixture fraction 后，瞬时温度与 species 浓度按混合物分数与焓从 PDF 查找表取得，各 cell 算瞬时 NOx 生成率；用于卷积 NOx 生成率的 PDF 与计算平均流场物性所用 PDF 相同（单混合物分数用 beta PDF；双混合物分数可用 beta 或 double delta PDF），PDF 由各 cell 的混合物分数均值与方差算出（#L75894）。
- 选 mixture fraction 时 Fluent 会在第一次 NOx 迭代预先计算并列表 NOx rates 以加速，控制台显示 `Performing Pollutant PDF integrations...`（#L75896-#L75902）。

## 适用范围与边界

- 本条只约束 PDF Mode 的一致性；PDF Type、PDF Points、Temperature Variance、Tmax Option、Species 等其他参数见 [[FluentNOx模型参数与后处理变量速查]]。
- 其他 PDF Mode（temperature、temperature/species）不适用 mixture fraction 的预先列表机制。

## 相关

- [[FluentNOx模型参数与后处理变量速查]]
- [[FluentNOx模型后处理流程]]
- [[Ansys Fluent User's Guide]]
