---
type: concept
title: Fluent动态网格事件-类型清单与触发口径
question: Fluent 动态网格事件（Events）如何按时间或曲轴角触发，支持哪些事件类型，各自改变什么，缸内问题的事件周期如何计算？
description: 依据 Fluent 2024 R2 §13.6.8，事件在 Dynamic Mesh→Events 定义，按 At Time（秒）或 At Crank Angle（缸内）触发；缸内每循环定义一次；类型含 Change Zone Type、滑移界面增删、区域激活/停用、时间步长/欠松弛变更、层增删、Execute Command、Replace Mesh 等。
aliases: [Events, 动态网格事件, Event, Change Zone Type, Create Sliding Interface, Change Time Step Size, Replace Mesh, Execute Command]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.8
    lines: "#L56911-#L57150"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent缸内动网格-曲轴转角与活塞运动设置]]", "[[Fluent动态区运动-类型与设置口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动态网格事件-类型清单与触发口径

## 单点断言

动态网格事件让网格与求解设置在指定时刻自动切换：在 Dynamic Mesh → Events... 对话框设置 **At Time（秒）** 或——启用 In-Cylinder 时——**At Crank Angle（曲轴角）**；可先 Preview（给 Start/End Crank Angle 或 Start/End Time 与 Increment）在控制台确认触发时刻（§13.6.8，`#L56911-#L57150`）。

## 触发口径

- 缸内问题只需为一个完整循环定义事件；后续循环在 $\theta_{event}=\theta_c\pm n\theta_{period}$（式 13.30）处执行。
- 可执行的事件数由对话框中的 Number of Events 控制。

## 事件类型（Define... 对话框可选）

| 事件类型 | 作用与限制 |
|:---|:---|
| Change Zone Type | 把 zone 类型改为 wall、interface、interior、fluid 或 solid |
| Copy Zone BC | 把整个 zone 的边界条件复制到另一 zone；不能只复制热条件；启用能量方程时不能在内壁与外壁之间互拷 |
| Activate Cell Zone / Deactivate Cell Zone | 启用/停用计算域；停用的 zone 期间被跳过；只有已停用的 zone 才能被激活 |
| Create Sliding Interface | 指定 Interface Zone 1/2（可各选多个 zone），自动把类型改为 interface；旧同名界面被删并新建；不重叠部分成为独立 wall zone，其运动由 Wall 1/2 Motion 复制自其他动态 zone |
| Delete Sliding Interface | 自动把 interface 改回 wall |
| Change Motion Attribute | 对选定 deforming face zone 启用/停用 smoothing 或 remeshing |
| Change Time Step Size | 以秒给新时间步长；缸内给 Crank Angle Step Size（度），Δt=Δθ_c/Ω_shaft（式 13.31） |
| Change Under-Relaxation Factor | 按事件触发时刻变更欠松弛因子（见原文） |
| Insert Boundary Zone Layer / Remove Boundary Zone Layer | 插入/移除边界 zone 单元层；Base Dynamic Zone 须单侧面，新 cell zone 继承原条件 |
| Insert Interior Zone Layer / Remove Interior Zone Layer | 插入/移除内部 zone 单元层；须给新内部面名（Internal Zone 1/2），用 Side Dynamic Zone 的圆柱原点与轴向隐式确定切平面 |
| Insert Cell Layer / Remove Cell Layer | 须处于分层适用区域，给 Adjacent Dynamic Face Zone 与 Direction Parameter |
| Execute Command | 执行命令串或宏名；若命令存文件须注意自动编号（见 Fluent动态网格事件-类型清单与触发口径 的 Execute Command 说明及 Execute Commands 页） |
| Replace Mesh | 用指定 Mesh File 替换网格，可选 Interpolate Data Across Zones |
| Inert EGR Reset / Diesel Unsteady Flamelet Reset | 重置 Inert EGR 或柴油非定常火焰面数据（后者仅多火焰面模型） |

事件定义可通过 Write.../Read... 导入导出为事件文件。

相关：[[Fluent缸内动网格-曲轴转角与活塞运动设置]]、[[Fluent六自由度求解器-属性设置与单自由度约束]]、[[Fluent动态区运动-类型与设置口径]]。
