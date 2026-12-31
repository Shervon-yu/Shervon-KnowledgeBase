---
type: concept
title: Fluent重叠网格-设置后处理与连通性速查
question: 重叠网格后处理的 Overset Cell Type 整数值、显示/标记命令、Overset Donor/Receptor Count 含义与积分误差口径是什么？
description: 依据 §6.7.8–§6.7.10：Overset Cell Type 取值 donor 2、solve 1、receptor 0、orphan -1、dead -2；Overset Donor Count 为每受体可用最大供体数，Receptor Count 为每供体被引用数；体积分会重复计 solve cells，重叠区面积分有误差。
aliases: [Overset Cell Type values, render-receptor-cells, Overset Donor Count, overset integration error]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.7.8–§6.7.10
    lines: "#L39050-#L39219"
related: ["[[Fluent重叠网格-设置后处理与文件读写]]", "[[Fluent重叠网格-初始化故障诊断与自适应]]", "[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent重叠网格-设置后处理与连通性速查

## 查询对象与口径

- 对象：§6.7.8–§6.7.10 的后处理取值、工程显示/标记 TUI 与积分误差规则；所有后处理工具须在**流场已初始化且域连通性已建立**后可用（`#L39114`）。Overset 单元类型、显示计数等为整数值。

## 单元类型与计数

| 项 | 取值/含义 | 出处 |
|:---|:---|:---|
| Overset Cell Type = donor | 2 | `#L39148-#L39156` |
| solve | 1 | `#L39148-#L39156` |
| receptor | 0 | `#L39148-#L39156` |
| orphan | -1 | `#L39148-#L39156` |
| dead | -2 | `#L39148-#L39156` |
| 显示位置 | Contours → New... → Contours of 选 `Cell Info...` → `Overset Cell Type`；Results → Graphics → Contours | `#L39166-#L39168` |
| Overset Donor Count | 专家模式；对每个 receptor 填值，给出**数据插值可用的最大 donor 数**（求解器实际用更少） | `#L39188-#L39190` |
| Overset Receptor Count | 专家模式；对每个 donor cell 填值，给出引用该供体的 receptor 数 | `#L39188` |

## 显示/标记命令速查

| 命令/选项 | 作用 |
|:---|:---|
| Mesh Display → Overset（启用） | 默认只显示 solve cells；禁用则完整表面 |
| `render-receptor-cells?` | 连 receptor cells 与 solve 一起显示；要显示 orphan 必须启用 |
| `mark-cells` | 全局或单 cell zone 标记某一类单元（solve/receptor/donor/orphan/dead），自动填充寄存器 |
| `display-cells` | 显示 `mark-cells` 标记的单元 |
| `list` | 打印 overset interface 信息；verbosity=1 还按 zone 打印各 cell type 数量 |
| `verbosity` | 0/1；1 报 dead→solve 实例（见最佳实践页） |
| `render-receptor-cells?` / `expert?` | 控制 receptor 渲染与专家选项 |

## 积分误差口径

| 积分类型 | 误差规则 | 出处 |
|:---|:---|:---|
| 体积分 | 对全部 solve cells 积分；solve cells 重叠处被**重复计数**，结果有误差 | `#L39204` |
| 构造表面（plane、rake 等）上的面积分/力/力矩 | 区域存在 solve cells 或 boundary zones 重叠时**有误差** | `#L39206` |
| 直接在 boundary zones 上和/或只在无重叠区做的面积分 | **精确** | `#L39206` |
| 误差趋势 | 随重叠区尺寸增大 | `#L39210` |

## 未定项

- 原文 `mark-cells`、`display-cells` 的完整参数交互列表未展开，只给命令用途与寄存器流程（`#L39196`）；详细交互以控制台提示为准。

## 相关

- [[Fluent重叠网格-设置后处理与文件读写]]
- [[Fluent重叠网格-初始化故障诊断与自适应]]
- [[Fluent重叠网格-拓扑约束与域连通性]]
- [[Ansys Fluent User's Guide]]
