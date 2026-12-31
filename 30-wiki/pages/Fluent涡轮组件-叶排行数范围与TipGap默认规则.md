---
type: concept
title: Fluent涡轮组件-叶排行数范围与TipGap默认规则
question: Fluent 的 Describe Component 任务允许每个轴流或径流部件有多少行，每行哪些属性必须给出，Tip Gap 默认如何取值？
description: §14.1.1：轴流/径流压气机或涡轮部件允许 1–99 行，旋转轴为 X/Y/Z；每行给名称、静止/旋转类型、叶片扇区数与 Tip Gap；Tip Gap 对转子默认 Yes、对定子默认 No，定子取 Yes 时称 hub gap。
aliases: [Describe Component, Tip Gap, 叶尖间隙, 涡轮组件描述]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.1（整节）
    lines: "#L57775-#L58431"
  - book: Ansys Fluent User's Guide
    section: §14.1.1 Describing the Components of the Turbo Machine
    lines: "#L57862-#L57931"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]", "[[Fluent涡轮工作流-模型扇区限制与区域命名规则]]", "[[FluentGTI节距变化模型-PS-NPS-MP适用范围]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮组件-叶排行数范围与TipGap默认规则

## 定义

`Describe Component` 是 Turbo Workflow 的首个任务，用于描述涡轮机械系统中的一个部件；一个系统可包含一个或多个部件，每个部件有独立的行数、各行类型与叶片数等信息（§14.1.1 #L57862-#L57872）。

## 参数与默认值

| 项目 | 规则/取值 | 原文依据 |
|---|---|---|
| 部件类型 | Axial Compressor/Axial Turbine 或 Radial Compressor/Radial Turbine | #L57868-#L57874 |
| 行数 | 每个部件 1–99 行 | #L57872、#L57878 |
| 旋转轴 | X、Y 或 Z 轴 | #L57872、#L57878 |
| 行属性 | Name（默认或自定）、Type（stationary 或 rotating）、`# Sectors`（每行叶片数）、`Tip Gap?` | #L57884-#L57890 |
| Tip Gap? 默认 | 转子行 **Yes**，定子行 **No**；定子取 Yes 时该间隙称为 **hub gap** | #L57892-#L57894 |

## 判据与操作规则

- `Tip Gap? = Yes` 表示允许叶片与 hub/shroud 之间存在间隙；此处常放置非共形网格界面，识别为 Yes 可自动生成非共形界面（#L57892）。
- 表格只读单元格（如 Name）显示为灰色；可通过右键菜单多选编辑，执行 Draw Selections、Insert Row Above/Below、Delete Row、Set Name、Set Type、Set # Blades、Set Tip Gap? 等（#L57898-#L57911）。
- 在某行上方或下方插入行时，新行复制当前行的属性与设置（#L57911）。
- 完成后点击 **Describe Component**；需调整时点 **Edit**，改后 **Update**，或 **Cancel** 取消（#L57915-#L57917）。

## 适用范围与边界

- 本页只覆盖组件类型、行属性、行数范围与 Tip Gap 默认值；叶排范围的连续集合规则见 §14.1.2（#L57933-#L57951），CFD 模型扇区数见 [[Fluent涡轮工作流-模型扇区限制与区域命名规则]]。
- 原文说明 Turbomachinery Description 的旋转轴为 X/Y/Z；径向部件虽然几何为径向流，但描述规则与轴流部件相同（#L57874-#L57878）。
- 多行示意图 Figure 14.1 为整页截图，本页不引用图片。

## 相关

- [[Fluent涡轮机械引导式工作流-任务链与状态编辑规则]]
- [[Fluent涡轮工作流-模型扇区限制与区域命名规则]]
- [[FluentGTI节距变化模型-PS-NPS-MP适用范围]]
- [[Ansys Fluent User's Guide]]
