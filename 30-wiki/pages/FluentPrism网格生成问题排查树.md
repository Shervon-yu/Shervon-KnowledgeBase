---
type: concept
title: FluentPrism网格生成问题排查树
question: 棱柱生成出现法向告警、重划失败、节点数异常、负体积/左手面/高偏斜、长得太远或层高跳变时，各按什么分支排除？
description: 依据 §7.9.5：按症状分支—法向不一致由系统重定向；重划失败查自由节点并补网格；节点数异常多为长入已有单元或方向反；负体积/左手面/高偏斜自动停止，按首层高度、正交设置等逐项放宽；长得太远违反层高与四面体体积关系；层高跳变可三角化邻区。
aliases: [Prism Meshing Problems, 棱柱生成失败, 棱柱负体积, 棱柱重划失败排查]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.5
    lines: "#L26817-#L26898"
related: ["[[FluentPrism-ZoneBasedPrisms生成流程]]", "[[FluentPrism-保持正交性的参数与风险]]", "[[FluentPrism-相邻Zone作为棱柱侧面的判据]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPrism网格生成问题排查树

> 覆盖：《Ansys Fluent User's Guide》§7.9.5（`#L26817-#L26898`）

## 症状入口

棱柱生成最常见的六类问题：方向、重划失败、节点过多/过少或未知面组合、负体积/左手面/高偏斜、长得太远、层边缘棱柱高度大跳变（`#L26821-#L26833`）。

## 分支表

| 症状 | 先查原因 | 处置/停止条件 |
|:--|:--|:--|
| 提示边界面朝向不一致并被重定向 | 生长边界 faces 法向不统一（`#L26839`） | 读告警；用 Color by Normal 核对并在 Direction 页 Orient Normals 重定向后再生成 |
| 重划失败/邻区被忽略 | 邻区与生长区接触处节点重复或存在自由节点，mesher 不知两区相连（`#L26841-#L26843`） | 生成前用 Merge Boundary Nodes → **Count Free Nodes** 检查；Display Grid → Faces → Free 显示自由节点；先消除自由节点（`#L26847-#L26851`） |
| 节点过多/过少或 unknown face combinations | 棱柱长进已有单元：已从这些 zones 长过，或方向相反长进另一侧单元（`#L26853-#L26857`） | 确认是否重复生长；反向则重定向法向到空白体侧后再生长 |
| 检测到负体积、左手面或高偏斜（自动停止） | 首层过高（大于原表面最小边长）、增长过快、总高度过大（`#L26861-#L26865`） | 先比 First Height 与 Edge Size 结果；首层合理仍失败时：降 First Height/Slope/Rate/Exponent 并增层数；Orthogonal Layers 改回 0；把 Max Angle Change 重置为默认（`#L26869-#L26875`）；重新开启 edge swapping 与 normal/offset/edge smoothing；最小高度法改回 uniform；Improve 的 Layers 至少等于所生长层数；多区同时生长改 zone-specific 对小首高/小增长率（`#L26877-#L26883`） |
| 长得太远 | 层数使四面体体积远大于局部增长率对应体积，过渡到近等边四面体不协调（`#L26885-#L26889`） | 核对参数使四面体体积约为局部增长率对应的体积；仍不满足则减少层数/首高并另行延长域 |
| 层边缘高度大跳变 | 用相邻四边形面作侧面，其节点间距与层高差异很大（`#L26891-#L26893`） | 用 `/boundary/remesh/triangulate` 把相邻四边 face zones 换成三角面后重建；因外层节点投影到邻区并丢弃原节点，可消除跳变（`#L26895-#L26897`） |

## 停止与边界

- 负体积/左手面/高偏斜由系统自动停止；左手面可用 Display Grid → Faces → Left Handed 查看（`#L26861-#L26863`）。
- 默认 Max Angle Change 的文本冲突（§7.9.3.1.6 写 60°、§7.9.5 写 70°）见 [[FluentPrism-保持正交性的参数与风险]]；以所用版本界面为准。
- 层数与层高问题属于参数/几何适配；若网格文件来自旧版本先 `/mesh/prism/reset-parameters`。
- [[FluentPrism-碰撞收缩与GapFactor规则]]
- [[FluentPrism-ZoneBasedPrisms生成流程]]
