---
type: concept
title: Fluent非共形网格-创建选项与运动传递速查
question: Fluent 非共形界面 one-to-one/many-to-many 的 TUI 选项、配对容差与最小面积百分比默认值、运动传递方式各有哪些？
description: 依据用户指南 §6.6.4：汇总 TUI define/mesh-interfaces 下 naming-option、pairing 容差与最小面积百分比、interface 创建/删除选项，动态网格 transfer-motion-across-interfaces、transfer-displacements、project-nodes 的作用与适用条件。
aliases: [mesh-interface TUI options, transfer-motion-across-interfaces, project-nodes, pairing tolerance]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.6.4
    lines: "#L38100-#L38461"
related: ["[[Fluent非共形网格-创建编辑与运动传递]]", "[[Fluent非共形界面-六种选项与算法]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非共形网格-创建选项与运动传递速查

## 查询对象与口径

- 对象：§6.6.4 的 TUI 选项、自动配对容差/最小面积百分比口径及动态网格运动传递方式。TUI 均为 `define/mesh-interfaces/...` 前缀下命令或选项（`#L38176-#L38240`）。

## 选项速查表

| 选项/命令 | 默认或取值 | 作用/适用 |
|:---|:---|:---|
| `naming-option` | 选择自动命名方式（按 TUI 列表选项） | 决定自动生成界面/额外 zones 的命名规则 |
| `set-default-name-prefix` | 用户设前缀 | 改默认界面名/zone 名前缀 |
| `coupled-interfaces-inherit-bcs?` | 布尔 | 耦合界面是否继承相邻边界 BC |
| `pairing-between-differentcell-zones-only?` | 布尔 | 只在不同 cell zone 间配对 one-to-one |
| `set-one-to-one-pairing-tolerance` | 默认自动：1× 界面边界最大网格长度 | 配对搜索容差；界面面积过大/误配→减小；缺界面/交集面积小→增大 |
| `set-minimum-area-percentage` | 默认 0 | 自动配对后若某面 zone 与配对侧/自身的重叠面积均低于阈值则删该配对；滑移初始无重叠时可防误删 |
| Create / Delete（TUI） | 界面名或列表 | 生成/删除界面及相应额外 zones；不能只删一侧 |
| Periodic BC/Repeats | Edit 对话框 | `Periodic Repeats` 必须手动建；每侧仅一个 zone；Auto Compute Offset 依赖 Fluid 对话框已定义旋转轴/原点 |
| Periodic BC 改 Type/Offset | 关 Auto Compute Offset 后可改 | 两个周期选项不能直接开关，只能删后重建 |
| `transfer-motion-across-interfaces?` | 开/关 | 动态网格跨界面运动传递总开关；默认自动插值 |
| `transfer-displacements` | 逆距离加权 | 适合有间隙/穿透的位移传递；明显切向运动会被错误传递成 mesh dragging |
| `project-nodes` | 投影到主动侧单元面 | 适合明显切向运动；明显间隙/穿透时会致网格无效 |

## 未定项

- 原文部分 TUI 命令的选项拼写/编号因 OCR 截断未完整给出（如老版 sliding interface 的 Scheme 命令、部分 many-to-many 子命令）；查用时以 `#L38176-#L38461` 原文命令表为准，不据本页猜测补全。

## 相关

- [[Fluent非共形网格-创建编辑与运动传递]]
- [[Fluent非共形界面-六种选项与算法]]
- [[Ansys Fluent User's Guide]]
