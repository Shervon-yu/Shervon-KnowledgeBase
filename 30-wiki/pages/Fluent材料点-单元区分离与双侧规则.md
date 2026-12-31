---
type: concept
title: Fluent材料点-单元区分离与双侧规则
question: 材料点（Material Point）如何把区域分成不同 cell zone？双面隔域为何要在两侧各放一个？
description: 依据 §7.3.2，材料点用于让 mesher 从 region 中分出含点的 fluid cell zone，其余未含点区域成 dead zone（默认自动删）；被双面面（fan/radiator/porous-jump）隔开时两侧各需一个材料点。
aliases: [material point, 材料点分离, 双面隔域材料点]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.3.2
    lines: "#L21500-#L21625"
related: ["[[Fluent网格对象-优先级与重叠归属规则]]", "[[Fluent体网格-体积区域的计算验证与更新]]", "[[Fluent网格模式周期边界的创建规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent材料点-单元区分离与双侧规则

> 覆盖：《Ansys Fluent User's Guide》§7.3.2（`#L21500-#L21625`）

## 单点断言

**材料点**是 mesher 用来判定区域归属的标记点：每个含材料点的连续流体域生成一个以“流 zone Name”命名的 **fluid cell zone**；不含材料点的区域成 **dead zone**，启用 `auto-delete-dead-zones?`（默认）时自动删除。

## 依据

- 仅靠对象定义时 CutCell 可生成 solid 与 fluid 两个 cell zones；再指定 fluid 材料点后，fluid 区分成含点的 fluid zone 与 dead zone（图7.15）。
- 脏几何有多个 void 时，用包围待划域的对象加域内材料点恢复目标体（图7.14）。
- **双面面（fan、radiator、porous-jump）分隔同一区域时，须在双面面两侧各定义至少一个材料点**，两侧各恢复为独立 cell zone，生成后可手动合并（§7.3.2）。
- 材料点也可与对象 wrapping 联用，从内部封闭空间抽取流体面（图7.16）。

## 边界

- 材料点只决定归属，不替代对象；流 zone Name 即生成的 cell zone 名（`#L21615` 附近）。
- 连续区域按各自材料点分离；若点在腔体内未分开，检查几何是否密闭（参见 [[FluentWrapping-尺寸下限与孔洞薄缝规则]]）。

## 相关

- [[Fluent网格对象-优先级与重叠归属规则]]
- [[Fluent体网格-体积区域的计算验证与更新]]
- [[Fluent网格模式周期边界的创建规则]]
- [[Fluent材料点-CreateMaterialPoints创建流程]]
