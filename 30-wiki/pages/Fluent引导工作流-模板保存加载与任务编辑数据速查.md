---
type: concept
title: Fluent引导工作流-模板保存加载与任务编辑数据速查
question: Fluent 引导工作流的 Save/Load Workflow、Reset Workflow、写 mesh 时保存的工作流与任务编辑数据、.wft 版本号分别是什么规则？
description: "依据 §2.11：Save Workflow 保存任务/子任务/设置为自定义模板；Load Workflow 加载；Delete 删除任务、Reset Workflow 重置全部；写 mesh 时当前工作流随 mesh 保存并把任务编辑数据复制到 workflow_files（受首选项控制）；.wft 含版本号，2024 R2 内部为 “version”: “24.2”。"
aliases: ["Save Workflow", "Load Workflow", "Reset Workflow", "workflow_files", ".wft版本", "任务编辑数据"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.11
    lines: "#L11838-#L11859"
related: ["[[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]]", "[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent引导工作流-编辑数据保存三档选项的行为]]", "[[Fluent引导工作流-其他首选项与默认值速查]]", "[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent涡轮工作流-首选项与任务编辑数据保存]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-模板保存加载与任务编辑数据速查

> 覆盖：《Ansys Fluent User's Guide》§2.11 Saving and Loading Workflows（#L11838-#L11859）。页型：P-04 查表页。

## 查询对象与口径

- **查什么**：Fluent Meshing 引导工作流中保存/加载/重置操作、写 mesh 时的工作流与任务编辑数据产物、模板 `.wft` 的版本标记（键）及对应规则（值）。
- **范围**：§2.11 正文（`#L11838-#L11859`），面向 Watertight Geometry / Fault-tolerant Meshing 等 Fluent Meshing 引导工作流；Turbo 工作流另有独立章节 [[Fluent涡轮工作流-首选项与任务编辑数据保存]]。
- **版本**：2024 R2。

## 键值表

| 操作/产物（键） | 规则/值 | 出处 |
|:--|:--|:--|
| **Save Workflow** | 可随时点击保存；把当前工作流的任务、子任务及其设置保存为自己的自定义工作流模板，以便将来复用 | `#L11840-#L11842` |
| **Load Workflow** | 加载已保存的自定义工作流 | `#L11844` |
| **Delete** | 任务右键菜单中的 Delete 命令；当某任务设置出错需要移除时使用（删除该任务） | `#L11846` |
| **Reset Workflow** | 点击 Reset Workflow 重置整个工作流 | `#L11846` |
| **写 mesh 时保存工作流** | 使用 `File > Write > Mesh...` 写出 mesh 文件时，Fluent 将当前工作流连同 mesh 信息一起保存在所写 mesh 文件中 | `#L11848` |
| **任务编辑数据复制** | 保存 mesh 文件的同时，Fluent 会把当前工作流会话临时文件夹中与该工作流相关的任务编辑数据复制到独立的 workflow 专用文件夹（例如 `my_mesh_file workflow_files`）；这些数据使另一个 Fluent 会话在回退/编辑任务时更容易使用该工作流；此行为由首选项 **Save task editing data with mesh file** 控制 | `#L11852` |
| **`.wft` 版本标记** | 保存的工作流模板文件 `*.wft` 中含有当前发行版本号；2024 R2 内部记录形如 `"version": "24.2"` | `#L11856` |
| **默认设置 vs 用户显式设置** | 工作流文件/journal 中的默认设置是 model-based（随新模型变化）；用户显式改过的值作为用户设置跨模型保留 | `#L11858`（详见专页） |

## 例外与未定项

- **本表不含** `.wft` 自动随 mesh 保存的默认开关与“自动写中间文件时不生成 `.wft`”规则：那属 §2.12 首选项，见 [[Fluent引导工作流-其他首选项与默认值速查]]（`#L11900-#L11904`）；本表只收 §2.11 的保存/加载/复制/版本。
- **默认 vs 显式设置** 已在 P-01 页 [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]] 展开；本表仅列索引，不再复述边界。
- **旧版 `.wft` 兼容**：本表 `.wft` 版本号不保证 2020 R1 之前创建的模板可用；旧版因 zone 名称/列表变化不能工作，见 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]（`#L11662`、`#L11666`）。
- 原文对 workflow 专用文件夹名仅举 `my_mesh_file workflow_files` 示例；未说明所有平台路径细节（另见 §2.12 folder 首选项）。`"version": "24.2"` 是原文示例的内部记录格式，不当成所有版本号字符串模板外推。
- Save/Load/Reset 的按钮位置与界面截图为 UI 截图，不承载本表，不嵌入。

## 相关

- [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]]：默认设置随模型变化、显式用户设置跨模型保留。
- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：2020 R1 之前 journal/.wft 的兼容问题。
- [[Fluent引导工作流-编辑数据保存三档选项的行为]]：Saving data for editing tasks 三档及 FTM 回退。
- [[Fluent引导工作流-其他首选项与默认值速查]]：`.wft` 随 mesh 自动保存、文件夹、Verbosity、Task based display 等。
- [[Fluent引导工作流-可重复添加的任务]]：可多次添加的工作流任务清单。
- [[Fluent涡轮工作流-首选项与任务编辑数据保存]]：Turbo 工作流相似但独立的保存/首选项。
- [[Fluent文件IO网格与FluentMeshing限制]]：网格模式 I/O 与文件限制总览。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
