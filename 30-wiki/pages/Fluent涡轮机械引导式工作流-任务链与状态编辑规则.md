---
type: concept
title: Fluent涡轮机械引导式工作流-任务链与状态编辑规则
question: Fluent 的 Turbo Workflow 如何启用，其任务链与 Edit/Update、Revert and Edit、Cancel 的状态规则是什么？
description: §14.1：Turbo Workflow 由 Domain→Turbomachinery→Turbo Workflow 启用，任务链覆盖部件描述至报告监视器；Edit 后 Update 使下游任务过期，Revert and Edit 针对带选择列表的任务，Cancel 对两类任务的状态影响不同。
aliases: [Turbo Workflow, 涡轮机械引导式工作流, Turbomachinery Workflow]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.1（整节）
    lines: "#L57775-#L58431"
  - book: Ansys Fluent User's Guide
    section: §14.1 任务链与菜单
    lines: "#L57775-#L57826"
  - book: Ansys Fluent User's Guide
    section: §14.1.13–§14.1.14 任务编辑与保存
    lines: "#L58350-#L58378"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮组件-叶排行数范围与TipGap默认规则]]", "[[Fluent涡轮工作流-进口出口边界组合与区域合并默认]]", "[[Fluent涡轮工作流-首选项与任务编辑数据保存]]", "[[Fluent冻结阵风建模-转子尾迹与定子势场施加流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮机械引导式工作流-任务链与状态编辑规则

## 定义

Turbo Workflow 是 Fluent 中面向涡轮机械的引导式任务链，用于定义并改进涡轮机械仿真的设置与求解（§14.1 #L57775-#L57791）。在 Ribbon 的 **Domain → Turbomachinery → Turbo Workflow → Enable Workflow** 启用后，Workflow 标签页出现在 Outline View 旁。

## 任务链与流程

1. **启用/显示菜单**（#L57818-#L57826）：`Enable Workflow` 在 Workflow 标签页显示流程；`Hide Workflow` 从界面隐藏；`Show Workflow` 重新显示；`Disable Workflow` 移除 Workflow 标签页及相关信息，但保留已在 Fluent 中完成的设置，并弹窗确认。
2. **工作流任务**（#L57795-#L57812）：`Describe Component` → `Define Blade Row Scope` → `Import Mesh` → `Associate Mesh` → `Map Regions` → `Create CFD Model` → `Define Turbo Physics` → `Define Turbo Regions and Zones` → `Define Turbo Topology` → `Define Turbo Surfaces` → `Create Report Definitions and Monitors`。完成后可在 Outline View 复核，再计算与分析。
3. **分任务入口**：组件描述见 §14.1.1；叶排范围见 §14.1.2；网格导入/关联/区域映射见 §14.1.3–§14.1.5；模型创建见 §14.1.6；物理、区域分区、拓扑与表面见 §14.1.7–§14.1.10；报告监视器见 §14.1.11。
4. **保存/加载**（#L58360-#L58378）：Save Workflow 保存为自定义模板；Load Workflow 加载；可删除任务或 Reset Workflow。写入 mesh 时当前 workflow 一并保存到 mesh 文件，并把任务编辑数据复制到同名 workflow 专用文件夹（详见 [[Fluent涡轮工作流-首选项与任务编辑数据保存]]）。工作流模板扩展名为 `*.wft`，2024 R2 内部版本标为 `"version":"24.2"`。

## 编辑状态规则（§14.1.13 #L58350-#L58356）

| 操作 | 控件状态/前置 | Update 后 | Cancel 后 |
|---|---|---|---|
| Edit | 已完成且 up-to-date 的任务控件禁用，点 Edit 或树右键启用 | 当前任务应用新值并恢复 up-to-date；所有原本 up-to-date 的下游任务变为 out-of-date，须逐个手动更新 | 丢弃改动，当前任务仍 up-to-date |
| Revert and Edit | 用于含 zone 或 label 选择列表的任务；回退到任务前一状态 | 应用新值；当前任务及下游保持 out-of-date，待手动更新 | 丢弃改动但不恢复状态；当前及下游任务仍为 out-of-date |

- 单位字段：从已完成流程返回前面步骤更改单位并更新后，后续任务数值会按新单位自动换算（#L58356）。
- TUI 入口：涡轮工作流命令位于 `turbo-workflow/`（#L58346-#L58348）。

## 适用范围与边界

- workflow 默认设置是 model-based，应用到新模型时会随模型变化；显式更改的设置值作为 user settings 跨模型保留（#L58378）。
- 带选择列表的任务必须用 Revert and Edit，不要用普通 Edit；否则可能无法正确恢复列表状态（#L58354）。
- 下游任务更新需人工逐个执行，Cancel 在 Revert and Edit 路径下不会使当前任务回到 up-to-date。
- 工作流各任务的具体参数、默认值与边界见本批相关页面：[[Fluent涡轮组件-叶排行数范围与TipGap默认规则]]、[[Fluent涡轮工作流-模型扇区限制与区域命名规则]]、[[Fluent涡轮工作流-进口出口边界组合与区域合并默认]]。

## 相关

- [[Fluent涡轮组件-叶排行数范围与TipGap默认规则]]
- [[Fluent涡轮工作流-进口出口边界组合与区域合并默认]]
- [[Fluent涡轮工作流-首选项与任务编辑数据保存]]
- [[Fluent涡轮机械描述-所需信息与TUI命令]]
- [[Ansys Fluent User's Guide]]
