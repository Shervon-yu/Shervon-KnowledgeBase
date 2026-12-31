---
type: concept
title: Fluent涡轮拓扑-边界类型与闭合域要求
question: Fluent 涡轮后处理前如何定义 Turbo Topology，Hub、Shroud、Theta Periodic、Theta Min/Max、Inlet、Outlet、Blade 各指什么边界，什么条件下认为拓扑是完整闭合的？
description: §14.10.1：定义涡轮拓扑前须在流体区边界条件中给正确旋转轴；完整拓扑的 inlet、outlet、hub、shroud、periodic、theta min、theta max（若有）应形成闭合域；Blade 壁面不可附在周向边界上，应用 Theta Min/Max 定义。
aliases: [Turbo Topology, 涡轮拓扑, 拓扑边界类型, Hub Shroud Theta Periodic]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.10（整节）
    lines: "#L60376-#L61336"
  - book: Ansys Fluent User's Guide
    section: §14.10.1 Defining the Turbomachinery Topology
    lines: "#L60392-#L60516"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮后处理-涡轮面创建与周期实例化]]", "[[FluentPhase-lag方法-适用用例与官方支持模型]]", "[[Fluent涡轮机械描述-所需信息与TUI命令]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮拓扑-边界类型与闭合域要求

## 定义

涡轮后处理需先定义流动域的涡轮拓扑（Turbo Topology），以建立后续涡轮专用后处理所用的坐标系（§14.10 #L60378、#L60394）。当前实现不再限于每次一排叶片：多排几何可同时定义所有拓扑，并可对单个或全部拓扑执行后处理（#L60396-#L60400）。

**前提**：只有在 fluid zone 的边界条件对话框中指定正确的旋转轴，涡轮 coordinates 才能正确生成（#L60402-#L60404）。

## 定义步骤（§14.10.1 #L60406-#L60458）

1. 在 Turbo Topology 对话框的 Boundaries 下选择边界类型（例如 Hub）。
2. 在 Surfaces 列表选择代表该类型的表面；同类多面可用 Group By→Surface Type 树组织，或用 Filter Text 过滤。
3. 对所有相关边界类型重复。
4. 输入 Turbo Topology Name（或保留默认），点 **Define**；Fluent 提示涡轮后处理功能已激活。
5. 指定定义零角位置的 position vector（原文公式缺失）：该向量应位于计算域外，保证域内角坐标不跳变；用 TUI `display/set/zero-angle-dir` 设置。手册称默认零线为负轴（原文轴名 OCR 缺项）；若默认零线穿过计算域，须自定义零线满足域外要求。
6. 选拓扑→Display 可视化核对；Modify 修改；Delete 删除。

拓扑设置随 case 保存，读回无需重设；但用 boundary condition file 给两个相似 case 设置涡轮拓扑可能无法正确工作，此时需手动设置（#L60448-#L60454）。自 Fluent 2020 R1 起 TUI 位于 `define/turbomodel/turbo-topology`（#L60458）。

## 完整拓扑的闭合域判据

**完整涡轮拓扑中定义为 inlet、outlet、hub、shroud、periodic、theta min、theta max（如可用）的表面应形成一个闭合域**（closed domain）（#L60428-#L60430）。

## 边界类型定义（§14.10.1.1 #L60460-#L60496）

| 边界类型 | 定义 |
|---|---|
| Hub | 构成流动通道下边界的 wall zone(s)，一般朝向机器旋转轴 |
| Shroud | 构成流动通道上边界的 wall zone(s)，远离机器旋转轴 |
| Theta Periodic | 流动通道周向边界上的周期边界 zone(s) |
| Theta Min / Theta Max | 周向边界上最小/最大角（θ）位置处的 wall zones |
| Inlet | 流体进入通道所经的 inlet zone(s) |
| Outlet | 流体离开通道所经的 outlet zone(s) |
| Blade | 定义叶片的 wall zone(s)（若有）；**Blade 不可附属于周向边界**；该情况应改用 Theta Min 与 Theta Max 定义叶片 |

## 可用的涡轮专用变量（§14.10.1.2 #L60498-#L60516）

拓扑定义完成后可在后处理中使用（变量下拉的 `Mesh...` 类）：Meridional Coordinate、Abs Meridional Coordinate、Spanwise Coordinate、Abs (H-C) Spanwise Coordinate、Abs (C-H) Spanwise Coordinate、Pitchwise Coordinate、Abs Pitchwise Coordinate。

## 适用范围与边界

- 本页覆盖拓扑定义/边界类型/变量；涡轮面与周期实例化见 [[Fluent涡轮后处理-涡轮面创建与周期实例化]]。
- 若拓扑定义不闭合、旋转轴错误或 Blade 挂在周向边界上，会破坏涡轮坐标/后处理前提；应按上述判据修正而非仅改显示。
- 原手册零线默认轴名与 position vector 数学符号在 OCR 中缺失，本页不重建其符号。

## 相关

- [[Fluent涡轮后处理-涡轮面创建与周期实例化]]
- [[FluentPhase-lag方法-适用用例与官方支持模型]]
- [[Fluent涡轮机械描述-所需信息与TUI命令]]
- [[Ansys Fluent User's Guide]]
