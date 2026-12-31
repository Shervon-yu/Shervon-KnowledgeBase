---
type: concept
title: FluentROM限制-模型前提几何更新与报告定义禁用清单速查
question: Fluent ROM 在模型类型、网格与接口、参数选择以及报告定义和输出参数方面分别有哪些限制或禁用项？
description: §35.4：启用前至少 1 个输入参数和 1 个输出参数；interface zones 不可用；3D ROM 不支持几何参数更新；仅稳态；不支持燃烧、辐射、移动/变形网格及经 Fluent 做 ROM 参数优化。Expression/User-Defined 报告定义不能用于 ROM 变量；不建议 Mass-Weighted/Vertex 系列；四类报告定义不支持作为输出参数。
aliases: [ROM限制, ROM limitations, ROM报告定义, ROM Output Parameters]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §35.4 ROM Limitations
  lines: "#L103324-#L103361"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentROM定义-启用插件到选择变量区域流程]]", "[[FluentROM评估-从WorkBench导入到Fluent评估流程]]", "[[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]]"]
supersedes: []
updated: 2026-12-31
---

# FluentROM限制-模型前提几何更新与报告定义禁用清单速查

## 查询对象与口径

本页汇总 Fluent 2024 R2 对 Reduced Order Model（ROM）的已声明限制：哪些模型/网格/更新被禁用、哪些报告定义不能或不宜用于 ROM 变量与输出参数（§35.4 #L103324-#L103358）。遇到“能否用 ROM 做某类问题”先查本表。

## 键值表：限制/禁用项 → 规则与替代

| 类别/键 | 限制规则 | 可行替代/说明 | 出处 |
|:---|:---|:---|:---|
| 参数前提 | 启用 ROM 前必须至少定义 **1 个输入参数**与 **1 个输出参数** | 输出参数不影响 ROM，但 DesignXplorer 监控需要 | #L103326 |
| Interface zones | **不可用于 ROM** | 选区域时排除 interface | #L103330 |
| 3D ROM 几何参数更新 | 3D ROM **不支持几何参数更新** | 只能做非几何参数变化 | #L103332 |
| 求解类型 | 只支持**稳态 case** | 瞬态不适用 | #L103334 |
| 物理模型 | 不支持**燃烧**与**辐射**模型 | 含这些模型时不能按 ROM 流程使用 | #L103336 |
| 参数优化 | 不支持通过 Fluent 用 ROM 做参数优化 | 优化需另用其他途径 | #L103338-#L103340 |
| 网格运动 | 不支持**移动/变形网格** | — | #L103342 |
| 变量与参数对应性 | 所选 ROM 变量必须与输入/输出参数对应/相关 | 例：输出 Mass Flow Rate 时必须选 Velocity（质量流率=密度×面积×速度） | #L103346-#L103352 |
| Expression / User-Defined 报告定义 | **不能**直接用于 ROM 变量 | 可创建包含某 ROM 变量报告定义的 **named expression** | #L103354 |
| 不推荐的报告定义 | 不建议用 Mass-Weighted Average、Vertex Average、Vertex Minimum、Vertex Maximum | ROM 只有 cell face centers 与 cell centers 数据；改用 **Area-Weighted Average、Facet Average、Facet Minimum、Facet Maximum** | #L103356 |
| Output Parameters 不支持的 4 类报告定义 | **User Defined、Expression、Flux Report、Surface Report—Flow Rate** | 其余类型才可作为输出参数；多选合并口径见 [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]] | #L103358 |

## 相关

- [[FluentROM定义-启用插件到选择变量区域流程]]
- [[FluentROM评估-从WorkBench导入到Fluent评估流程]]
- [[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]]
- [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]
- [[Ansys Fluent User's Guide]]
