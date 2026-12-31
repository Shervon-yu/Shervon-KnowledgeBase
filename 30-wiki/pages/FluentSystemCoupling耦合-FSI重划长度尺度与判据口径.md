---
type: concept
title: FluentSystemCoupling耦合-FSI重划长度尺度与判据口径
question: FSI 动网格重划中最小与最大长度尺度 Lmin、Lmax 的建议起点是多少，何时需要结合光顺与网格质量判据判断是否重划？
description: 依据用户指南 §49.6.2，说明重划长度尺度 Lmin 与 Lmax 的建议起点分别为 0.4Lmin 与 1.4Lmax 量级（原文写法），并提示重划须与光顺选型、接触检测配套使用。
aliases: [FSI remeshing length scale, Lmin Lmax, remeshing settings FSI]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.6.2
    lines: "#L133426-#L133765"
related: ["[[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]", "[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]", "[[FluentSystemCoupling耦合-FSI接触检测设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-FSI重划长度尺度与判据口径

> 覆盖：《Ansys Fluent User's Guide》§49.6.2（`#L133426-#L133765`）。

## 单点断言

FSI 动网格重划时，最小长度尺度（Lmin）与最大长度尺度（Lmax）的**推荐起点**是 **0.4Lmin 与 1.4Lmax** 这一量级（原文写法为 0.4Lmin 与 1.4Lmax；含义是按原网格局部长度尺度缩小/放大区间设定重划判据）（`#L133426-#L133765`）。

## 依据

- 重划只在光顺无法维持网格质量时介入；是否重划取决于 FSI 位移幅度、是否保留边界层与是否发生网格折叠（`#L133426-#L133765`）。
- 光顺选型（扩散/线弹性/RBF、Smooth From Reference Position、α=1.5 起点）见 [[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]。
- 接触检测（proximity threshold 与 contact numerics）与重划/光顺配合，见 [[FluentSystemCoupling耦合-FSI接触检测设置流程]]。

## 适用范围与边界

- 本页只给长度尺度起点；网格折叠、棱柱层畸变、耦合发散的排查见 [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]。
- Fluent 侧时间步与迭代受 SC 控制，见 [[FluentSystemCoupling耦合-Fluent侧设置要点]]。

## 相关

- [[FluentSystemCoupling耦合-FSI动网格光顺选型与α起点]]：先光顺、后重划的选型。
- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：总排查树。
- [[FluentSystemCoupling耦合-FSI接触检测设置流程]]：接触阻断步骤。
