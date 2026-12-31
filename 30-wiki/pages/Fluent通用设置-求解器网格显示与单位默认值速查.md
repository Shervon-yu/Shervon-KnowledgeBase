---
type: concept
title: Fluent通用设置-求解器网格显示与单位默认值速查
question: Fluent 2024 R2 的 General 任务页中，求解器类型、速度格式、网格缩放与显示、单位设置各控件有哪些默认值、取值口径与生效条件？
description: 依据 §51.3，速查 General 的求解器/时间/2D 空间默认值，Scale Mesh 乘除口径，Mesh Display 持久与临时入口及 Mesh Name、Set Units 的 default 单位组。
aliases: [Fluent General Task Page, Scale Mesh Dialog Box, Mesh Display Dialog Box, Set Units Dialog Box, 定义单位对话框]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.1–§51.3 General Task Page
    lines: "#L133950-#L134467"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent动态网格任务页-方法选项与重划默认值速查]]"
  - "[[Fluent绘图任务页-XY与FFT默认值速查]]"
  - "[[Fluent材料物性-默认值与本地数据库生效规则速查]]"
  - "[[Fluent求解控制任务页-方程开关与欠松弛默认值速查]]"
  - "[[Fluent2.5D与动态网格选项-默认值与条件速查]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent图形与动画任务页-显示与保存默认值速查]]"
supersedes: []
updated: 2026-12-31
---

# Fluent通用设置-求解器网格显示与单位默认值速查

> 覆盖《Ansys Fluent User's Guide》§51.3（`#L133960-#L134467`）及其前两句导语（§51.1–§51.2，`#L133950-#L133959`）。本页只查 General 任务页、Scale Mesh、Mesh Display、Set Units、Define Unit 的键值；材料、单元区与求解方法另见相关页。

## 查询对象与口径

- General 任务页在读入 case 或 mesh 文件后才可使用（`#L133962`）；Pro 级功能下部分控件缩减（`#L133966`）。
- 表中“默认值”仅指原文明确写为默认/默认开启的项；未写默认值的选项只列取值与条件。

## 键值表：求解器、时间与网格尺度

| 键（控件/选项） | 默认值或取值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| Solver Type | **Pressure-Based 默认**；Density-Based | 压力基/密度基求解器选择 | `#L134004-#L134010` |
| Velocity Formulation | **Absolute 默认**；Relative | Relative 仅在 Pressure-Based 下可选 | `#L134014-#L134022` |
| Time | Steady；Transient | 稳态/瞬态 | `#L134024-#L134034` |
| 2D Space | Planar；Axisymmetric；Axisymmetric Swirl | 仅 2D 求解器出现 | `#L134038-#L134052` |
| Gravity | 手动启用 | 启用后出现 Gravitational Acceleration X/Y/Z；Z 仅 3D | `#L134054-#L134060` |
| Mesh → Check | 建议读入网格后立即执行 | 检查网格有效性并输出体积统计、拓扑、周期边界等信息 | `#L133982-#L133984` |
| Mesh → Report Quality | 手动执行 | 在控制台报告最小正交质量、最大长宽比等网格质量指标 | `#L133990` |

## 键值表：Scale Mesh

| 键（控件/选项） | 取值/默认 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| Domain Extents | 只读 | 显示 X/Y/Z 的 Min/Max | `#L134084-#L134098` |
| Mesh Was Created In | meters、centimeters、millimeters、inches、feet 等 | 配合 Convert Units 自动设定缩放因子 | `#L134106-#L134114` |
| Specify Scaling Factors | 手动输入 X/Y/Z | Z 仅 3D 出现 | `#L134108-#L134132` |
| Scale | 将节点坐标**乘以**缩放因子 | 确认施加缩放 | `#L134136` |
| Unscale | 将节点坐标**除以**缩放因子 | 撤销缩放 | `#L134140` |
| View Length Unit In | 下拉单位 | 改变显示长度单位，并同步 Set Units 中 length units | `#L134142-#L134144` |

## 键值表：Mesh Display（持久版 vs 工具栏临时版）

| 键（控件/选项） | 默认值或取值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| 持久入口 | Results → Graphics → Mesh → New... | 可命名、随 case 保存，供复用/Scene | `#L134154-#L134166` |
| global/non-persistent 入口 | 工具栏 Mesh Display | **无 Name 字段、不随 case 保存**；Transparency、Colors…、Display 仅此版出现 | `#L134160-#L134166`、`#L134232-#L134340` |
| Mesh Name | **默认 `mesh-id`** | 仅持久版有 Name；Save 替代 Display | `#L134172-#L134174`、`#L134342-#L134344` |
| Options | Nodes、Edges、Faces、Partitions、Overset、Gap、Shrink Factor | Overset 只显示 solve cells；TUI `define/overset-interfaces/options/render-receptor-cells?` 为 yes 时也显示 receptor cells；Gap 仅建过 gap definition 可用 | `#L134180-#L134208` |
| Edge Type / Feature Angle | All、Feature、Outline | Feature Angle 仅在 Feature 启用时可用 | `#L134210-#L134228` |
| Colors by | 默认按 zone ID 着色 | By Type 时 Edit…打开 Zone Type Color and Material Assignment；By Surface 时打开 Surface Rendering Properties 赋色/材质 | `#L134296-#L134300` |

## 键值表：Set Units / Define Unit

| 键（控件/选项） | 默认值或取值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| Quantities / Units | 列表选择 | Factor 为当前单位→SI 的换算因子；Offset 为到 SI 的偏移 | `#L134354-#L134368` |
| Set All to | **default**、si、british、cgs | **default 类似 si，但角度用 degrees 而非 radians** | `#L134374-#L134390` |
| New… → Define Unit | Quantity 只读；Unit、Factor、Offset | 自定义单位；Factor 换算到 SI，Offset 平移到 SI | `#L134392-#L134398`、`#L134400-#L134425` |
| List | 手动 | 打印全部单位 | `#L134398` |
| Mesh Colors | 仅从 global/non-persistent Mesh Display 打开 | 按类型或按 surface 配网格颜色 | `#L134426-#L134467` |

## 未定项与边界

- 原文没有把 Mesh Display 中的 Edge Type、Shrink Factor 等写成“默认=某值”，本表不把它们列作默认值。
- Mesh Display 的 `render-receptor-cells?` 是 TUI 选项名照录；原文未在正文给出对应菜单截图或默认值。
- 单位组的“default”是 Fluent Set Units 预设名，不等同于 SI；需要弧度角时应选 si 或逐单位设置。

## 相关

- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Fluent材料物性-默认值与本地数据库生效规则速查]]
- [[Fluent动态网格任务页-方法选项与重划默认值速查]]
- [[Fluent2.5D与动态网格选项-默认值与条件速查]]
- [[Fluent求解控制任务页-方程开关与欠松弛默认值速查]]
- [[Fluent绘图任务页-XY与FFT默认值速查]]
- [[Fluent图形与动画任务页-显示与保存默认值速查]]
- [[Ansys Fluent User's Guide]]
