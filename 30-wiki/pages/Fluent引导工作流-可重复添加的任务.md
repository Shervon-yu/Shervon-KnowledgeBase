---
type: concept
title: Fluent引导工作流-可重复添加的任务
question: Fluent 引导工作流中哪些任务可以被重复添加到工作流？
description: 依据 §2.3：可多次添加到 Fluent 引导工作流的任务只有 4 个——Update Regions、Add Boundary Type、Update Boundaries、Run Custom Journal；其他任务是否可选由前后任务输入/输出依赖决定。
aliases: [可重复任务, Update Regions, Add Boundary Type, Update Boundaries, Run Custom Journal]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.3
    lines: "#L11678-#L11735"
related: ["[[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]", "[[Fluent引导工作流-标准journal只记录改动值]]", "[[Fluent引导工作流-zone按包围盒而非名称识别]]", "[[Fluent引导工作流-Python接口与TaskObject帮助查询]]", "[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent引导工作流-组任务与标准任务的更新差异]]", "[[Fluent引导工作流-通配符语法速查]]", "[[Fluent引导工作流-区命名模式与类型映射速查]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-可重复添加的任务

> 覆盖：《Ansys Fluent User's Guide》§2.3 Customizing Workflows（#L11678-#L11735）。页型：P-04 查表页。

## 查询对象与口径

- **查什么**：在 Fluent Meshing 的引导工作流（Watertight Geometry 或 Fault-tolerant Meshing）的任务树中，**按任务名（键）查它能否在同一工作流里被多次添加（值）**。
- **口径**：仅收录 §2.3 原文明列“following tasks can be added multiple times”的清单（`#L11684-#L11692`）；其他任务能否出现在某一步，由该任务所需的输入与它提供的输出、以及前序任务决定（`#L11680`、`#L11684`），不在本页逐项列默认流程顺序。
- **版本**：2024 R2。

## 键值表

| 任务名（键） | 能否多次添加（值） | 出处 |
|:--|:--|:--|
| **Update Regions** | 是 | `#L11686` |
| **Add Boundary Type** | 是 | `#L11688` |
| **Update Boundaries** | 是 | `#L11690` |
| **Run Custom Journal** | 是 | `#L11692` |
| 其他工作流任务 | 不在原文明列的可重复添加清单；是否可用/可选取决于前序任务的输入输出依赖与流程位置（仅按任务逐一判断，原文未给出通用可重复规则） | `#L11680`、`#L11684` |

## 例外与未定项

- **仅 4 个**：可多次添加的清单到 `Run Custom Journal` 为止（`#L11692`），不得把“常见任务”扩入；例如 Update Boundaries 虽在另一节以“part of auto workflow”出现，但本表只按 §2.3 清单取值。
- **输入/输出依赖**：任务有必需输入与产出输出，其他任务可能依赖这些输出，因而随前序任务完成情况才可选（`#L11680`、`#L11684`）；原文没有给出所有任务的依赖矩阵，本页不编造。
- §2.3 其余内容已拆至独立页，不混入本表：自定义 journal 必须全新会话创建见 [[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]；标准 journal 只记改动值与 workflow 前缀见 [[Fluent引导工作流-标准journal只记录改动值]]；zone 按包围盒识别见 [[Fluent引导工作流-zone按包围盒而非名称识别]]；Python 接口与 `help()` 见 [[Fluent引导工作流-Python接口与TaskObject帮助查询]]。
- §2.3.1 Python 示例在提供的 md 中代码块为空，未重建；本表不依赖该示例。原书界面截图为 UI 截图，不嵌入。

## 相关

- [[Fluent引导工作流-自定义journal须在全新Meshing会话录制]]：Run Custom Journal 使用的自定义 journal 创建限制。
- [[Fluent引导工作流-标准journal只记录改动值]]：工作流内标准 journal 的记录差异与 workflow 命令前缀。
- [[Fluent引导工作流-zone按包围盒而非名称识别]]：zone 名称变化时工作流识别 zone 的机制。
- [[Fluent引导工作流-Python接口与TaskObject帮助查询]]：任务对象 Python 帮助查询入口。
- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：旧 zone 名称导致的 journal/.wft 兼容问题。
- [[Fluent引导工作流-组任务与标准任务的更新差异]]：组任务与标准任务更新次数差异。
- [[Fluent引导工作流-通配符语法速查]]：通配符录入符号表（Use Wildcard）。
- [[Fluent文件IO网格与FluentMeshing限制]]：网格模式 I/O 与文件限制总览。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
