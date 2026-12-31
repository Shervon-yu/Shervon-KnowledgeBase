---
type: concept
title: Fluent数据表面类型总览与创建入口速查
question: Fluent 的 surfaces（数据表面）有哪些类型、各自用途和创建入口，表面命名与显示有哪些通用注意？
description: Fluent surfaces 含 Zone、Partition、Imprint、Point、Line/Rake、Plane、Quadric、Iso-Surface、Iso-Clip、Expression Volumes 等；Surface→Create 创建，Surface 面板管理/分组/优先级/统计。名须字母/下划线开头且不含斜杠；erroneous surfaces 与 2D 消失等注意。
aliases: [Using Surfaces, Fluent surfaces overview, Fluent表面类型, Data surfaces]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1
    lines: "#L109797-#L110726"
related: ["[[Fluent区域分区与压印表面创建流程]]", "[[Fluent点结构点与线耙表面创建流程]]", "[[Fluent平面表面创建流程]]", "[[Fluent二次曲面表面创建流程]]", "[[Fluent等值面创建流程]]", "[[Fluent等值裁剪表面创建流程]]", "[[Fluent表面变换与表达式体创建流程]]", "[[Fluent表面分组编辑优先级与统计速查]]", "[[Fluent单元寄存器类型与用途总览]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent数据表面类型总览与创建入口速查

> 覆盖：《Ansys Fluent User's Guide》§39.1（#L109797-#L110726），含 §39.1.1–§39.1.13 各类型；细节见各专项页。页型：P-04 查表页。

## 查询对象与口径

- 为显示 3D 内部流场或为 3D 结果作 XY 图，须选域的部分区域（surfaces，数据表面）来显示数据；表面也用于 2D 结果可视化/绘图及生成 surface-integral 报告（《Ansys Fluent User's Guide》#L109799）。
- Fluent 可创建多类表面，**所有表面存储在 case 文件中**；可通过 ribbon 与 outline view 创建，并在 outline view 的 **Results** 分支下查看和修改已有表面（#L109801）。
- Fluent 自动为域中每个边界 zone 创建表面（章节导言 #L109765）；§39.1.1 说所有 boundary face zones 自动建 zone surfaces，通常无需自建（#L109847）。
- **命名总则**：所有 cell register 与 surface 名必须以字母或下划线（_）开头，且不能含任何斜杠（#L109787）。各创建对话框的 Important 进一步要求表面名以**字母**开头，以其他字符或数字开头会被拒绝（如 #L109871、#L109913、#L109993、#L110137）。
- 全部表面经 `Manage...` 打开 Surfaces 对话框（p.5663）管理；分组/优先级/编辑/重命名/删除/统计见 [[Fluent表面分组编辑优先级与统计速查]]（#L110625 起）。

## 表面类型速查

| 类型 | 用途要点 | 创建入口 / 专项页 |
|:---|:---|:---|
| Zone（区域） | 与已有 cell/face zone 同单元/面的表面，用于在边界上显示结果；边界 face zone 自动创建；缺失可用 TUI `surface/reset-zone-surfaces` 重建 | `Domain → Surface → Create → Zone...`；[[Fluent区域分区与压印表面创建流程]]（#L109845-#L109877） |
| Partition（分区） | 并行时取网格分区边界的面/单元；Int Part 与 Ext Part 组成 interior/exterior 分区边界；Options 选 Cells/Interior | `Domain → Surface → Create → Partition...`；同上（#L109881-#L109917） |
| Imprint（压印） | 把自定义表面（.stl/.msh/.cas）压印到当前网格，显示比点/面更复杂区域；可限定 From Zones | `Domain → Surface → Create → Imprint...`；同上（#L109919-#L109969） |
| Point（点） | 监测域中某位置变量/函数；节点值显示为邻近节点线性平均，单元值显示为点所在单元值 | `Domain → Surface → Create → Point...`；[[Fluent点结构点与线耙表面创建流程]]（#L109971-#L110021） |
| Structural Point（结构点） | 在结构模型仿真中监测固体 zone 特定单元内一点（如双向 intrinsic FSI 的固体单元位移）；点须位于 solid cell zone，结构模型须启用 | `Domain → Surface → Create → Structural Point...`；同上（#L110053-#L110095） |
| Line / Rake（线/耙） | 线/耙可用于释放粒子（pathlines）、取得与风洞数据对比的数据；rake 为两端点间等距指定点数；line 含两端点、贯穿域，数据点不等距 | `Domain → Surface → Create → Line/Rake...`；同上（#L110097-#L110192） |
| Plane（平面） | 在指定平面显示流场；3D 可沿任意平面切域，可一次建多个；三种方法：YZ/ZX/XY 坐标面、Point and Normal、Three Points | `Domain → Surface → Create → Plane...`；[[Fluent平面表面创建流程]]（#L110193-#L110338） |
| Quadric（二次曲面） | 输入二次函数系数显式定义线/圆（2D）、面/球（3D）、二次曲面 | `Domain → Surface → Create → Quadric...`；[[Fluent二次曲面表面创建流程]]（#L110339-#L110376） |
| Iso-Surface（等值面） | 在指定变量恒定值的单元/位置显示结果；可按 x/y/z 坐标生成截面 | `Domain → Surface → Create → Iso-Surface...`；[[Fluent等值面创建流程]]（#L110377-#L110440） |
| Iso-Clip（等值裁剪） | 用变量取值范围裁剪已有表面，保留范围内部分；原表面不被破坏 | `Domain → Surface → Create → Iso-Clip...`；[[Fluent等值裁剪表面创建流程]]（#L110441-#L110500） |
| Transform（变换） | 对已有表面作旋转/平移/等距偏移生成新表面 | `Domain → Surface → Create → Transform...`；[[Fluent表面变换与表达式体创建流程]]（#L110501-#L110553） |
| Expression Volumes（表达式体） | 用表达式选单元；可当表面做云图，也可当体积用于体积报告；有 cell register 法与表达式对话框法 | `Domain → Surface → Create → Expression Volume...` 或 Cell Registers 对话框；同上（#L110555-#L110624） |
| Group（组） | 将多个表面分组一起显示/管理；≥2 个已有表面；可 UnGroup | Surfaces 对话框的 Group；[[Fluent表面分组编辑优先级与统计速查]]（#L110625-#L110668） |
| Erroneous lines / 2D 消失（显示注意） | 新表面（zone/line/point/rake 除外）可能含错误线，多面体单元区更常见；云图或直接显示可能看到线边，可把光照法改为 **Flat**。2D 平面/等值面从平行视线角度看会消失（无厚度），在 Mesh Display 启用 **Edges** 则显示为线 | —（#L109839-#L109843） |

## 例外 / 未定项

- 原文 §39.1 开头「types」表只列出主要类型（Zone、Partition、Point、Structural、Line/Rake、Plane、Quadric、Iso-surface），后续小节另有 Imprint、Iso-Clip、Transform、Expression Volumes 与 Group，本表据各小节补全（#L109803-#L109837、#L110193 起）。
- 线 surface 的数据采样位置两处表述不同：§39.1 总览说数据点在穿过单元的单元中心（#L109823）；§39.1.6 说数据点位于线与单元面相交处、故可能不等距（#L110099）——以专项页两处并列记录，原文 OCR 口径不一致待核。
- 创建对话框中的界面截图（Figure 39.1/39.3/39.4/39.6/39.9/39.10 等）不引。

## 相关

- [[Fluent区域分区与压印表面创建流程]]
- [[Fluent点结构点与线耙表面创建流程]]
- [[Fluent平面表面创建流程]]
- [[Fluent二次曲面表面创建流程]]
- [[Fluent等值面创建流程]]
- [[Fluent等值裁剪表面创建流程]]
- [[Fluent表面变换与表达式体创建流程]]
- [[Fluent表面分组编辑优先级与统计速查]]
- [[Fluent单元寄存器类型与用途总览]]
- [[Ansys Fluent User's Guide]]
