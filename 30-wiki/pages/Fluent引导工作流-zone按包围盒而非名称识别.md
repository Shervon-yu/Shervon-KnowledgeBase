---
type: concept
title: Fluent引导工作流-zone按包围盒而非名称识别
question: 自定义 journal 或上游任务改变了 zone 名称后，Fluent 引导工作流靠什么识别 zone？
description: 依据 §2.3：自定义 journal 脚本或上游任务可能改变 zone 名称，给后续任务识别带来困难；Fluent 的应对是用 zone 的包围盒（bounding box，按位置）而不是名称来识别 zone（#L11702）。
aliases: [bounding box, zone识别, 包围盒, zone name change]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.3
    lines: "#L11702-#L11702"
related: ["[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]", "[[Fluent引导工作流-标准journal只记录改动值]]", "[[Fluent引导工作流-Python接口与TaskObject帮助查询]]", "[[Fluent引导工作流-通配符录入对journal回放的影响]]", "[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent引导工作流-区命名模式与类型映射速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-zone按包围盒而非名称识别

> 覆盖：《Ansys Fluent User's Guide》§2.3 Customizing Workflows 中 zone 识别段（#L11702）。页型：P-01 断言页。

## 单点断言

**在 Fluent 引导工作流中，自定义 journal 脚本或上游任务可能改变 zone 的名称、从而使后续任务难以按名称识别 zone；为缓解该问题，Fluent 使用 zone 的包围盒（bounding box）**按位置**来识别 zone，而不是按其名称识别**（§2.3，`#L11702`）。

## 依据

- **问题产生**：自定义 journal 脚本或上游任务（upstream task）可能改变 zone 名称，导致后续按固定名称识别变得困难（`#L11702`）。
- **Fluent 的缓解机制**：Fluent 用 zone 的包围盒（bounding box）来识别 zone——依据其空间位置（location）而非名称（name）（`#L11702`）。
- 这一机制与工作流其他特性并列出现于 §2.3：可多次添加的任务清单（`#L11684-#L11692`）、标准 journal 只记改动值（`#L11696`）、自定义 journal 须在全新会话录制（`#L11700`）；本页只抽取 zone 识别这一条。

## 适用范围与边界

- 本页只陈述 **§2.3 原文给出的缓解机制（bbox by location rather than name）**（`#L11702`）；原文没有给出包围盒匹配的容差、坐标维度、优先级算法，也没有说所有按名称匹配的机制都已废除，不补充。
- **不保证任意几何变化都能识别**：原文只说 by location rather than name，用于缓解 journal/上游任务改名造成的困难（`#L11702`）；不要外推为“移动/缩放/变形后仍一定匹配”。
- 与 **通配符动态匹配**不同：Use Wildcard 录入的 journal 回放时按通配符字符串匹配标签/zone，见 [[Fluent引导工作流-通配符录入对journal回放的影响]]；与工作流 zone **名称** 的旧版兼容问题（2020 R1）见 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]。
- 与标准 journal“只记改动值”无关，见 [[Fluent引导工作流-标准journal只记录改动值]]；自定义 journal 的创建前提见 [[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]。

## 相关

- [[Fluent引导工作流-可重复添加的任务]]：§2.3 的可重复任务清单。
- [[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]：可能触发 zone 名称变化的自定义 journal 的创建前提。
- [[Fluent引导工作流-标准journal只记录改动值]]：工作流内标准 journal 记录策略与 workflow 前缀。
- [[Fluent引导工作流-Python接口与TaskObject帮助查询]]：任务对象 Python 帮助查询入口。
- [[Fluent引导工作流-通配符录入对journal回放的影响]]：Use Wildcard 回放时按通配符字符串动态匹配标签/zone。
- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：旧版 journal/.wft 的 zone 名兼容限制。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
