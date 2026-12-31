---
type: concept
title: Fluent参数化研究-设计点报告设置须早于更新
question: 设计点报告的设置何时保存、何时生效？更新后再改 Report Settings 能否回填已完成设计点的报告？
description: 依据用户指南 §46.8.1：Design Point Report Settings 的 Save Settings 保存的设置用于所有设计点报告，且必须在更新相关设计点之前保存；更新后再改设置只影响之后生成的报告，不会自动回填已完成设计点的报告数据；Fluent 在更新设计点时按已保存设置自动生成各 DP 报告。
aliases: [Fluent Design Point Report Settings, Fluent Save Settings design point report, Design Point Report timing]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.8.1
    lines: "#L126319-#L126452"
  - book: Ansys Fluent User's Guide
    section: §46.8.1.2
    lines: "#L126385-#L126394"
related:
  - "[[Fluent参数化研究报告-单点与参数化报告]]"
  - "[[Fluent参数化研究-参数化报告条件格式与命名表达式]]"
  - "[[Fluent参数化研究-报告图像滑块与导出交互差异]]"
  - "[[Fluent参数化研究-更新后改动的三分支处理]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-设计点报告设置须早于更新

> 覆盖：《Ansys Fluent User's Guide》§46.8.1 Design Point Reports（`#L126319-#L126452`），关键句 `#L126385-#L126394`。

## 断言

- **Save Settings 的作用域**：在 Design Point Report Settings 节点保存当前报告设置后，该设置作为模板用于**所有设计点报告**（`#L126391`）。
- **必须早于更新**：要把某组报告设置应用到设计点报告，必须在**更新相关设计点之前保存**（`#L126391`）。
- **更新后改不追溯**：更新完成后再改 Report Settings，只影响**此后生成**的报告，**不会自动回填**已完成设计点的报告数据（同一 Note 的后果；原文 `#L126385-#L126394`）。
- 更新设计点时 Fluent 按保存的模板自动为每个设计点生成各自报告；之后可在 `Current Report` 下拉选某 DP 查看/编辑其报告（§46.8.1.3，`#L126433-#L126452`）。

## 适用边界

- 该时序约束针对**单点报告**模板；参数化报告是汇总视图，设置入口不同（§46.8.2）。
- 要捕获报告数据，设计点表 `Capture Simulation Report Data` 列需启用；默认初值见偏好页。
- 若在更新前改报告章节、布局、图形对象或命名表达式，保存后才会进入之后生成的报告。

## 相关

- [[Fluent参数化研究报告-单点与参数化报告]]：单点与参数化报告结构。
- [[Fluent参数化研究-参数化报告条件格式与命名表达式]]：条件格式、命名表达式差异。
- [[Fluent参数化研究-报告图像滑块与导出交互差异]]：滑块与导出差异。
- [[Fluent参数化研究-更新后改动的三分支处理]]：更新后改动处理。
- [[Ansys Fluent User's Guide]]：本页出处章。
