---
type: concept
title: Fluent水密工作流-边界类型更新与添加流程
question: Fluent 水密几何工作流中 Update Boundaries 与 Add Boundary Type 两个任务如何按顺序修改、新增或合并边界类型？
description: 依据 Fluent 2024 R2 用户指南 §3.17 与 §3.19，列出 Update Boundaries 的选择、改名、改类型、批量设置与显示步骤，以及 Add Boundary Type 的新增/合并步骤，并标注类型清单与易错点。
aliases: [Update Boundaries watertight, Add Boundary Type, 水密工作流边界类型更新, 边界类型添加]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.17
    lines: "#L13890-#L13973"
  - book: Ansys Fluent User's Guide
    section: §3.19
    lines: "#L14036-#L14077"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-边界名称自动类型映射速查]]", "[[Fluent水密工作流-体网格生成与改进流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-边界类型更新与添加流程

> 覆盖：《Ansys Fluent User's Guide》§3.17 Updating Boundaries（#L13890-#L13973）、§3.19 Adding Boundary Types（#L14036-#L14077）

## 目标与前提

目标：更新已有边界的名称/类型，或在已有面上新增边界对象并把多个 zones 合并到一个新边界（#L13892、#L14038）。两个任务都可按需多次加入工作流（#L13892、#L14038）。

前提：Update Boundaries 涉及按各类边界命名约定进行 zone 分配（#L13896）；如任务插入在 Extrude Volume Mesh 或 Transform Volume Mesh 之后，必须手动保证内部边界不赋到外部 zones、外部边界不赋到内部 zones（#L13952）。Add Boundary Type 只能在已有可用 zones 上创建新边界对象（#L14066）。

## 有序步骤 A：Update Boundaries

| 步骤 | 操作 | 说明 / 分支 |
|:---:|:---|:---|
| 1 | 选 Selection Type | 按 label 或按 zone（#L13898） |
| 2 | （可选）Filter 表 | 按某一列筛出目标边界（#L13900） |
| 3 | （可选）改名 | 双击 Boundary Name 输入新名；或选中后右键 Set Boundary Name（#L13902-#L13904） |
| 4 | （可选）改 Boundary Type | 选中某类型后用对应下拉菜单；多选同改时右键 Set Boundary Type（#L13906-#L13948） |
| 5 | （可选）显示全部边界 | 默认表只列 external wall；勾 List All Boundaries 显示 fluid-fluid internal 等额外边界（#L13954） |
| 6 | 提交 | 点 Update Boundaries；需要改动时点 Revert and Edit 后 Update，或 Cancel（#L13960-#L13962） |
| 7 | 显示检查并继续 | 多选右键 Draw Selections 一次显示多个边界；Draw Boundaries 显示全部或仅 wall；完成后进入下一任务（#L13964-#L13968） |

可用 Boundary Type（#L13906-#L13946）：velocity-inlet、pressure-outlet、pressure-inlet、pressure-far-field、mass-flow-inlet、mass-flow-outlet、outflow、symmetry、wall、internal、interface、overset、outlet-vent、intake-fan、inlet-vent、exhaust-fan、fan、porous-jump、radiator。

注意：切换 List All Boundaries 会丢弃你最近在表中做过的更改（#L13958）。如果此任务位于 Extrude/Transform Volume Mesh 之后，内外边界归属必须复查（#L13952）。

## 有序步骤 B：Add Boundary Type

| 步骤 | 操作 | 说明 |
|:---:|:---|:---|
| 1 | 填写 Name | 默认名随 Boundary Type 变化（#L14040） |
| 2 | 选 Boundary Type | 可选：velocity-inlet、pressure-outlet、pressure-inlet、pressure-far-field、mass-flow-inlet、mass-flow-outlet、outflow、symmetry、wall、internal（#L14042-#L14064） |
| 3 | 从列表选可用 zone | 可用 Filter Text/通配符过滤；列表项为要在其上建立边界的面 zone（#L14066-#L14068） |
| 4 | 设置 Merge the zones? | 默认合并所选 zones；不需要合并时关闭（#L14070） |
| 5 | 提交并继续 | 点 Add Boundary Type，新边界出现在工作流树；可 Revert and Edit 后 Update（#L14072-#L14076） |

## 完成判据与注意

- 成功判据：Update Boundaries 后表的类型/名称更新并在 Draw Boundaries 中可见；Add Boundary Type 后新 boundary 出现在工作流树中（#L13960-#L13966、#L14072）。
- 本任务只改变水密工作流内的边界名称/类型/对象集合，不会自动修改 CAD 几何；如需改变类型清单之外的自动映射，请对照 [[Fluent水密工作流-边界名称自动类型映射速查]]。
- 新增边界类型清单比 Update Boundaries 少（不含 interface、overset、vent、fan、porous-jump、radiator 等），新增时只能从 §3.19 的 10 种中选择（#L14042-#L14064）。

## 相关

- [[Fluent水密工作流-边界名称自动类型映射速查]]：表面网格阶段按命名自动赋类型。
- [[Fluent水密工作流-体网格生成与改进流程]]：生成体网格 / Improve Volume Mesh 的上游任务。
- [[Fluent水密工作流-任务限制速查]]：任务间先后与限制。
