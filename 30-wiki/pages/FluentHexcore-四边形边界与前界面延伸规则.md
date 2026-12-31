---
type: concept
title: FluentHexcore-四边形边界与前界面延伸规则
question: 用四边形面初始化 hexcore 网格时默认允许吗，若边界含四边形面有哪两种处理办法？
description: 依据 §7.11.2（P-01）：默认四边形面不允许用于初始化 hexcore 网格；可先用 /boundary/remesh/triangulate 三角化，或启用非一致界面把含 quad 的表面复制并三角重划、自由节点与原表面合并。
aliases: [hexcore四边形, quad boundary hexcore, non-conformals tri]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.11.2
    lines: "#L27477-#L27487"
related: ["[[FluentHexcore-两种Type与BufferPeel层默认值]]", "[[FluentHexcore-Cartesian与Octree选型对照]]", "[[Fluent边界面重划的边界条件与限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentHexcore-四边形边界与前界面延伸规则

> 覆盖：《Ansys Fluent User's Guide》§7.11.2（`#L27477-#L27487`）

## 单点断言

**默认情况下四边形面不允许用于初始化 hexcore 网格**（§7.11.2，`#L27477-#L27479`）。边界含四边形时必须先三角化，或启用非一致界面让四边面复制并三角重划。

## 两种解决法

| 方法 | 操作 | 结果与边界 |
|:--|:--|:--|
| 预先三角化 | 用 `/boundary/remesh/triangulate` 先把四边形面三角化 | 直接满足 hexcore 边界三角面要求（`#L27481`） |
| 启用非一致界面 | 用 `/mesh/non-conformals/controls/enable?` 启用；此时所有含 quad 的表面被复制并以三角面重划 | 三角网格的自由节点与原表面合并；重划方法用 `/mesh/non-conformals/controls/retri-method` 选 `prism`、`quad-split`、`remesh`，默认 `quad-split`（`#L27481-#L27487`） |

## 边界与注意

- 两种办法都会改变边界网格：预三角化影响原表面，非一致界面则产生复制重划后的面；对已有表面质量要求高的模型先备份（Restore Faces 规则见 [[Fluent对象体网格-表面备份与Restore Faces]]）。
- 边界重划的一般限制（连续边 zone 分离、周期面禁区等）见 [[Fluent边界面重划的边界条件与限制]]。

## 相关
- [[FluentHexcore-DefineExtents扩展到域边界流程]]
