---
type: concept
title: Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出
question: Fluent 容忍网格工作流的 Extrude Volume Mesh 为什么不能用周期面区或阴影面区直接挤出，被选中时 Fluent 会如何处理？
description: 用户指南 §4.27：periodic 或 shadow face zones 不能被挤出；若它们被选中用于挤出，Fluent 给出警告并自动把这些区的类型改为 wall，使挤出任务得以完成。挤出用所选一个或多个共面边界把网格域向外延伸。
aliases: [Extrude Volume Mesh, periodic face zones, shadow face zones, 周期面区, 阴影面区, 挤出体网格]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.27
    lines: "#L17443-#L17544"
related: ["[[Fluent引导工作流-零件替换的Volume与Surface策略选择]]", "[[Fluent引导工作流-孤儿单元的含义与成因]]", "[[Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机]]", "[[Fluent引导工作流-零件替换的边界层适用限制]]", "[[Fluent网格质量评价指标]]", "[[Fluent边界区域类型改为Interior的前提]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出

> 覆盖：《Ansys Fluent User's Guide》§4.27 Extruding the Volume Mesh（#L17443-#L17544）

## 定义

**Extrude Volume Mesh** 在已有体网格之后追加，用所选的一个或多个共面边界把网格域向外延伸（extends the mesh domain beyond the original domain）（《Ansys Fluent User's Guide》§4.27，`#L17445`）。可用方法包括 Total Height、First Height 等（`#L17469`、`#L17485`）。

## 单点断言：周期/阴影面区不能直接挤出，Fluent 会警告并自动改为 wall

**Periodic face zones 或 shadow face zones 不能被挤出；如果它们被选中用于挤出，Fluent 会给出警告并自动把这类区的类型指定为 `wall`，从而让挤出任务可以完成**（`#L17465`）。

| 阶段 | 发生的事 | 依据 |
|:--|:--|:--|
| 选择挤出边界时选中周期性或阴影面区 | 这类 face zones 本身不支持被挤出（cannot be extruded） | `#L17465` |
| 任务执行/校验 | Fluent 发出警告（warning），并自动把这类区的类型改为 **wall** | `#L17465` |
| 结果 | 挤出任务得以继续并完成；边界类型不再保留原来的 periodic/shadow 类型 | `#L17465` |

**依据**：§4.27 原文说明 “Periodic or shadow face zones cannot be extruded. If they are selected for extrusion, Fluent provides a warning and automatically assigns such zones to the type 'wall' so that the extrusion task can complete”（原文大意：周期或阴影面区不能被挤出；若被选中，Fluent 警告并自动把此类区指定为 wall 类型，使挤出任务能完成）（`#L17465`）。

## 适用范围与边界

- **适用环节**：Fluent Meshing 容忍网格工作流的 **Extrude Volume Mesh** 任务（`#L17445`、`#L17465`）。
- **自动改型的触发条件**：仅当这类 periodic/shadow face zones 被选为挤出边界时，Fluent 才警告并自动把它们设为 `wall`（`#L17465`）；原文没有说可在保留 periodic/shadow 类型的同时完成挤出的替代路径，本页也不把“手工先改 wall”当作原文推荐步骤。
- **与其它挤出限制的区分**：以下事实是其它独立约束，不并入本页单点结论，但排障时需一并检查：
  - 预览框与挤出到所选边界以外仅对**法向与 Cartesian 坐标轴对齐**的所选面可用（`#L14906`、`#L17455`）；非平面曲面沿面法向挤出（`#L17457`）。
  - 圆柱面挤得过远可能产生无效网格，应减小 Total Height 重做（`#L17523`）。
  - 当挤出方向上的相邻面区不是结构化四边形且已与单元连接时，不能对这些 zones 做挤出（`#L17539`）。
- **未采用的数据**：§4.27 的 Growth Rate 公式在抽取文本中下标/上限异常且公式图像为空（`#L17489`、`#L17495`），本页不引用其数学表达式，也不据此计算层高。

## 相关

- [[Fluent引导工作流-零件替换的Volume与Surface策略选择]]：Part Replacement 的 Volume/Surface 两种策略对照（P-05）。
- [[Fluent引导工作流-孤儿单元的含义与成因]]：orphan cells 的两种通常成因（P-01）。
- [[Fluent引导工作流-Separate-Contacts生成的Scheme文件与加载时机]]：Separate Contacts 输出 Scheme 与加载时机（P-01）。
- [[Fluent引导工作流-零件替换的边界层适用限制]]：零件替换中边界层仅支持 all-zones/only-walls（P-01）。
- [[Fluent网格质量评价指标]]：挤出过度可能造成无效网格，需结合网格质量检查。
- [[Fluent边界区域类型改为Interior的前提]]：壁面/内部边界类型边界条件背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
