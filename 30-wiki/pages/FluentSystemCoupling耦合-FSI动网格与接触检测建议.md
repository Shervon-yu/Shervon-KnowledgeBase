---
type: concept
title: FluentSystemCoupling耦合-FSI动网格与接触检测建议
question: Fluent-Mechanical 流固耦合中动网格处病态（网格折叠、边界层棱柱畸变、交界处发散等）时按什么分支检查与选对策，接触检测如何与结构侧对齐？
description: 依据用户指南 §49.6，按症状给出分支：光顺与重划选项、接触检测对齐阈值与接触标记/接触区阻断、网格折叠与发散时的对策，并给出 Fluent 端推荐流程。
aliases: [FSI dynamic mesh recommendations, contact detection, FSI mesh folding, 流固耦合建议]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.6
    lines: "#L133426-#L133765"
related: ["[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[FluentSystemCoupling耦合-单向FSI生成CDAT前置步骤]]", "[[FluentSystemCoupling耦合-FSI接触检测设置流程]]", "[[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]", "[[FluentSystemCoupling耦合-FSI重划长度尺度与判据口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-FSI动网格与接触检测建议

> 覆盖：《Ansys Fluent User's Guide》§49.6（`#L133426-#L133765`）；子页：[[FluentSystemCoupling耦合-单向FSI生成CDAT前置步骤]]、[[FluentSystemCoupling耦合-FSI接触检测设置流程]]、[[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]、[[FluentSystemCoupling耦合-FSI重划长度尺度与判据口径]]。

## 入口症状

FSI 耦合步中流体网格折叠/负体积、动边界附近边界层棱柱畸变、交界面与非 FSI 边界（如出口）相交处网格抖动、耦合求解发散或压扁（`#L133426-#L133765`）。

## 分支表：症状 → 检查 → 处置

| 症状/问题 | 原因/检查 | 处置/下一步 |
|:--|:--|:--|
| 网格折叠或网格被压扁 | 运动边界与周围表面间隙过小；光顺无法吸收位移 | 用接触检测并在流侧阻断流动（见接触检测流程）；缩时间步、增每步迭代；改用线弹性或 RBF 光顺；必要时重划网格（[[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]） |
| 近壁棱柱层畸变 | 边界层网格随 FSI 边界变形；是否需要持续边界层分辨 | 启用边界层光顺或改用重叠网格（若适用）；否则对变形区重划（参见原文 §49.6.2 列出的适用情形） |
| 非 FSI 边界上网格抖动（如出口与 FSI 边界相交，FSI 位移具有大切向分量如热应力） | 扩散光顺使非 FSI 边界节点停留在原表面 | 改用线弹性或 RBF 光顺，并把非 FSI 边界几何定义设为 unspecified（或选 Smoothing From Reference Position 的情形见光顺页） |
| 接触处解发散 | 流动阻塞设定过陡或网格质量骤降 | 采取逐步/缓和阻断（block-off）并检查接触设置；缩时间步与加密迭代 |
| 单向 FSI 连接 Mechanical 后找不到 CFD 表面 | 未生成 CDAT 文件 | 连接前先在 Fluent 跑 1 次迭代（[[FluentSystemCoupling耦合-单向FSI生成CDAT前置步骤]]） |

## 接触检测对齐分支

- 流侧 Fluent 接触检测（proximity threshold）与结构侧 Mechanical offset 用同一几何对应设置；Fluent 端推荐用 **contact numerics**（标记距离阈值内的单元并阻断其流动）；详见 [[FluentSystemCoupling耦合-FSI接触检测设置流程]]。

## 停止与边界

- 所有光顺/重划均须与时间步、接触设置配套；结果正确性依赖 SC 侧时间步控制（见 [[FluentSystemCoupling耦合-Fluent侧设置要点]]）。
- 大位移 FSI 首选双精度与解的稳定性控制（`#L133356-#L133425`）。

## 相关

- [[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]：扩散/线弹性/RBF 与 α=1.5 起点。
- [[FluentSystemCoupling耦合-FSI重划长度尺度与判据口径]]：重划长度尺度建议。
- [[FluentSystemCoupling耦合-FSI接触检测设置流程]]：接触设置步骤。
