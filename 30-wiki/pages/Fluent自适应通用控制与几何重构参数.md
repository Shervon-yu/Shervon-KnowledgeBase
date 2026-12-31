---
type: concept
title: Fluent自适应通用控制与几何重构参数
question: Fluent 的 General Adaption Controls 对话框里各控制项的含义、默认值、限制和几何重构设置分别是什么？
description: §38.2 General Adaption Controls：Reconstruct Geometry 选 PUMA（多面体默认，含 2.5D PUMA）或 hanging nodes；设 Adaption Interval、Min/Max Cell Count、网格质量限值、Reference Values 与 Scaling、Manage Registers，以及标记单元显示控制。
aliases: [General Adaption Controls, Fluent自适应通用控制, Reconstruct Geometry adaption, Prismatic Split Ratio]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §38.2 General Adaption Controls
    lines: "#L109121-#L109181"
related: ["[[Fluent网格细化与粗化设置流程]]", "[[Fluent悬挂节点法几何自适应流程]]", "[[Fluent网格自适应实例]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自适应通用控制与几何重构参数

> 覆盖：《Ansys Fluent User's Guide》§38.2 中 General Adaption Controls 段（#L109121-#L109181）。页型：P-04 查表页。

## 查询对象与口径

General Adaption Controls 对话框（Figure 38.5，界面截图不引）中的设置 **应用到所有自适应准则**（manual 与 automatic 相同）（《Ansys Fluent User's Guide》#L109121）。

## 键值表

| 控制项 / 键 | 含义 | 默认值 | 限制 / 备注 | 行号 |
|:---|:---|:---|:---|:---|
| Maximum Refinement Level | 自适应劈分单元所用的细化级数；本质是防止 Fluent 无限细化 | **2**（多数问题良好起点）；**0**=不限制级数 | 设太大很快导致单元数非常多 | #L109129 |
| Maximum Cell Count | 网格总单元数的近似上限；Fluent 用它决定何时停止标记细化 | **0**=不限制单元数 | **仅 PUMA 自适应方法可用** | #L109131 |
| Minimum Edge Length | 限制 Fluent 考虑细化的单元尺寸：即使被标记，3D 单元体积 < 该字段³ 或 2D 单元面积 < 该字段² 则不细化 | **0**=不限制被细化单元尺寸 | — | #L109133 |
| Additional Refinement Layers（Show Advanced Controls 下） | 瞬态算例自动自适应可被细化的附加层数；新标记单元仍受 Maximum Refinement Level 与 Minimum Edge Length 限制 | 原文未给默认数值 | 仅瞬态自动自适应；在 General Adaption Controls 设置时为全局；可按单个自动准则用 `mesh/adapt/manage-criteria/edit` 定制；效果见 Figure 38.6（1、2、3 层，图不引） | #L109137-#L109145 |
| Prismatic Split Ratio | 启用 Prismatic Adaption 后，控制单元相对定义方向的边界 zone 的劈裂位置 | **0.5**（两等份） | 劈裂比 = 从基面到劈裂点的边高度 / 原边高度（原文分式） | #L109147-#L109149 |
| Minimum Cell Orthogonal Quality | 希望 Fluent 在自适应生成单元中尽量保持的最小单元正交质量 | 原文未给默认数值 | **不保证**达到（否则会拖慢求解）；正交质量越接近 0 越差、越接近 1 越好（Mesh Quality，p.1146）；**2D 或悬挂节点法不可用** | #L109151-#L109155 |
| Zones | 多 cell zone 时把自适应限制到选定 zone | 默认对所有 cell zone 执行 | 可排除已足够细的 zone（如无需变化的细网格区） | #L109157 |
| Reconstruct Geometry（PUMA） | 针对带曲面/尖角壁面的粗网格，用基于几何的自适应把新节点投影到辅助几何定义以恢复更细壁面形状 | 未启用 | 需先在 Managing Auxiliary Geometry Definitions（p.1791）定义一个或多个辅助几何；在 Show Advanced Controls 下启用；点 Manage... 打开 Manage Geometry-Based Adaption 对话框 | #L109159-#L109169 |
| Manage Geometry-Based Adaption | 选 Wall Zone 与 Auxiliary Geometry Definition→**Add**；配对列入 Geometry-Based Adaption Zones | — | 添加前须确保壁面 zone 已有节点已贴合该辅助几何；选中 Wall Zone 可改选辅助几何后 Edit，或选列表项 Delete；一个 zone 不能配多个几何定义，一个几何定义可配多个 zone；设完 Close | #L109171 |
| 位移传播 exponent（TUI） | 默认只移动贴合几何的壁面表面节点；用 TUI 编辑相应 geometry-based adaption zone 并给正非零 exponent，使边界位移按程度作用到邻接棱柱边界层 | 默认不传播（0 禁用；推荐起始 **0.01**） | 越低传播越远离表面；0 完全禁用传播；按需调整 | #L109173 |

## 例外 / 未定项

- Additional Refinement Layers 与 Minimum Cell Orthogonal Quality 的默认数值原文未给（#L109137、#L109151）。
- 原文 Figure 38.6/38.7 为示例或界面截图，不引（#L109141、#L109169）。
- 悬挂节点法的几何自适应不在本页（改由 §38.4 对话框），见 [[Fluent悬挂节点法几何自适应流程]]（#L109179）。

## 相关

- [[Fluent网格细化与粗化设置流程]]
- [[Fluent悬挂节点法几何自适应流程]]
- [[Fluent网格自适应实例]]
- [[Ansys Fluent User's Guide]]
