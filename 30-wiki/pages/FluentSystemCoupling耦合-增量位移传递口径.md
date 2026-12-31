---
type: concept
title: FluentSystemCoupling耦合-增量位移传递口径
question: Fluent 从 System Coupling 收到的位移是总量还是增量，每个耦合步第一次耦合迭代收到多少，边界需开什么选项？
description: 依据用户指南 §49.4.3–§49.4.4，说明收到的位移是当前时间步的增量位移（默认首耦合迭代为 0 m），只对开 System Coupling 的 MDM 壁面有效，滑移网格区耦合需让结构侧不旋转网格。
aliases: [incremental displacement, displacement system coupling, sliding mesh displacement]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.4.3–§49.4.4
    lines: "#L133225-#L133355"
related: ["[[FluentSystemCoupling耦合-力与位移的传递定义]]", "[[FluentSystemCoupling耦合-Fluent侧设置要点]]", "[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-增量位移传递口径

> 覆盖：《Ansys Fluent User's Guide》§49.4.3–§49.4.4（`#L133225-#L133355`）。

## 单点断言

Fluent 从 System Coupling 收到的 displacement 数据是**当前时间步的增量位移**（自上一时间步结束以来），且**每个耦合步的第一次耦合迭代**中，若 Fluent 先于或与发送位移的求解器（如 Mechanical）同步求解，收到的位移为 **0 [m]**；该变量只存在于选择了 System Coupling 的 Moving and Deforming Mesh（MDM）选项并构成合法耦合区域的壁面（`#L133225-#L133355`）。

## 依据

- 位移变量仅对开了 System Coupling MDM 的壁面可用（`#L133225-#L133355`）；传力/传热则用 Thermal/System Coupling 开关，见 [[FluentSystemCoupling耦合-Fluent侧设置要点]]。
- 向滑移网格区的壁面传递数据时，要保证耦合的另一方（如 Mechanical）不旋转其网格（在 Mechanical 中用 Rotational Velocity 表示），否则与 Fluent 滑移网格运动叠加出错（`#L133225-#L133355`）。
- 位移按时间步增量累加，与 Fluent 时间步由 System Coupling 控制一致（`#L133356-#L133425`）。

## 适用范围与边界

- 仅说明位移的传递口径；力与压力口径见 [[FluentSystemCoupling耦合-力与位移的传递定义]] 与 [[FluentSystemCoupling耦合-力参考压力设置示例]]。
- 时间步与迭代口径在 [[FluentSystemCoupling耦合-Fluent侧设置要点]] 中列出。

## 相关

- [[FluentSystemCoupling耦合-力与位移的传递定义]]：力矢量公式。
- [[FluentSystemCoupling耦合-Fluent侧设置要点]]：动态网格选项与时间步控制。
- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：位移驱动下的动网格建议。
