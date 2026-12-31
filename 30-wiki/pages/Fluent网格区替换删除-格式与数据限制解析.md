---
type: concept
title: Fluent网格区替换删除-格式与数据限制解析
question: Fluent 替换 zone/全局网格为何只收 legacy 格式，替换 cell zone 与跨 zone 插值各有什么数据守恒风险，Replace Mesh 并行何时自动跨区插值，停用/激活/删除/删单元各有哪些硬限制？
description: 依据 §6.12.8–§6.12.11、§6.12.18–§6.12.19：Replace Zone/Mesh 只接受 legacy .msh/.cas；Replace Mesh 默认同名 zone 插值，跨 zone 插值不保证守恒；并行下可能自动跨 zone 插值；不支持 delete-cell-by-mark 的含 overset/shell conduction walls。
aliases: [legacy mesh only replace, Interpolate Data Across Zones, dynamesh replace-mesh, shell conduction walls delete cells, overset interpolate data]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.12.8–§6.12.11
    lines: "#L40283-#L40476"
  - book: Ansys Fluent User's Guide
    section: §6.12.18–§6.12.19
    lines: "#L40955-#L40991"
related: ["[[Fluent网格区替换删除-格式与数据限制]]", "[[Fluent网格变换-缩放平移旋转的生效时机与限制]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格区替换删除-格式与数据限制解析

## 查询对象与口径

- 对象：§6.12.8–§6.12.11、§6.12.18–§6.12.19 中"会报错/会丢数据/不可撤销"的硬约束。文件格式指 Ansys Fluent 的 legacy mesh/case（`.msh`、`.cas`）与 CFF（`.msh.h5`、`.cas.h5`）。

## 硬限制与风险表

| 项 | 限制/风险 | 例外/绕法 | 出处 |
|:---|:---|:---|:---|
| Replace Zone 文件格式 | 只接受 legacy `.msh` 或 `.cas` | 不得用 CFF `.msh.h5`/`.cas.h5` | `#L40341` |
| Replace Zone 的 zone 条件 | 替换网格只含一个 cell zone、类型须与被替换 zone 相同 | 名称可不相同；边界不与现有同名时须重设 BC | `#L40329-#L40339` |
| Replace Zone 数据插值 | 被替换 zone 属 overset interface 时**必须禁用** Interpolate Data；几何不同应关闭以免错插 | 数据可丢失，按需选择 | `#L40345-#L40373` |
| Replace Mesh 文件格式 | 只接受 legacy `.msh`（或仅取网格的 `.cas`） | 不得 CFF；`.cas` 须先删除其中非共形 mesh interfaces；两网格缩放口径须一致 | `#L40465-#L40475` |
| Replace Mesh 数据插值范围 | 默认只在同名 zone 对插值 | 启用 `Interpolate Data Across Zones` 可跨 cell zone 插值，但**不保证全局守恒**，仅绝对必要时用；同名 zone 边界重合时插值最好 | `#L40455` |
| 并行 Replace Mesh 自动跨区 | 网格分辨率差异使同 compute node 找不到插值单元时，Fluent **自动启用**跨 zone 插值（即使用户未启用） | 避免：`(rpsetvar 'dynamesh/replace-mesh/partition-per-zone? #t)`，代价是额外重分区 | `#L40457` |
| 拉伸 face zone | 3D 限定；hanging nodes 边界不能拉伸；**多边形** face zones 不允许拉伸；两类 extrude TUI 并行版不可用 | 参数坐标列表必须 0.0→1.0 | `#L40289-#L40317` |
| 停用 zone 的网格接口限制 | 含 mesh interfaces 的 cell zone 在求解初始化前**不能停用** | 须先初始化或改方案 | `#L40407` |
| Deactivate 的拆区行为 | 相关内部面（fan/interior/porous-jump/radiator）被拆为 wall/wall-shadow 对 | 激活后须确认 BC 恢复；若后续再激活，不要改拆出的 face zones | `#L40391-#L40423` |
| Delete Cells 不支持 | **overset meshes 与 shell conduction walls** 不支持按寄存器删单元 | 无 | `#L40985-#L40991` |
| Delete Cells 不可撤销 | 删除后不可恢复；每个 cell zone 在删边界生成 symmetry 边界 zone | 删前另存 case 副本 | `#L40985-#L40991` |
| 边界层再分布 | 仅对由 hex/wedge 组成的边界层区；给 face zone 须与目标边界层区相邻 | 遇域边界、zone 变化、单元类型变化停止 | `#L40957-#L40967` |
| Copy cell zone 不复制项 | 不复制 non-conformal interfaces 与 dynamic zones；副本边界全变 wall、cell data 初始化为常数 | 要连通须融合边界或建非共形 interface | `#L40427-#L40435` |

## 未定项

- §6.12.8 的 extrusion 与 §6.12.10 复制命令原文已给 TUI 名；单 zone 缩放命令名原文 OCR 缺，不在本表补写。

## 相关

- [[Fluent网格区替换删除-格式与数据限制]]
- [[Fluent网格变换-缩放平移旋转的生效时机与限制]]
- [[Ansys Fluent User's Guide]]
