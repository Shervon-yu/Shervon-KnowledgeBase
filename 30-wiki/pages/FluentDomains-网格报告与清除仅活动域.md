---
type: concept
title: FluentDomains-网格报告与清除仅活动域
question: Fluent Meshing 使用 domains 生成网格或分组 zone 后，Report Mesh Size 与清除网格等报告/操作作用于哪个域？
description: 依据 §6.1.15 与 §6.3 导语：若用 domains 生成网格或将 zones 分组报告，Report Mesh Size 等网格报告只对活动域（active domain）适用；清除网格也只清除活动域内的网格。
aliases: [domains, active domain, Report Mesh Size, Clear mesh]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L19564-#L20253"
  - book: Ansys Fluent User's Guide
    section: §6.1.15（Clearing the Mesh）
    lines: "#L18911-#L18923"
  - book: Ansys Fluent User's Guide
    section: §6.3（导语报告范围）
    lines: "#L19590-#L19592"
related: ["[[FluentReportMeshSize-网格规模统计与ReportNumberMeshed]]", "[[Fluent网格清除-Clear与Reset删除范围]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDomains-网格报告与清除仅活动域

> 覆盖：《Ansys Fluent User's Guide》§6.1.15（#L18911-#L18923）、§6.3 导语（#L19590-#L19592）

## 单点断言

一旦使用 **domains** 生成网格，或把 zones 分组用于报告，相关网格报告与清除操作**只作用于 active domain（活动域）**（§6.1.15 #L18923、§6.3 #L19592）。

## 依据

- **报告范围**：`Report Mesh Size` 等网格报告只适用于 active domain（#L19592）。
- **清除范围**：若使用了 domains 生成网格或分组 zones 报告，执行清网格时只清除 active domain 中的网格（#L18923）。Clear 本身删除哪些对象见 [[Fluent网格清除-Clear与Reset删除范围]]。

## 适用范围与边界

- “仅活动域”的前提是用了 domains 生成网格或分组 zones 报告；不能当作没有 domains 时所有报告/清除也自动局限于活动域的普遍声明（#L18923、#L19592）。
- 本页不涵盖域切换 UI 或 domain 创建的完整流程；其他域的网格不受本次清除影响，但域间切换步骤原文此段未展开（#L18923）。

## 相关

- [[Fluent网格清除-Clear与Reset删除范围]]：`Mesh → Clear` 与 `mesh/reset-mesh` 的删除对象与确认要求。
- [[FluentReportMeshSize-网格规模统计与ReportNumberMeshed]]：受活动域影响的规模报告。
- [[Fluent文件IO网格与FluentMeshing限制]]：Fluent Meshing 网格/文件边界。
- [[Fluent网格与求解模式切换限制]]：网格转入 solver 模式边界。
- [[Ansys Fluent User's Guide]]：§6.1.15 与 §6.3 原文。
