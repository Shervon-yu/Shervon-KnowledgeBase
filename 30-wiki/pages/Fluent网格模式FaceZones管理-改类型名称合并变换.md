---
type: concept
title: Fluent网格模式FaceZones管理-改类型名称合并变换
question: 网格模式中如何改 zone 名与类型、按什么顺序合并、删除/复制/翻转/定向以及旋转缩放平移对哪些节点生效？
description: 依据 §7.6.13：Change Type 与 Ctrl+Shift+N 改类型/名称/几何；Merge 按字母顺序或 Larger Area；Delete 默认连带删节点；旋转/缩放/平移作用全部节点并可生成副本。
aliases: [Face Zones管理, Change Zone Properties, Merge Zones, zone名长度]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6.13
    lines: "#L24068-#L24100"
related: ["[[Fluent边界区域类型改为Interior的前提]]", "[[Fluent边界分离SeparateFaceZones-六种方法与热键]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格模式FaceZones管理-改类型名称合并变换

> 覆盖：《Ansys Fluent User's Guide》§7.6.13（`#L24068-#L24100`）

## 查询对象与口径

网格模式 face zone 的命名、类型与几何变换操作（`#L24068-#L24100`）。

| 操作 | 规则/选项 |
|:--|:--|
| zone 命名 | 最长 256 字符（`#L24078-#L24080`） |
| 改名/改类型 | Change Type 改边界类型；Ctrl+Shift+N 打开 Change Zone Properties，可快速改名、类型、几何恢复 low/high（`#L24058`、`#L24092`） |
| Merge | 按字母顺序（默认）或 Larger Area 合并（`#L24072`） |
| Delete | 默认连同所属节点一并删除（`#L24074`） |
| Copy | 复制所选区域的节点与面（`#L24076`） |
| Flip Normals | 翻转面的法向（`#L24082`） |
| Orient | 统一定向相邻/相关面法向（`#L24084`） |
| Rotate / Scale / Translate | 作用于**全部节点**，可选生成副本（`#L24086-#L24090`） |

## 未定项与边界

- 旋转/缩放/平移的数值输入框与“全部节点”之外的选择过滤，源文此段未列出；按界面为准。
- Merge/Delete 会改变区域集合；操作前确认仅目标 zone 被选。
- [[Fluent周期边界-AxisPivot定义与Shadow前提]]
- [[Fluent边Zone-方向合并与分离限制]]
