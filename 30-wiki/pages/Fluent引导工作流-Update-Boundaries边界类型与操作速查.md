---
type: concept
title: Fluent引导工作流-Update-Boundaries边界类型与操作速查
question: Fluent 引导工作流 Update Boundaries 任务提供哪些 Boundary Type 选项，重命名、显示与多选改类型分别如何操作？
description: 用户指南 §4.19：Update Boundaries 任务自动位于生成表面网格前且可多次添加。逐项列出 Boundary Type 的 12 个可选值、重命名的双击/右键 Set Boundary Name、默认只列外部壁面、List All Boundaries、Draw Boundaries 范围、Set Boundary Type 批量改型以及 Update Boundaries 提交。
aliases: [Update Boundaries, Set Boundary Name, Set Boundary Type, List All Boundaries, Draw Boundaries, Boundary Type choices]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.19
    lines: "#L16939-#L16990"
related: ["[[Fluent引导工作流-Manage-Zones区域管理选项速查]]", "[[Fluent引导工作流-Add-Local-Sizing参数速查]]", "[[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]]", "[[Fluent引导工作流-识别构造面的任务流程]]", "[[Fluent引导工作流-创建外流边界的任务流程]]", "[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent水密工作流-边界类型更新与添加流程]]", "[[Fluent引导工作流-区命名模式与类型映射速查]]", "[[Fluent引导工作流-通配符语法速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Update-Boundaries边界类型与操作速查

> 覆盖：《Ansys Fluent User's Guide》§4.19 Updating Boundaries（#L16939-#L16990）

## 查询对象与口径

本页查 Fluent Meshing 引导工作流 **Update Boundaries** 任务的界面键：`Boundary Name` 重命名入口、`Boundary Type` 可选类型、`List All Boundaries`、`Draw Boundaries`、批量 `Set Boundary Type` 与提交按钮。该任务自动属于工作流，位于生成表面网格（generating the surface mesh）之前，并可按需要添加任意多次（《Ansys Fluent User's Guide》§4.19，`#L16941`）。本节只列可选类型名，未给各类型定义或默认类型规则。

## 键值表

| 键 / 控件 | 可选值或操作 | 含义、行为或依据 |
|:--|:--|:--|
| **Filter** 按钮（可选） | 按某一列过滤 | 根据特定列过滤表格内容（`#L16943`）。 |
| **Boundary Name** 重命名（可选） | 双击表格中的名称标签并输入新名；或选中行右键 → `Set Boundary Name`，在菜单中直接给新名 | 两种方式修改边界名称（`#L16945-#L16947`）。 |
| **Boundary Type** 下拉框（可选） | `velocity-inlet` | 速度入口类型选项（`#L16951`）。 |
| 同上 | `pressure-outlet` | 压力出口类型选项（`#L16953`）。 |
| 同上 | `pressure-inlet` | 压力入口类型选项（`#L16957`）。 |
| 同上 | `pressure-far-field` | 压力远场类型选项（`#L16959`）。 |
| 同上 | `mass-flow-inlet` | 质量流量入口类型选项（`#L16961`）。 |
| 同上 | `mass-flow-outlet` | 质量流量出口类型选项（`#L16963`）。 |
| 同上 | `outflow` | 出流类型选项（`#L16965`）。 |
| 同上 | `symmetry` | 对称类型选项（`#L16967`）。 |
| 同上 | `wall` | 壁面类型选项（`#L16969`）。 |
| 同上 | `internal` | 内部类型选项（`#L16971`）。 |
| 同上 | `interface` | 交界面类型选项（`#L16973`）。 |
| 同上 | `overset` | 重叠网格类型选项（`#L16975`）。 |
| **批量改类型** | 表格中多选边界 → 右键 → `Set Boundary Type` → 在菜单中为所选边界指定类型 | 一次为多条边界赋予同一类型（`#L16977`）。 |
| **List All Boundaries** | 勾选/启用后显示更多边界 | 默认表格只列 external wall boundaries；启用后显示额外边界，例如 fluid-fluid internal boundaries（`#L16979`）。 |
| **Draw Boundaries** | `All Zones` / `Inlet Zones` / `Outlet Zones` / `Wall Zones` | 可视化相应范围的边界（`#L16981`）。 |
| **Draw Selections** | 多选边界 → 右键 → `Draw Selections` | 一次可视化多条所选边界（`#L16983`）。 |
| **Update Boundaries** 按钮 | 点击提交 | 对当前边界分配满意后点击，应用本任务更新（`#L16985`）。 |
| **Revert and Edit / Update / Cancel** | 修改或放弃 | 点击 Revert and Edit 修改后点 Update，或点 Cancel 放弃（`#L16987`）。 |
| 后续动作 | 进入工作流下一步 | 所有边界更新完毕后继续下一工作流步骤（`#L16989`）。 |

## 未定项

- **各 Boundary Type 的定义与默认映射**：§4.19 只列出 12 个可选类型名，未在本节解释各物理含义或默认类型如何分配；按名称自动映射规则见 [[Fluent引导工作流-区命名模式与类型映射速查]]，本页不重复推断（`#L16951-#L16975`）。
- **默认表格内容之外是否还有更多隐藏边界**：原文只说默认只列 external wall boundaries，启用 List All Boundaries 可见 additional boundaries（如 fluid-fluid internal）（`#L16979`）；未给出完整清单。
- **Filter 的列值和排序规则**：只说按某列过滤，未列出可过滤列或默认排序列（`#L16943`）。
- **Rename 的名称校验**：未说明重名、非法字符或长度限制；不要套用 Manage Zones 的重名数字后缀规则（该规则见 §4.28）。

## 适用范围与边界

- 本页只适用于 §4.19 的 **Update Boundaries** 任务；类型列表限于 `#L16951-#L16975` 的 12 项，不改写为求解器所有边界类型全集。
- 任务自动位于生成表面网格之前，可按需重复添加多次（`#L16941`）；其“可多次添加”的任务归类另见 [[Fluent引导工作流-可重复添加的任务]]。
- 本节没有命名 Figure 图号（仅 `整页图-p469_n`–`p471_n` 等界面截图），故不引图（`#L16939-#L16990`）。
- 本章相邻的 Manage Zones（§4.28）用于生成体网格后的 cell/face zone 重命名、前缀、合并，与本节 Boundary Name/Type 更新是不同阶段的任务（`#L16941`；对照 [[Fluent引导工作流-Manage-Zones区域管理选项速查]]）。

## 相关

- [[Fluent引导工作流-Manage-Zones区域管理选项速查]]：体网格生成后的 cell/face zone 管理键（§4.28）。
- [[Fluent引导工作流-Add-Local-Sizing参数速查]]：生成表面网格前的局部尺寸控制（§4.15）。
- [[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]]：边界更新前处理区域泄漏的流程（§4.12）。
- [[Fluent引导工作流-识别构造面的任务流程]]：构造面识别任务（§4.7）。
- [[Fluent引导工作流-创建外流边界的任务流程]]：外流边界创建任务（§4.5）。
- [[Fluent引导工作流-可重复添加的任务]]：可多次添加的四类工作流任务（§2.3）。
- [[Fluent水密工作流-边界类型更新与添加流程]]：水密几何工作流中的边界类型更新流程。
- [[Fluent引导工作流-区命名模式与类型映射速查]]：边界名模式到类型的自动映射表。
- [[Fluent引导工作流-通配符语法速查]]：列表筛选通配符语法。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
