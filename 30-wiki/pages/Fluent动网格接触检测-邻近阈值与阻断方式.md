---
type: concept
title: Fluent动网格接触检测-邻近阈值与阻断方式
question: Fluent 动网格接触检测如何用 Proximity Threshold 判定接触，Contact Zones 与 Contact Marks 两种流动阻断方式如何选，各自有哪些兼容性限制？
description: 依据 Fluent 2024 R2 §13.6.7，Contact Detection 在面 zone 距离低于 Proximity Threshold 时标记单元；阻断可选 Contact Zones（多孔阻力，全求解器兼容）或 Contact Marks（边界零质量通量、完全阻断，仅压力基，不支持 GG Node Based/QUICK/NITA）；完全阻断推荐 gap model。
aliases: [Contact Detection, 接触检测, Proximity Threshold, Contact Zones, Contact Marks, DEFINE_CONTACT, gap model]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.7
    lines: "#L56825-#L56910"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent六自由度求解器-属性设置与单自由度约束]]", "[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动网格接触检测-邻近阈值与阻断方式

## 单点断言

接触检测用**邻近阈值 Proximity Threshold** 判定：当参与检测的 face zone 之间距离低于该阈值时，其间的单元被标记为接触区——阈值设得越大，触发越早、被标记的单元带越宽（§13.6.7，`#L56825-#L56910`）。

## 设置（Dynamic Mesh → Contact Detection → Settings → Contact Detection 选项卡）

- Face Zones：默认选中全部合格面（动态 zone 类型为 Rigid Body 或 User-Defined 的 wall / 面区域；Stationary 不参与）。
- UDF 下拉：指定接触发生时调用的 DEFINE_CONTACT 函数。
- **必须**给出 Proximity Threshold。
- **Flow Control** 二选一：
  - **Contact Zones**：把被标记单元建成单独 cell zone（默认为多孔介质阻力，也可套用任意 cell zone 条件）；兼容全部求解器；在重网格区域随运动删建开销大，且不实现流动的完全阻断。
  - **Contact Marks**：对被标记区边界施加零质量通量，实现流动完全阻断；仅压力基求解器；不支持 Green-Gauss Node Based 梯度、QUICK 格式与 NITA；不推荐用于有 outflow 边界的压力出口；建议同时开 Solution Stabilization。
- 若目标是**完全阻断**，推荐使用 **gap model**（与 Flow Control 不兼容）。

## Marks 的建立与查看

- Marks 在初始化时建立（稳态与瞬态均如此），瞬态每个时间步更新；Update Contact Marks 按钮可不重新初始化立即刷新。
- 默认不渲染 Marks；需用文本命令开启后，在 Contours 中选 Cell Info → Contact Cell Mark 显示（选项里取消 Node Values）。
- 标记范围由阈值、参与的面 zone 与局部网格尺寸共同决定。

相关：[[Fluent六自由度求解器-属性设置与单自由度约束]]、[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
