---
type: concept
title: FluentVOF主相与次相定义流程
question: Fluent VOF 的主相与次相如何选择，在界面中如何定义或交换主次相？
description: VOF 主/次相的选择原则与定义步骤（Define User-Defined Phases、Materials 列表、Change 交换），以及初场中主相占据的边界说明。
aliases: ["VOF主相次相", "定义主相", "Fluent VOF相设置"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.3.9
    lines: "#L87502-#L87554"
related: ["[[FluentVOF相设置与表面张力黏附]]", "[[Fluent多相流模型设置流程与体积分数格式]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVOF主相与次相定义流程

> 覆盖：《Ansys Fluent User's Guide》（#L87502-#L87554）。页型：P-02 操作流程页。

## 目标与前提
已启用 VOF 模型并创建所需流体/颗粒材料。

## 有序步骤
先选主相与次相（主相通常为初场充满的计算域流体），再在 Phases 列表逐相定义。

### 主相与次相的选择（§26.3.9，`#L87502`）

一般主/次相可任意指定，但复杂问题应考虑设置方便性：若计划在部分区域打补丁初始体积分数 1，把该相设为次相更方便；若某相为可压缩理想气体，推荐设主相以改善求解稳定性。

### 定义主相与次相（§26.3.9.1–26.3.9.2，`#L87506-#L87554`）

主相步骤：Multiphase Model → Phases 标签 → 从 Phases 列表选相（如 phase-1）→ 在 Phase Setup 组输入 Name（如 water）→ 在 Phase Material 下拉选材料 → 点 Edit... 在 Edit Material 对话框检查并修改物性（**改物性后关闭前须点 Change**）→ 点 Apply。次相步骤相同：选 phase-2 → 输入 Name（如 air）→ 选材料 → 设物性 → Apply。

## 完成判据与注意
需要互换两相角色时用 Change，注意交换后材料与边界体积分数输入随之对应。

## 相关
- [[FluentVOF相设置与表面张力黏附]]
- [[Fluent多相流模型设置流程与体积分数格式]]
- [[Ansys Fluent User's Guide]]
