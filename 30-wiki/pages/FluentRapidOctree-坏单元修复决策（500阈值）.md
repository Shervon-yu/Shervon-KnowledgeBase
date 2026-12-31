---
type: concept
title: FluentRapidOctree-坏单元修复决策（500阈值）
question: IGR 或多层棱柱生成后出现坏单元，什么时候自动修复、超过 500 个时按什么顺序手工处理？
description: Rapid Octree 在 IGR 或多层棱柱末尾自动修复坏单元，仅当坏单元数少于 500；达到或超过阈值只告警，按调质量度量、删坏单元、降 Expansion Factor、删棱柱定义逐级处理。
aliases: [Rapid Octree 坏单元修复, Rapid Octree 500 坏单元阈值]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.15 Rapid Octree Meshing
    lines: "#L28679-#L28895"
related: ["[[FluentRapidOctree-ImproveGeometryResolution机理与代价]]", "[[FluentRapidOctree-棱柱层细分与多面体过渡规则]]", "[[FluentRapidOctree-层数不同的相邻区过渡处置]]", "[[FluentPrism-多Zone同时生长的层数规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRapidOctree-坏单元修复决策（500阈值）

> 覆盖：《Ansys Fluent User's Guide》§7.15 Rapid Octree Meshing（`#L28679-#L28895`）

## 症状与触发

- 触发环节：IGR 生成末尾、多层棱柱生成末尾都可能附加自动修复步。
- 自动修复只在**坏单元数少于 500**时执行；达到或超过 500 时控制台给出告警，不自动修复。
- 先确认坏单元数量与位置，再按下面分支处理；不要直接把警告当成网格可用。

| 分支条件 | 处置 | 注意 |
|:---|:---|:---|
| 坏单元 < 500 | 让自动修复执行 | 修复后仍须检查网格质量与边界 |
| 坏单元 ≥ 500，先提高质量度量区分度 | 用 `/report/quality-method` 改为 inverse-ortho-quality，再对选定 cell zones 执行 `mesh/modify/auto-node-move` | 质量度量影响坏单元判定与优化目标 |
| 仍有个别极差单元 | 对指定 cell zones 用 `mesh/rapid-octree/delete-poor-quality-cells` 删除 | 相邻共享面会生成 symmetry 型 face zones；**慎用**，可能引起求解出错或发散 |
| 怀疑棱柱生长不稳 | 把 Expansion Factor 设为 1 重跑 Rapid Octree，再手工修复/删除 | 牺牲棱柱层数/过渡以换取质量 |
| 仍无法避免无效或低质量单元 | 删除对应边界 zones 上的棱柱层定义 | 只能在网格生成后用其他工具改进，或用求解模式的网格自适应加密 |

## 停止条件与边界

- 删除坏单元是下策，必须评估相邻 symmetry 面对物理边界与求解的影响。
- 删棱柱定义意味着放弃该处边界层，后续只能靠其他网格工具或求解自适应补；是否可接受由边界层解析需求决定。
- 相关质量方法/面倾斜等指标定义见 [[Fluent网格质量评价指标]]。

## 相关

- [[FluentRapidOctree-ImproveGeometryResolution机理与代价]]
- [[FluentRapidOctree-棱柱层细分与多面体过渡规则]]
- [[FluentRapidOctree-层数不同的相邻区过渡处置]]
- [[FluentPrism-多Zone同时生长的层数规则]]
