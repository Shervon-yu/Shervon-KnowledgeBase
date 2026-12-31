---
type: concept
title: FluentScopedPrisms-控件选项与限制速查
question: Scoped Prism 控件的 Scope To、Grow On、Offset Method、文件名、压印命令与唯一性约束是什么？
description: §7.9.4：Scope To 可选 fluid-regions、solid-regions 或 named-regions；Grow On 默认 only-walls；Offset Method 为 uniform、aspect-ratio 或 last-ratio，growth 固定 geometric；同一 face zone 只受一个控件作用；控件存为 *.pzmcontrol。
aliases: [Scoped Prisms控件, Scope To, Grow On only-walls, pzmcontrol]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.4
    lines: "#L26747-#L26809"
related: ["[[FluentPrism-ScopedPrisms与阶梯化规则]]", "[[FluentAutoMesh-体积填充与棱柱选项限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentScopedPrisms-控件选项与限制速查

> 覆盖：《Ansys Fluent User's Guide》§7.9.4（`#L26747-#L26809`）

## 查询对象与口径

Scoped Prism 控件的选项、文件与约束（`#L26747-#L26809`）。

| 项目 | 选项/规则 |
|:--|:--|
| Scope To | fluid-regions、solid-regions、named-regions（名称支持通配符）（`#L26761-#L26763`） |
| Grow On | **only-walls（默认）**、all-zones、solid-fluid-interface、selected-face-zones、selected-labels（按边界名/模式）；内部挡板可两面都长（默认）或单面，用 Color by Normal（Ctrl+Shift+C 再 Ctrl+N）确认单面生长侧（`#L26765-#L26771`） |
| Offset Method | uniform、aspect-ratio、last-ratio（`#L26773`） |
| Growth Method | 固定为 geometric，只需给 growth rate（`#L26773`） |
| 控件复用/唯一性 | 可有多个 scoped prism 控件；但**同一区域内一个 face zone 只能被一个控件作用**（`#L26779`） |
| 文件 | 控件可读写 `*.pzmcontrol`（`#L26791`） |
| 压印控制 | `/mesh/scoped-prisms/set-no-imprint-zones` 指定生成时不压印的边界 zones（`#L26793`） |
| 首层保护 | Keep First Layer Offsets：碰撞修改其余层时保留首层偏移（`#L26799`） |
| 质量改进 | Auto Node Move 配 ICEM CFD quality（`#L26809`）；阶梯化位置打印到控制台（`#L26807`） |

## 未定项与边界

- 本页只列控件级选项；各 Offset Method 的具体数值输入字段与默认值源文此段未逐项给出，以对话框为准。
- 控件定义完后仍在 zone 级生成棱柱，并受 scoped 专属行为限制（`#L26755`）。
