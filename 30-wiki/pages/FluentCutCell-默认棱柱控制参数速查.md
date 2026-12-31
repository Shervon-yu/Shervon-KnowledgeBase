---
type: concept
title: FluentCutCell-默认棱柱控制参数速查
question: CutCell 完成后自动为后续棱柱生成设了哪些默认控制参数？
description: CutCell 生成的 face zones 按 cell neighbor 分离、法向指向流体区，并为后处理棱柱生成自动设置边交换、平滑、收缩与偏斜阈值等默认值。
aliases: [CutCell 默认棱柱参数, CutCell 后处理棱柱默认值]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.14 CutCell Meshing
    lines: "#L28095-#L28263"
related: ["[[FluentCutCell-棱柱生长限制与后处理改进]]", "[[FluentCutCell-网格生成与边界恢复流程]]", "[[FluentCutCell-基尺寸公式与网格细化]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCutCell-默认棱柱控制参数速查

> 覆盖：《Ansys Fluent User's Guide》§7.14 CutCell Meshing（`#L28095-#L28263`）

## 查询对象与口径

- 对象：CutCell 网格生成后，由其面 zones 自动设置的棱柱生成/改进控制默认值。
- 前置事实：生成的 face zones 按 cell neighbor 分离；连接同一流体 cell zone 的面法向指向该流体区；每个流体 cell zone 对应的面 zones 自动组成一个 face zone group。
- 口径：这些默认值为后续棱柱生成减少阶梯化而设；表中"启用/禁用"为原文默认行为。

| 控制项 | 默认 | 说明 |
|:---|:---|:---|
| 边交换（improve/edge-swap） | 禁用 | 改进阶段默认不做边交换 |
| 面平滑（face-smooth） | 禁用 | 改进阶段默认不做面平滑 |
| 边交换与边/节点平滑偏斜阈值（improve/swap-smooth-skew） | 0.95 | 超过阈值的面区域不参与交换/平滑 |
| 邻近收缩（proximity/allow-shrinkage） | 启用 | 允许为保质量收缩层 |
| 邻近平滑率（proximity/smoothing-rate） | 1.2 | 邻近平滑参数 |
| 忽略无效法向（normal/ignore-invalid-normals） | 禁用 | 不忽略无效法向 |
| 最大允许单元偏斜（max-allowable-cell-skew） | 0.999 | 超过即视为坏单元 |
| 沿底区特征线平滑法向（identify-feature-line） | 启用 | 保留特征线 |
| 平滑后 cap 最大偏斜（max-allowable-cap-skew） | 0.999 | cap 偏斜阈值 |
| 改进质量度量（quality-method） | orthoskew | 质量方法 |
| 每层单元质量改进（cell-quality-improve） | 启用 | 每层都执行质量改进 |
| cap 角调整高度（corner-height-weight） | 启用 | 角点高度加权 |
| 强行平滑（smooth-brute-force） | 禁用 | 默认不强行平滑 |

## 未定项与边界

- 表中括号内为原书给出的 TUI 片段或对应控制名；不同版本界面可能不同，以生成时的控制台默认输出为准。
- 这些默认值不等于保证：共享边/顶点、共享面、大长宽比与悬挂节点仍会造成限制，见 [[FluentCutCell-棱柱生长限制与后处理改进]]。

## 相关

- [[FluentCutCell-棱柱生长限制与后处理改进]]
- [[FluentCutCell-网格生成与边界恢复流程]]
- [[FluentCutCell-基尺寸公式与网格细化]]
