---
type: concept
title: FluentHexcoreCavity重划-不支持情形与弃用
question: Fluent 的 Hexcore Cavity 重划对哪些网格情形不受支持、启用/禁用该选项各有什么效果，手册对其生命周期和边界处理怎样规定？
description: 依据 §6.1.7.2：Hexcore cavity remeshing 不支持 baffles/dangling walls 或含 dead cell zones 的网格；与空腔包围盒相交的 dead cells 须转 fluid/solid；启用时禁用 Orient，未启用仅替换四面体；该选项已不再受支持并将移除。
aliases: [Hexcore Cavity, Cavity Remesh, dead cell zones, cavity-prism]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.1.7.2
    lines: "#L18579-#L18637"
related: ["[[Fluent网格与求解模式切换限制]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentHexcoreCavity重划-不支持情形与弃用

> 覆盖：《Ansys Fluent User's Guide》§6.1.7.2（#L18579-#L18637）

## 查询对象与口径

查询 `Cavity Remesh` 对话框中的 `Hexcore Cavity` 选项/Hexcore cavity remeshing。`Remove Boundary Zones` 选删除 zone，`Add Boundary Zones` 选添加 zone；两者都空表示改进区域，两者都选表示替换（#L18581-#L18593）。

## 键值表

| 键 / 条件 | 规则与效果 | 出处 |
|---|---|---|
| 不支持：baffles/dangling walls | Hexcore cavity remeshing 不支持 baffles/dangling walls | #L18597 |
| 不支持：dead cell zones | 网格中含任何 dead cell zones 时不支持 Hexcore cavity remeshing | #L18599 |
| dead cells 与包围盒相交 | 任何与空腔包围盒（cavity bounding box）相交的 dead cells 应转换为 fluid 或 solid 类型 | #L18625 |
| 未启用 Hexcore Cavity | 空腔重划期间只替换空腔内的四面体单元 | #L18605 |
| 生命周期声明 | 手册 Note：该选项 **不再受支持，将在未来版本移除**（no longer supported and will be removed in a future release） | #L18609 |
| 启用 Hexcore Cavity 对 Orient | 启用时 `Orient` 组框被禁用 | #L18619 |
| `Create` 的边界处理 | 与空腔包围盒接触的 boundary zones 分离并纳入 cavity domain；要移除 zones 从 global domain 删除；空腔原体网格移除；从 interior zones 提取的 boundary zone 改为 internal 类型 | #L18629 |
| prism base zone 后缀 | 空腔创建时分离的 prism base boundary zones 加后缀 `_cavity-prism:#`，便于在带 prism 层的 hexcore 网格中为设计变更脚本识别并赋 prism growth 设置 | #L18637 |

## 未定项

- 不支持情形仅针对 Hexcore cavity remeshing；不要外推为一般四面体 cavity remesh 也不支持 baffles 或 dead zones（#L18597-#L18599）。
- “未来版本移除”是原文生命周期表述，不表示本版该选项可用性已自动消失（#L18609）。

## 相关

- [[Fluent网格与求解模式切换限制]]：meshing 与 solution 模式之间的网格流转。
- [[Fluent文件IO网格与FluentMeshing限制]]：Fluent Meshing 网格读写限制。
- [[Fluent网格质量评价指标]]：网格质量指标与要求。
- [[Ansys Fluent User's Guide]]：§6.1.7.2 原文。
