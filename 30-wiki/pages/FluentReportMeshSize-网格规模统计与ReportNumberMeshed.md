---
type: concept
title: FluentReportMeshSize-网格规模统计与ReportNumberMeshed
question: Fluent 的 Report Mesh Size 对话框统计哪些节点、面与单元数，初始网格生成失败时启用 Report Number Meshed 会怎样改变显示？
description: 依据 §6.3.2：Report Mesh Size 报告节点、面、单元数，节点与面分为边界上和单元区内部使用的两类，点击 Update 刷新；若初始网格生成失败，启用 Report Number Meshed 会把标题 Boundary/Interior 换成 Total/Meshed，分别报告总边界节点/面数与已划分数量。
aliases: [Report Mesh Size, Report Number Meshed, mesh statistics, 网格统计]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.3.2
    lines: "#L19766-#L19770"
related: ["[[FluentDomains-网格报告与清除仅活动域]]", "[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent网格检查-负体积零面积与右手系判据]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentReportMeshSize-网格规模统计与ReportNumberMeshed

> 覆盖：《Ansys Fluent User's Guide》§6.3.2（#L19766-#L19770）

## 查询对象与口径

`Report Mesh Size` 对话框中各统计字段与选项的含义（§6.3.2 #L19768-#L19770）。

## 键值表

| 键（字段/选项） | 值（显示/含义） | 出处 |
|---|---|---|
| 统计量 | nodes、faces、cells 数量 | #L19768 |
| 默认节点/面分组 | `Boundary`（定义边界的）与 `Interior`（在 cell zones 内部使用的） | #L19768 |
| 刷新当前统计 | 点击 `Update` 查看最新网格统计 | #L19768 |
| `Report Number Meshed` 用途 | 初始网格生成失败时确定已成功划分（meshed）的边界节点和边界面数量 | #L19770 |
| 启用 `Report Number Meshed` 后 `Boundary` 标题 | 被 `Total` 取代，报告边界节点与边界面的总数 | #L19770 |
| 启用 `Report Number Meshed` 后 `Interior` 标题 | 被 `Meshed` 取代，报告已划分（meshed）的边界节点和面数量 | #L19770 |

## 适用范围与边界

- `Report Number Meshed` 针对初始网格生成失败时的已划分数排查；启用后 `Total`/`Meshed` 不再可理解为原来的 Boundary/Interior（#L19770）。
- 使用 domains 生成网格或分组 zones 报告时只作用活动域，见 [[FluentDomains-网格报告与清除仅活动域]]（#L19592）。
- 本页只涉及数量统计；质量度量为 [[FluentCheckQuality-默认指标与详细级别]]，检查项为 [[Fluent网格检查-负体积零面积与右手系判据]]。

## 相关

- [[FluentDomains-网格报告与清除仅活动域]]：domains 分组时报告与清除仅限活动域。
- [[FluentCheckQuality-默认指标与详细级别]]：质量指标而非规模的报告。
- [[Fluent网格检查-负体积零面积与右手系判据]]：`Mesh → Check` 的其他检查内容。
- [[Ansys Fluent User's Guide]]：§6.3.2 原文。
