---
type: concept
title: Fluent引导工作流-其他首选项与默认值速查
question: Fluent 引导工作流首选项中，除 Saving data for editing tasks 三档外，Dockable Workflow Editor、.wft 自动保存、临时/模板文件夹、Verbosity 与 Task based display 各是什么规则和默认值？
description: 依据 §2.12：Save task editing data with mesh file 开启会强制三档设为 Write mesh files；Dockable Workflow Editor 改动需重启；.wft 随 mesh 自动保存默认开启、中间文件不生成；另含文件夹路径语法、Verbosity 默认 off、Task based display 三态与阈值键。
aliases: [Save task editing data with mesh file, Dockable Workflow Editor, Save workflow template with mesh file, Temporary files folder, Workflow templates folder, Verbosity, Task based display]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.12
    lines: "#L11860-#L11933"
related: ["[[Fluent引导工作流-编辑数据保存三档选项的行为]]", "[[Fluent首选项-全局设置与会话本地覆盖规则]]", "[[Fluent引导工作流-模板保存加载与任务编辑数据速查]]", "[[Fluent引导工作流-带单位字段改单位后数值自动换算]]", "[[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]]", "[[Fluent引导工作流-组任务与标准任务的更新差异]]", "[[Fluent涡轮工作流-首选项与任务编辑数据保存]]", "[[Fluent偏好设置-作用范围与存储位置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-其他首选项与默认值速查

> 覆盖：《Ansys Fluent User's Guide》§2.12 Setting Preferences for Workflows（#L11860-#L11933）。页型：P-04 查表页。

## 查询对象与口径

- **查什么**：`File → Preferences...` 中 **General** 与 **Meshing Workflow** 分类下、除 `Saving data for editing tasks` 三档本身之外的 7 个引导工作流相关首选项/控件（键）的行为与默认值（值）。
- **范围**：§2.12 正文（`#L11862-#L11930`）；入口 `File → Preferences...`，含 General、Meshing Workflow 等分类（`#L11862-#L11866`）。`Saving data for editing tasks` 三档见 [[Fluent引导工作流-编辑数据保存三档选项的行为]]，本表不重复。
- **版本**：2024 R2。

## 键值表

| 首选项/控件（键） | 规则/默认值（值） | 出处 |
|:--|:--|:--|
| **Save task editing data with mesh file**（Meshing Workflow） | 启用后，保存 mesh 文件时同时把工作流专用的任务编辑数据保存在 mesh 旁的对应 workflow 专用文件夹中；**一旦启用，Saving data for editing tasks 自动设为 Write mesh files** | `#L11870` |
| **Dockable Workflow Editor**（General） | 把引导工作流任务步骤/属性分开到可停靠、可移动/缩放（undock/resize）的 Workflow Editor；更改此选项后需**重启 Fluent 会话**才生效 | `#L11868` |
| **Save workflow template (.wft) with mesh file** | **默认开启**：每次写 mesh 文件时，Fluent 自动把当前工作流保存为与 mesh 同名的 `.wft`，放入对应的 `workflow_files` 文件夹；**自动写中间文件**（例如为回退/编辑任务）时**不创建** `.wft` | `#L11900`、`#L11904` |
| **Temporary files folder** | Fluent 使用工作流时写临时 mesh 文件的位置；须为合法位置，或默认当前工作目录；`.` 展开为当前工作目录；环境变量语法 `$env-var`（Linux）/ `%env-var%`（Windows）；Linux 还支持 `~` 家目录 | `#L11908`、`#L11912` |
| **Workflow templates folder** | 自定义工作流模板 `.wft` 文件所在位置；启动时 Fluent 加载该文件夹中 `.wft`，使其出现在 Workflow 下拉列表；若自定义模板有同名（同基名）Scheme 文件 `.scm` 放在旁边，选中该工作流时会自动加载对应 Scheme 文件（例：`my_custom_template.wft` 与 `my_custom_template.scm`） | `#L11914`、`#L11916`、`#L11920` |
| **Verbosity** | 控制任务相关的消息是否显示在控制台；**默认 off**（限制控制台输出） | `#L11922` |
| **Task based display**（Graphics Settings） | `auto`：按阈值 **Automatic display face zone limit** 与 **Automatic display facet limit** 自动显示任务对象（如细化区、边界面、尺寸盒等）；`yes`：始终按任务显示要求自动改变显示对象；`no`：整个工作流期间从不自动改变已显示对象 | `#L11926`、`#L11928`、`#L11930` |

## 例外与未定项

- **阈值无具体数**：Task based display 的 `auto` 分支只给出两个阈值键名（Automatic display face zone limit、Automatic display facet limit），原书此处未给默认数值；不编造（`#L11926`）。
- **`.wft` 自动保存的例外**：中间文件不生成 `.wft`（`#L11904`）；该自动保存与手动 `Save Workflow` / 写 mesh 随存工作流的区别见 [[Fluent引导工作流-模板保存加载与任务编辑数据速查]]。
- **与三档的联动**：`Save task editing data with mesh file` 开启会强制 Saving data for editing tasks = Write mesh files（`#L11870`）；后者行为及 FTM 对 Write into memory 的回退见 [[Fluent引导工作流-编辑数据保存三档选项的行为]]。
- **首选项作用域**：本表只收 §2.12 的键/默认值；Preferences 全局作用域、会话本地覆盖、Apply 条件与存储位置见 [[Fluent首选项-全局设置与会话本地覆盖规则]] 与 [[Fluent偏好设置-作用范围与存储位置]]。
- **Turbo 工作流**有相似但独立的章节；本节只针对 Fluent Meshing 引导工作流，见 [[Fluent涡轮工作流-首选项与任务编辑数据保存]]。
- 原文未给出 Dockable Workflow Editor 默认开关状态（只说启用后行为且改动需重启）；本表不臆造默认值。UI 截图不承载本表，不嵌入。

## 相关

- [[Fluent引导工作流-编辑数据保存三档选项的行为]]：Saving data for editing tasks 的 Write mesh files/Write into memory/Do not save data 三档。
- [[Fluent首选项-全局设置与会话本地覆盖规则]]：Preferences 全局作用域与本地覆盖规则。
- [[Fluent引导工作流-模板保存加载与任务编辑数据速查]]：§2.11 Save/Load/Reset、写 mesh 保存工作流与 `.wft` 版本。
- [[Fluent引导工作流-带单位字段改单位后数值自动换算]]：编辑带单位字段后的自动数值换算。
- [[Fluent引导工作流-模板默认设置的模型依赖与用户覆盖]]：默认设置随模型变化、显式用户设置跨模型保留。
- [[Fluent引导工作流-组任务与标准任务的更新差异]]：组任务与标准任务更新差异。
- [[Fluent涡轮工作流-首选项与任务编辑数据保存]]：Turbo 工作流相似而独立的首选项页。
- [[Fluent偏好设置-作用范围与存储位置]]：Preferences 存储位置、作用范围与恢复默认。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
