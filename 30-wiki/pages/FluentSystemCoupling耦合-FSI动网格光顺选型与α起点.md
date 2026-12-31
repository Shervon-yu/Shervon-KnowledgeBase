---
type: concept
title: FluentSystemCoupling耦合-FSI动网格光顺选型与α起点
question: FSI 动网格中扩散光顺、线弹性光顺与 RBF 光顺如何选，扩散参数 α 的起点、边界层网格与平滑参考位置各在何时用？
description: 依据用户指南 §49.6.2，说明一般推荐基于扩散的光顺与边界距离扩散函数、α=1.5 起点、边界层变形时增大 α，以及大切向位移或非 FSI 边界抖动时改用线弹性/RBF 并设 unspecified、不需重划时可选 From Reference Position。
aliases: [FSI smoothing, diffusion smoothing alpha, linearly elastic, RBF smoothing, smoothing from reference position]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.6.2
    lines: "#L133426-#L133765"
related: ["[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]", "[[FluentSystemCoupling耦合-FSI重划长度尺度与判据口径]]", "[[FluentSystemCoupling耦合-FSI接触检测设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-FSI动网格光顺选型与α起点

> 覆盖：《Ansys Fluent User's Guide》§49.6.2 Dynamic Mesh Settings（`#L133426-#L133765`）。

## 选择任务与约束

FSI 中流体网格随边界位移，光顺方法决定位移如何扩散到流场内部并守住网格质量（`#L133426-#L133765`）。

## 候选×准则对照

| 候选/设置 | 适用与取值 |
|:--|:--|
| 基于扩散的光顺（diffusion-based，配合 boundary-distance diffusion function） | 一般推荐的起点；扩散参数 **α=1.5 是好的起点**，可把运动吸收到远场网格（`#L133426-#L133765`） |
| 增大扩散参数 α | 边界层网格发生变形时，进一步增大 α 可把网格保留在运动边界附近（`#L133426-#L133765`） |
| Smoothing From Reference Position | 不需要重划网格时可选，尤其适用于周期性运动（`#L133426-#L133765`） |
| 线弹性光顺或 RBF 光顺（并把非 FSI 边界的 geometry definition 设为 unspecified） | FSI 边界与非 FSI 边界（如出口）相交、且 FSI 运动有大切向分量（如热应力位移）时：扩散光顺会让非 FSI 边界节点停在原表面，造成网格抖动；改用此法（例外分支）（`#L133426-#L133765`） |

## 推荐分支与数值

- 默认先试扩散光顺 + 边界距离扩散函数，α 从 1.5 起调。
- 周期运动且不重划 → Smoothing From Reference Position；切向大位移且与非 FSI 边界相交 → 线弹性/RBF + unspecified。
- 是否还需重划及长度尺度见 [[FluentSystemCoupling耦合-FSI重划长度尺度与判据口径]]。

## 验证与检查要求

- 检查动边界附近网格质量与边界层是否变形过度；不行时按 [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]] 分支处理。
- 时间步与迭代由 SC 控制，参见 [[FluentSystemCoupling耦合-Fluent侧设置要点]]。

## 相关

- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：症状到对策的总树。
- [[FluentSystemCoupling耦合-FSI重划长度尺度与判据口径]]：重划尺度起点。
- [[FluentSystemCoupling耦合-FSI接触检测设置流程]]：接触阻断配套。
