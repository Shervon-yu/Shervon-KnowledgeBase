---
type: concept
title: Fluent单元区与边界区类型分类及改型规则速查
question: Fluent 的单元区与边界区按表 7.1 分成哪几类，各类包含哪些类型，哪些类型之间允许互相改型？
description: 依据 Fluent 2024 R2 用户指南 §7.1.1 与 §7.1.3，按表 7.1 列出 external、internal、periodic、cells 四类区域各自包含的 zone 类型，以及 external/internal 只能同类互改、wall/shadow 对改型后保留 wall 的 ID 与方向并删除 shadow 等规则。
aliases: [Table 7.1 zone types, Fluent boundary zone classes, 边界区类型分类, 区域类型改型规则, external internal periodic cells]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.1
    lines: "#L41027-#L41500"
  - book: Ansys Fluent User's Guide
    section: §7.1.1
    lines: "#L41059-#L41072"
  - book: Ansys Fluent User's Guide
    section: §7.1.3
    lines: "#L41092-#L41122"
related: ["[[Fluent单元区与边界条件设置流程]]", "[[Fluent边界条件复制流程]]", "[[Fluent边界区CSV导出流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent单元区与边界区类型分类及改型规则速查

> 覆盖：《Ansys Fluent User's Guide》§7.1（#L41027-#L41500）

## 查询对象与口径

Fluent 中每个 zone 都有类型；边界区类型按表 7.1 分为 **external、internal、periodic** 三类，单元区为 **cells** 一类（§7.1.1，`#L41059-#L41072`）。改型（Zone Type）只能在同类别内进行：**external 与 internal 边界只能改成同类别中的另一种类型**（§7.1.3，`#L41100` 附近）。

## 键值表：类别 → 包含的 zone 类型

| 类别 | 包含的类型（原文 Table 7.1） | 邻接关系 |
|:---|:---|:---|
| External（外部边界） | axis、degassing、exhaust fan、inlet vent、intake fan、interface、mass-flow inlet、mass-flow outlet、outflow、outlet vent、overset、pressure far-field、pressure inlet、pressure outlet、symmetry、velocity inlet、wall（仅单侧） | 只与一侧 cell zone 相邻 |
| Internal（内部边界） | fan、interior、porous jump、radiator、RANS/LES interface、wall（仅双侧） | 连接两侧 cell zones |
| Periodic（周期边界） | periodic | — |
| Cells（单元区） | fluid、solid；多孔介质与 3D fan 属 fluid cell zone | — |

（§7.1.1，`#L41059-#L41072`。）

## 改型规则（按键查行为）

| 操作对象 | 规则 / 行为 | 出处 |
|:---|:---|:---|
| 改型前检查 | 先检查所有 zone type，再设置边界条件；任务页中只列出匹配所选条件的 zone | `#L41096-#L41098` |
| 可改范围 | external 与 internal 只能在各自类别内改；多选多个 zone 时须同属一类别（任务页只列同类） | `#L41100`、`#L41104` |
| 改型入口 | 选中 zone（Ctrl/Shift 多选）→ 右键 → Type 子菜单；或 TUI `define/boundary-conditions/zonetype`（或 `define/boundary-conditions/modify-zones/zone-type`），多 zone 用括号列表如 `(4 9)` | `#L41102-#L41106` |
| 多 zone 批量 | 先把多个 zone 合并（单个 zone 含多面） | `#L41104` |
| 默认名 | 名为 `<type>-<ID>` 形式时，改型后类型部分自动更新 | `#L41242` |
| wall / wall-shadow 对 | 可改为 fan、interior、porous jump、radiator、RANS/LES interface；可只选 wall 或 wall-shadow，结果保留 wall 的 ID 与 orientation，并删除 wall-shadow | `#L41114-#L41118` |
| 周期边界 | 不能用此方式改成 to/from periodic 边界（有额外限制） | `#L41120` |
| 多相模型 | VOF、Mixture、Eulerian 的可用类型与步骤略有不同（参见多相流章节） | `#L41122` |

## 相邻操作

- 改型后用 [[Fluent单元区与边界条件设置流程]] 设定实际条件；复制条件见 [[Fluent边界条件复制流程]]。
- 导出边界区网格见 [[Fluent边界区CSV导出流程]]。

## 相关

- [[Ansys Fluent User's Guide]]：本书 sources 页。
