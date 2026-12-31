---
type: concept
title: Fluent四面体-多单元区激活三法与DeadZone边界
question: 多个 cell zones 要分别用不同参数细化、统一参数细化或保留已有体网格时各怎么做，zone 类型如何自动判定，Delete Dead Zones 有什么后果？
description: 依据 §7.10.3（P-04）：多单元区细化可初始化后逐区激活、初始化前把 Non-Fluid Type 改为非 dead 统一激活、或用 preserve-cell-zone 保留已有体网格；并列出 inlet 自动定 fluid 与 Delete Dead Zones 边界。
aliases: [Manage Cell Zones, preserve-cell-zone, Delete Dead Zones, 多单元区细化方法]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.10.3
    lines: "#L27015-#L27221"
related: ["[[Fluent四面体-NonFluidType与多单元区激活规则]]", "[[Fluent四面体-自动初始化流程与失败判据]]", "[[Fluent对象体网格-单元区合并的前提]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent四面体-多单元区激活三法与DeadZone边界

> 覆盖：《Ansys Fluent User's Guide》§7.10.3（`#L27015-#L27221`）

## 查询对象与口径

本页是 §7.10.3 多单元区处理方式的速查：三种做法、zone 类型自动判定规则与 Delete Dead Zones 的后果。

## 三法对照

| 做法 | 操作顺序 | 适用要点 | 出处 |
|:--|:--|:--|:--|
| 分别激活 | 初始化 → 用 Manage Cell Zones 激活相应 zones → 设各区专属细化参数并细化 | 各区需要不同参数 | `#L27021-#L27025` |
| 全部同参数 | 初始化前把 Tet 对话框 Non-Fluid Type 改为非 dead（如 solid）→ 初始化后全部 zones 活动 → 细化 | 无需手动逐区激活；必要时仍可改 zone 类型 | `#L27029-#L27037`、`#L27199` |
| 保留已有体网格 | 用 `/mesh/tet/preserve-cell-zone` 指定要保留的单元区 | 已有棱柱/金字塔等单元时避免被清除 | `#L27015`、`#L27221` |

## 单元区类型的自动判定

| 路线 | 判定规则 | 出处 |
|:--|:--|:--|
| zone-based meshing | 任何 cell zone 只要至少一个边界 zone 类型为 **inlet**，就自动设为 **fluid** | `#L27041`、`#L27197` |
| object-based meshing | 由体积区域（volumetric region）类型决定 cell zone 类型 | `#L27041`、`#L27197` |

## 未定项与边界

- **Delete Dead Zones**：若启用后再把区域类型从 dead 改为 fluid 或 solid，则用 Auto Mesh 生成时被标 dead 的区域不填充体网格，并与正在划网格的区域断开；之后可合并相关节点重新连接（`#L27201-#L27203`）。
- Non-Fluid Type 默认 dead 时只有 fluid 区活动，见 [[Fluent四面体-NonFluidType与多单元区激活规则]]。
- zone-based 与 object-based 是另一层分类，避免与 Non-Fluid Type 的 dead 设定混淆。

## 相关
