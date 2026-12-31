---
type: concept
title: Fluent网格对象-优先级与重叠归属规则
question: 多个网格对象重叠时，重叠区域的单元归谁？同优先级会怎样？
description: 依据 §7.3.1.1，重叠区网格实体归属 priority 数值更大的对象；多个对象 priority 相同时会合并为单一 cell zone，与 cell zone 类型无关；风洞/外包围盒须设最低优先级。
aliases: [object priority, priority 重叠归属, Subtract 优先级]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.3
    lines: "#L21080-#L21625"
related: ["[[Fluent材料点-单元区分离与双侧规则]]", "[[FluentCAD装配树-组件体层级与命名选择标签]]", "[[Fluent体网格-体积区域的计算验证与更新]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格对象-优先级与重叠归属规则

> 覆盖：《Ansys Fluent User's Guide》§7.3.1.1（`#L21088-#L21625`）

## 单点断言

对象重叠时，**重叠区实体归属 priority 值更大的对象**；若多个对象 priority 相同，则它们被合并为**单一 cell zone**（不论各自的 cell zone type）。

## 依据

- Priority 控制重叠区归属，示例中 priority=4 的对象取得重叠区（`#L21240` 附近，图7.11）。
- 同 priority 对象合并为单一 cell zone（`#L21250` 附近）。
- 用 Subtract 法建对象时优先级顺序重要：内体优先级最高、外体最低，高优先级对象的 zones 在定义低优先级对象时被忽略（§7.3.1.1）。
- 包围盒/风洞类对象必须赋最低 priority，否则会吞并内部对象。

## 边界

- Object Type 只有 **Geometry**（可非协调几何）与 **Mesh**（良好表面网格）两类；网格对象之间的共享面与标签处理见 §7.3.1.2。
- 对象互相独立，共用 zones 时自动复制公共 zones；材料点相关分离规则见 [[Fluent材料点-单元区分离与双侧规则]]。

## 相关

- [[Fluent材料点-单元区分离与双侧规则]]
- [[FluentCAD装配树-组件体层级与命名选择标签]]
- [[Fluent体网格-体积区域的计算验证与更新]]
- [[FluentCAD-FMDB命名规则]]
