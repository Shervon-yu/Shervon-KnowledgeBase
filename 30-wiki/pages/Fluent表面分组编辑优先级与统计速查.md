---
type: concept
title: Fluent表面分组编辑优先级与统计速查
question: Fluent 表面如何分组/取消分组、编辑重命名、设渲染优先级、删除，以及 Surface Statistics 的 Points/0D/1D/2D Facets 各是什么含义？
description: §39.1.13：Groups 把多个表面分组（≥2 个，组名默认取首表面名）；支持 Rename、Edit、Delete 与显示优先级调整（解决 z-fighting 的 Priority 设置）、显示文字/线型；Deleting 不可撤销；Statistics 给出 Points、0D/1D/2D Facets 数，多表面统计为求和；从 case 读入的网格先显示后才可用。
aliases: [Grouping Surfaces, Surface Statistics, Rendering Priority, z-fighting, Fluent表面管理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1.13
    lines: "#L110625-#L110726"
related: ["[[Fluent数据表面类型总览与创建入口速查]]", "[[Fluent区域分区与压印表面创建流程]]", "[[Fluent点结构点与线耙表面创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表面分组编辑优先级与统计速查

> 覆盖：《Ansys Fluent User's Guide》§39.1.13（#L110625-#L110726，含 §39.1.13.1–§39.1.13.5）。页型：P-04 查表页。

## 查询对象与入口

- 建好多个表面后可编辑、重命名、删除、分组并获取组成信息；分组用于**一次对多个表面做后处理**（如把多个壁面分组后画一张壁温云图），要分别后处理时再取消分组（#L110627）。
- 入口：Outline View 的 **Results → Surfaces** 分支；或 Surfaces 对话框（p.5663）：`Domain → Surface → Manage...`；也可从各表面创建对话框的 **Manage...** 或双击 Outline View 的 Surfaces 分支打开（#L110629-#L110645）。

## 功能速查

| 功能 | 操作 | 关键细节 / 限制 | 行号 |
|:---|:---|:---|:---|
| 分组 Group | 在 Surfaces 列表选要分组的表面→Name 字段输组名（或用默认名：所选第一个表面的名字）→点 **Group** | 所选表面从列表消失，组名加入；**选中至少 2 个表面才出现 Group 按钮**；选第二个时 Rename 变为 Group | #L110661-#L110667 |
| 取消分组 UnGroup | 选表面组→点 **UnGroup** | 组名消失，组内原表面名重新出现；可恢复逐个后处理 | #L110669 |
| 编辑表面 | 双击 Outline View 的 surface，或右键→**Edit...** | 打开相应表面对话框，可改设置并重命名 | #L110671-#L110673 |
| 重命名 Rename | Surfaces 对话框列表选表面→Name 输新名→**Rename** | 新名替换旧名，其他不变；多选时无 Rename 按钮（只显示 Group）；名称须字母开头，否则拒绝 | #L110677-#L110683 |
| 渲染优先级 Rendering Priority | 选一个或多个表面→在 **Rendering Priority** 下拉选优先级 | 选完立即保存。用于重合表面显示的 z-fighting（depth buffer/plane fighting）：棋盘效应、缺像素等；**mesh 对象优先级低于所有其他图形对象**。**不应用**于全局网格显示（mesh display 工具栏按钮；也用于读 case 时启用 Display Mesh After Reading 的默认网格显示） | #L110687-#L110709 |
| 删除 Delete | Surfaces 列表选表面→**Delete** | **不可逆**；要恢复只能用表面创建对话框重建 | #L110711-#L110713 |

## Surface Statistics 字段含义（#L110715-#L110725）

| 统计量 | 定义（原文口径） |
|:---|:---|
| **Points** | 表面中的节点（nodes）总数 |
| **0D Facets** | 表面中孤立的节点数（无连通性的节点，如 point surfaces 或 rake 中的节点） |
| **1D Facets** | 2D 问题中表面里的线性面（linear faces，由两个相连节点组成）数 |
| **2D Facets** | 3D 问题中表面里的 2D 面（三角形或四边形）数 |

- 3D 问题中的 **interior zone surface 由 2D facets 构成**；类似地 2D 问题中的 interior zone surface 由 1D facets 构成（#L110717-#L110721）。
- 统计对 Surfaces 列表中**所选表面**列出；选多个表面时，每个量显示**所有选中的表面之和**（#L110723）。
- 若要检查**从 case 文件读入**的表面的这些统计量，须**先显示该表面**（#L110725）。

## 例外 / 未定项

- 原文 Figure 39.24（Surfaces 对话框）、Figure 39.25（z-fighting 示例）均为界面截图/示意，不引（#L110637-#L110643、#L110691）。
- Rendering Priority 下拉的具体可选值原文未列出（OCR 未给），不补。
- 全局网格显示不适用渲染优先级的原因，原文未解释（#L110703-#L110709 仅 Note 说明范围）。

## 相关

- [[Fluent数据表面类型总览与创建入口速查]]
- [[Fluent区域分区与压印表面创建流程]]
- [[Fluent点结构点与线耙表面创建流程]]
- [[Ansys Fluent User's Guide]]
