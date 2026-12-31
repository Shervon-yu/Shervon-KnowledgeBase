---
type: concept
title: FluentCutCell-网格生成与边界恢复流程
question: 用 CutCell 从几何生成体网格并恢复边界的标准步骤是什么？
description: CutCell 从对象与尺寸函数出发，经包围盒均匀网格、自适应细化、几何投影、单元分解与 zone 分离，最后按相邻 cell zone 恢复边界。
aliases: [CutCell 生成步骤, CutCell 边界恢复]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.14 CutCell Meshing
    lines: "#L27953-#L28039"
related: ["[[FluentCutCell-基尺寸公式与网格细化]]", "[[FluentCutCell-零厚度壁面的恢复规则]]", "[[FluentCutCell-重叠表面的恢复与优先级规则]]", "[[FluentCutCell-默认棱柱控制参数速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCutCell-网格生成与边界恢复流程

> 覆盖：《Ansys Fluent User's Guide》§7.14 CutCell Meshing（`#L27953-#L28039`）

## 前提

- 已定义对象（objects）；需要按体积区域分区时定义材料点（material points）；准备好尺寸函数。
- 需要捕捉已知薄边特征时，记下其边 zone 名称，供命令 `set-thin-cut-edge-zones` 使用。

## 操作流程

1. **定起始尺度**：按 [[FluentCutCell-基尺寸公式与网格细化]] 由最小尺寸函数定基尺寸，受最大尺寸约束。
2. **建初始均匀网格**：在几何包围盒内生成均匀笛卡尔网格；初始单元数超限时用 `/mesh/cutcell/set/maxinitial-cells` 放宽。
3. **自适应细化**：把尺寸函数值并入八叉树尺寸函数，对网格自适应细化。
4. **标记并投影**：标记被几何穿过的单元，只对这些标记单元的节点按角点→边→面（corner→edge→face）的优先级投影到几何。
5. **识别并恢复特征**：找出被几何穿过的网格边，确定要保留或恢复的边并构面，再用多种模板分解单元。尖角处可能捕捉失败（例如翅片尾缘、车轮与地面交接）；用 `/mesh/cutcell/set-thin-cut-edge-zones` 指定捕捉失败的边，再重新生成，交给该命令的边会被强制捕捉并按需恢复。
6. **分离 cell zones**：按对象与材料点把单元分离到不同 cell zones；跨对象边界的单元会进一步分解，被多个对象同时包含的单元归最高优先级对象。
7. **处理死区与固体区**：默认自动删除 dead zones；solid zones 是否保留由 `auto-delete-solid-zones?` 控制（默认不自动删除，即保留）。
8. **恢复边界**：不同 cell zone 相邻单元的面成为边界；同一 cell zone 内包住内部 baffle 的近平行面恢复为 baffle。每个 cell zone 闭合，边界 zone 类型按底层几何设定，底层为 internal（baffle）的恢复面赋 wall 类型。

## 完成判据

- cell zones 已按对象/材料点分离，边界 zones 恢复；检查死区与固体区是否符合预期。
- 零厚度 baffle 与重叠面的特殊规则分别见 [[FluentCutCell-零厚度壁面的恢复规则]]、[[FluentCutCell-重叠表面的恢复与优先级规则]]。
- 表面网格完成后自动设置的棱柱默认值与限制见 [[FluentCutCell-默认棱柱控制参数速查]]。

## 相关

- [[FluentCutCell-基尺寸公式与网格细化]]
- [[FluentCutCell-零厚度壁面的恢复规则]]
- [[FluentCutCell-重叠表面的恢复与优先级规则]]
- [[FluentCutCell-默认棱柱控制参数速查]]
