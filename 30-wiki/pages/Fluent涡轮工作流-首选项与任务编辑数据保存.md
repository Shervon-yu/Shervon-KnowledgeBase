---
type: concept
title: Fluent涡轮工作流-首选项与任务编辑数据保存
question: Fluent Turbo Workflow 在保存 case 或 mesh 时如何保存任务编辑数据，Saving data for editing tasks 两个选项行为有何不同？
description: §14.1.14–§14.1.15：写 mesh 或 case 时可将任务编辑数据存入相邻 workflow 专用文件夹；Saving data for editing tasks 默认 Write case files，临时创建 case 供编辑；选 Do not save data 时编辑不存 case，回退后更新会依次更新先前任务。
aliases: [Save task editing data with case file, Saving data for editing tasks, Dockable Workflow Editor, Turbo Workflow Preferences]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.1（整节）
    lines: "#L57775-#L58431"
  - book: Ansys Fluent User's Guide
    section: §14.1.14 Saving and Loading Turbo Workflows
    lines: "#L58360-#L58378"
  - book: Ansys Fluent User's Guide
    section: §14.1.15 Applying Preferences to the Turbo Workflow
    lines: "#L58380-#L58428"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Fluent涡轮工作流-模型扇区限制与区域命名规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮工作流-首选项与任务编辑数据保存

## 定义

Turbo Workflow 的保存分两层：工作流模板本身保存任务、子任务及其设置；任务编辑数据（task editing data）则用于在另一会话中回退和编辑任务时恢复状态（§14.1.14–§14.1.15 #L58360-#L58428）。

## 保存位置与模板

- **工作流模板**：Save Workflow 保存为 `*.wft`，含当前任务、子任务和设置；2024 R2 文件内部版本为 `"version":"24.2"`（#L58362-#L58376）。
- **写 mesh 时**：`File → Write → Mesh...` 会把当前 workflow 连同 mesh 信息存入 mesh 文件，并把当前会话临时目录中的相关 task editing data 复制到相邻的 workflow 专用文件夹（例如 `my_mesh_file_workflow_files`）；由偏好 `Save task editing data with mesh file` 开关控制（#L58370-#L58372）。
- **写 case 时**：偏好 `Save task editing data with case file` 打开后，task editing data 保存在 case 文件旁对应的 workflow-specific 文件夹；此时 `Saving data for editing tasks` 自动设为 `Write case files`（#L58408）。
- 默认设置随模型而定，用户显式改过的设置值作为 user settings 跨模型保留（#L58378）。

## Saving data for editing tasks 的行为

| 选项 | 编辑 case 相关任务时的行为 | 对回退/更新的影响 |
|---|---|---|
| Write case files（默认） | 在临时文件夹中创建 case 文件；任务完成时保存 case 信息，编辑时取回并恢复任务设置 | 禁用本选项时不创建 case 文件；需要编辑已完成 case 任务时，Fluent 自动按顺序更新先前各任务以生成所需 case 文件。手册建议不再需要编辑 workflow 任务时可禁用 |
| Do not save data | 编辑任务时不保存 case 文件 | 若对某任务执行回退类操作，随后更新该任务会更新所有先前任务（#L58424） |

（#L58408-#L58426）

## 其他工作流首选项

- `File → Preferences... → Turbo Workflow` 访问涡轮工作流首选项（#L58382-#L58384）。
- **Dockable Workflow Editor**（General 类）：启用时，新会话的任务属性可分离到 Workflow Editor，并可 undock 和调整大小；可从默认位置移到 Fluent 界面任意处，用 view 列表的 `Default view` 恢复（#L58392-#L58396）。
- 无论 `Saving data for editing tasks` 选哪种，任务完成时都会保存该任务的 case 信息；编辑已完成任务时，对应已保存 case 信息被取回并恢复任务设置（#L58426）。

## 适用范围与边界

- 本页覆盖 §14.1.14–§14.1.15 的保存/首选项；任务 `Edit`/`Revert and Edit` 的状态语义见 [[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]。
- `Do not save data` 下回退后的更新会重跑先前任务，代价与行为不同；这是手册明确说明的取舍，不应将其当作普通 Edit 的等价替代。

## 相关

- [[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]
- [[Fluent文件IO网格与FluentMeshing限制]]
- [[Fluent涡轮工作流-模型扇区限制与区域命名规则]]
- [[Ansys Fluent User's Guide]]
