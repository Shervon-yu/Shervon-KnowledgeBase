---
type: concept
title: Fluent引导工作流-编辑数据保存三档选项的行为
question: Fluent 引导工作流首选项中 Saving data for editing tasks 的 Write mesh files、Write into memory、Do not save data 三档分别是什么行为？
description: 依据 §2.12：Write mesh files（默认）在编辑网格相关任务时把 mesh 存到临时文件夹，禁用则编辑时自动逐个更新此前任务重生成；Write into memory 存内存，但 Fault-tolerant 工作流不完全支持而回退到 Write mesh files；Do not save data 不存 mesh，回退后再更新该任务会连带更新此前所有任务。
aliases: [Saving data for editing tasks, Write mesh files, Write into memory, Do not save data, 编辑数据保存]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.12
    lines: "#L11860-#L11933"
related: ["[[Fluent引导工作流-其他首选项与默认值速查]]", "[[Fluent首选项-全局设置与会话本地覆盖规则]]", "[[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]", "[[Fluent引导工作流-带单位字段改单位后数值自动换算]]", "[[Fluent引导工作流-模板保存加载与任务编辑数据速查]]", "[[Fluent引导工作流-组任务与标准任务的更新差异]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-编辑数据保存三档选项的行为

> 覆盖：《Ansys Fluent User's Guide》§2.12 Setting Preferences for Workflows（#L11860-#L11933）。页型：P-04 查表页。

## 查询对象与口径

- **查什么**：`File → Preferences...` 的 **Meshing Workflow** 分类中 **Saving data for editing tasks** 首选项的三档取值（键）分别对应什么行为、默认值与例外（值）。
- **位置与范围**：首选项对话框入口 `File → Preferences...`，含 General 与 Meshing Workflow 等分类（`#L11862-#L11866`）；该字段控制 Fluent 在使用引导工作流时如何保存检查点/编辑所需 mesh 信息（`#L11872`、`#L11874`）。三档之外的其余首选项归 [[Fluent引导工作流-其他首选项与默认值速查]]。

## 键值表

| 选项（键） | 行为（值） | 例外/后果 | 出处 |
|:--|:--|:--|:--|
| **Write mesh files**（默认） | 编辑工作流内网格相关任务期间，把 mesh 文件保存到临时文件夹；启用（默认）时 Fluent 生成 mesh 文件，供已完成的网格相关任务需要被编辑时使用。 | 禁用时 Fluent 不创建 mesh 文件；当已完成的网格相关任务需要编辑时，Fluent 会自动依次更新此前每个任务，以重新生成所需 mesh 文件。若任务定义完成后不需要再编辑，原书建议禁用本档。 | `#L11874-#L11882` |
| **Write into memory** | 编辑网格相关任务期间，把 mesh 文件信息保存到内存中。 | **Fault-tolerant Meshing 工作流不完全支持** Write into memory，因此即使选择本档，该工作流也改用 **Write mesh files**。 | `#L11884`、`#L11888` |
| **Do not save data** | 编辑任务时不保存 mesh 文件。 | 若 Saving data for editing tasks 为 Do not save data，先对某任务回退其改动，再更新该任务时，会连带更新此前所有任务。 | `#L11890`、`#L11894` |

- **两档共同后备**：无论选 Write mesh files 还是 Write into memory，任务完成时都会保存该任务对应的 mesh 信息；当要编辑一个已完成任务的设置时，会取出该任务保存的 mesh 信息，并按它恢复任务设置（`#L11896`）。
- **与另一首选项联动**：若启用 `Save task editing data with mesh file`，Saving data for editing tasks 会自动设为 Write mesh files；该字段细节见 [[Fluent引导工作流-其他首选项与默认值速查]]（`#L11870`）。

## 例外与未定项

- **默认档**：原文明示 Write mesh files 为默认（`#L11874-#L11876`）；Write into memory 被 Fault-tolerant 工作流回退为 Write mesh files（`#L11888`）。
- **三档之外**：Dockable Workflow Editor（需重启）、Save workflow template (.wft) with mesh file、Temporary files folder、Workflow templates folder、Verbosity、Task based display（阈值）属 [[Fluent引导工作流-其他首选项与默认值速查]]；不把其默认值抄入本表。
- **与编辑语义的衔接**：`Do not save data` 的回退→更新连带前序任务（`#L11894`）是保存档位的副作用；Edit/Revert and Edit 的 Update/Cancel 语义见 [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]。
- **与 FTM 的其他回退**：原文只列 FTM 对 Write into memory 不完全支持这一例外；其他工作流/版本是否另有回退未提，不补充。
- 首选项存储位置与全局/会话本地作用域见 [[Fluent首选项-全局设置与会话本地覆盖规则]]；该页管作用域，不管这三档的语义。UI 截图不承载本表，不嵌入。

## 相关

- [[Fluent引导工作流-其他首选项与默认值速查]]：Dockable Workflow Editor、.wft 自动保存、临时/模板文件夹、Verbosity、Task based display。
- [[Fluent首选项-全局设置与会话本地覆盖规则]]：Preferences 全局作用域、本地覆盖与 Apply 条件。
- [[Fluent引导工作流-Edit与Revert-and-Edit的编辑语义]]：编辑/回退/取消对任务与下游状态的影响。
- [[Fluent引导工作流-带单位字段改单位后数值自动换算]]：编辑带单位字段后的自动数值换算。
- [[Fluent引导工作流-模板保存加载与任务编辑数据速查]]：模板保存/加载、任务编辑数据复制与 `.wft` 版本号。
- [[Fluent引导工作流-组任务与标准任务的更新差异]]：组任务更新会顺序更新组内所有任务。
- [[Fluent文件IO网格与FluentMeshing限制]]：网格模式 I/O 与文件限制总览。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
