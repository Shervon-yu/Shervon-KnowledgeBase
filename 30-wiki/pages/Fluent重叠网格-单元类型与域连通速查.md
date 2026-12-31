---
type: concept
title: Fluent重叠网格-单元类型与域连通速查
question: Fluent 重叠网格的 dead/solve/receptor/donor 单元各是什么，donor priority 默认与 grid-priorities、donor-priority-method 选项如何取值？
description: 依据用户指南 §6.7.1–§6.7.3：单元分为 dead（被挖洞不求解）、solve（求解并可为供体）、receptor（从供体插值）、donor（提供插值的 solve 单元）；默认较小单元优先级高，donor-priority-method 可选 size 或 boundary-distance，grid-priorities 整数可强制粗网格为供体。
aliases: [overset cell types, donor priority, grid-priorities, donor-priority-method]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.7.1–§6.7.3
    lines: "#L38462-#L38661"
related: ["[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-设置后处理与文件读写]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent重叠网格-单元类型与域连通速查

## 查询对象与口径

- 对象：§6.7.1–§6.7.3 的单元分类、供体优先级与重叠最小化选项；初始化后由域连通算法给每个单元赋类型（单元信息中的 Overset Cell Type 整数值另见设置后处理页）。

## 键值表

| 项 | 定义/取值 | 说明 |
|:---|:---|:---|
| dead | 被 component 覆盖并从 background 挖掉的单元，不参与求解 | 由 Hole Cutting 标定 |
| solve | 参与求解的单元；被选为供体时成为 donor | 可在不同网格间提供插值 |
| receptor | 从另一网格供体插值获得场值的单元 | 由供体搜索或重叠最小化产生 |
| donor | 为 receptor 提供插值的 solve 单元 | 每个 receptor 至少一个有效 donor |
| donor priority（默认） | size 方法：单元体积越小优先级越高（与体积反比） | 较小网格单元优先作供体 |
| `donor-priority-method` | `size`（默认）或 `boundary-distance` | boundary-distance 与到最近边界的距离成反比；所有边界（含 inlet/outlet）都参与；分辨率均匀相近时可用边界距离 |
| `grid-priorities` | 按 cell zone 给整数优先级；高优先级 zone 不受 donor priority 影响，优先作供体 | 可强制粗网格为供体 |
| `minimize-overlap?` | 布尔（默认启用） | 启用后重叠最小化；禁用则不做该步 |

## 与域连通的关系

- 打洞后只剩 solve；重叠最小化把可被更高优先级 donor 覆盖的 solve 降为 receptor；供体搜索再给 receptor 找 solve donor（`#L38610-#L38661`）。
- 默认较小单元优先，故不同分辨率网格重叠时细网格多为 donor；需要粗网格作供体时用 `grid-priorities`。

## 未定项

- 原文未在此段给出 grid-priorities 的取值范围/默认值，只说明整数优先级语义；TUI 设置语法见 §6.7.8 或原文控制台命令列表。

## 相关

- [[Fluent重叠网格-拓扑约束与域连通性]]
- [[Fluent重叠网格-设置后处理与文件读写]]
- [[Ansys Fluent User's Guide]]
