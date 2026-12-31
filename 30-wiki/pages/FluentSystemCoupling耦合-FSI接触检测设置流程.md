---
type: concept
title: FluentSystemCoupling耦合-FSI接触检测设置流程
question: Fluent–Mechanical 流固耦合中接触检测（流动阻断）按什么顺序在 Fluent 与 Mechanical 两侧对齐设置，怎样验证接触标记？
description: 依据用户指南 §49.6.1，先测出阻断流动所需间距、在 Fluent 以 proximity threshold 设接触检测容差并选 contact numerics 阻断标记单元，再在 Mechanical 设匹配 offset，并给出显示/验证接触标记的方法。
aliases: [contact detection FSI, proximity threshold, contact numerics, contact markings]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.6.1
    lines: "#L133426-#L133765"
related: ["[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]", "[[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]", "[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-FSI接触检测设置流程

> 覆盖：《Ansys Fluent User's Guide》§49.6.1（`#L133426-#L133765`）。

## 目标与前提

让流体侧“两表面靠近即阻断流动/限位”与结构侧“运动边界被周围表面限制偏移”互相配合，避免压扁网格且无需改几何或网格（`#L133426-#L133765`）。

## 有序步骤

1. 在 Fluent 中确定阻断流动所需距离（可能需要先做单向 FSI，测试运动边界靠多近而不折叠网格）（`#L133426-#L133765`）。
2. 把 Fluent 的 **contact detection tolerance 设为该 proximity threshold**（接触检测设置：在此距离内的单元被标记承受流动阻力）（`#L133426-#L133765`）。
3. 选择流动控制方法：Ansys 推荐 **contact numerics**——在两个或多个面之间设定的 proximity threshold 内标记单元并阻断这些单元的流动；也可用 contact marks 或 contact zones 配合流动控制设置（`#L133426-#L133765`）。
4. 在 Mechanical 侧设置匹配的 offset（Geometric Modification），把运动边界限制在距周围表面一定距离处，从而在该空腔施加流动堵塞，并使两侧偏移对应（`#L133426-#L133765`）。
5. 渲染并检查接触标记：用 Fluent TUI 命令（specify contact cells rendered，原文命令填空/OCR 不全）；在 Contours 对话框看 Contours of → Cell Info → Contact Markings，Options 里清除 Node Values；需要调节输出详细度时用相应 TUI（`#L133426-#L133765`）。

## 完成判据与注意

- 两侧阈值/偏移需对齐；不进行几何/网格修改，只基于同一几何施加距离判据（`#L133426-#L133765`）。
- 若出现网格折叠/发散，参见 [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]] 的分支。

## 相关

- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：病态排查总树。
- [[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]：光顺与重划配套。
- [[FluentSystemCoupling耦合-单向FSI生成CDAT前置步骤]]：单向试算前置。
