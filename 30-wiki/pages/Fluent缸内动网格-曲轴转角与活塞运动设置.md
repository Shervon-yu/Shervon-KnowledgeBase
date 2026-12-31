---
type: concept
title: Fluent缸内动网格-曲轴转角与活塞运动设置
question: Fluent 缸内（In-Cylinder）动网格如何由曲轴转角驱动，piston-full 与 piston-limit 如何选，最小气门升程与气门开闭如何设置，缸内输出包含哪些量？
description: 依据 Fluent 2024 R2 §13.6.4，In-Cylinder 选项设 Crank Shaft Speed、Starting Crank Angle、Crank Period 与 Crank Angle Step Size（默认 0.5°）；piston-full 按式 13.25 给活塞位置；piston-limit 用于分层区截止；最小气门升程防压扁，气门开闭靠事件增删滑移界面。
aliases: [In-Cylinder, 缸内动网格, piston-full, piston-limit, 曲轴转角, 气门升程, 缸内输出]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.4
    lines: "#L56431-#L56702"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动态网格事件-类型清单与触发口径]]", "[[Fluent动态分层-分裂坍塌判据与适用条件]]", "[[Fluent六自由度求解器-属性设置与单自由度约束]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent缸内动网格-曲轴转角与活塞运动设置

## 单点断言

缸内选项用于瞬态内燃机类网格：在 Dynamic Mesh 任务页勾选 **In-Cylinder** 并在 Options 的 In-Cylinder 选项卡输入 **Crank Shaft Speed、Starting Crank Angle、Crank Period**（用于流动时间↔曲轴角换算）与 **Crank Angle Step Size**（按曲轴角推进的时间步长，默认 **0.5°**）（§13.6.4，`#L56433`）。

## 活塞运动（`#L56441-#L56467`）

- 内置函数 **piston-full** 在 Rigid Body Motion 的 Motion UDF/Profile 中选用，给活塞位置随曲轴角变化；需输入 Crank Radius（曲柄半径 $r_c$，曲轴中心到曲柄销中心距离）、Connecting Rod Length $L$、可选 Piston Pin Offset $x_{offset}$（相对曲轴轴线与活塞运动方向所定平面的垂直偏移；符号按几何与转向确定，图 13.53）。
- 活塞位置 $p_s=\sqrt{(r_c+L)^2-x_{offset}^2}-r_c\cos\theta_c-\sqrt{L^2-(r_c\sin\theta_c+x_{offset})^2}$（式 13.25）；$\theta_c=\theta_s+t\Omega_{shaft}$（式 13.26）。
- 上止点 TDC 处 $p_s=0$（无偏置时 $\theta=0$；正偏置时在到达 0° 之前）；下止点 BDC 为正值，无偏置时 $p_s=2r_c$，非零偏置（正或负）时大于 $2r_c$。
- 限制：$\nu_{lift}=\max(\nu_{lift}^c,\nu_{lift}^{min})$、$p_s=\min(p_s^c,p_s^{min})$（式 13.27）——Minimum Valve Lift 与 Piston Stroke Cutoff 保证非负/上限；$p_s^{min}$ 用于控制缸内分层开始。

## 拓扑与运动属性（§13.6.4.1.1–13.6.4.1.4，`#L56581-#L56701`）

- 需考虑：体网格更新所需的网格拓扑；气门与活塞面的运动/几何属性；进排气门开闭；事件序列。
- 典型拓扑（2D 五面顶燃烧室示例）：气门上方与活塞顶上方由移动面扫过的区域用**动态分层**（棱柱单元：2D 四边形 / 3D 多面体、六面体、楔形）；燃烧室用**重网格**区（三角单元），阀门/活塞边界运动经光顺传给内部节点，超准则自动重网格，缸壁和连接分层区的滑移界面上的变形面也按 min/max 长度重网格；进排气道可用三角或四边形且为静止区；活塞/气门分层区与燃烧室/气道共形处不需滑移界面，但**气门上方分层区与燃烧室重网格区之间须用滑移界面**连接。
- 活塞接近 TDC→BDC：活塞邻接分层区随活塞运动到距 TDC 某截止距离后停止，活塞面继续到 BDC，活塞面与静止分层区相对运动 → 按理想层高触发加层；用内置 **piston-limit**（Motion UDF/Profile）定义活塞上方分层区受限运动（示例 r_c=40 mm、L=140 mm、截止 25 mm from TDC）。
- 气门运动用 profile 给升程随曲轴角变化：字段须含 angle（度）与 lift（米）；Fluent 期望 angle、lift 字段；升程 0=全关、最大=全开；还需在 Dynamic Mesh Zones 指定每个面的运动方向（负方向单位矢量）。面中心按 $\vec x=\vec x_{ref}-l\vec e_{axis}$（式 13.28）更新（$l$ 为相对参考位置的气门或活塞距离，$\vec e_{axis}$ 为运动方向单位矢量，按负方向给出）。
- **气门开闭**（§13.6.4.1.4）：网格拓扑全模拟不变，故不允许气门完全闭合压成扁单元；在 In-Cylinder 选项卡设 **Minimum Valve Lift**（示例 0.1 mm），升程低于它时自动停气门运动；实际"关闭"通过事件删除燃烧室与气门分层区间的滑移界面（界面变 wall 封缝）；"打开"用反向过程（Create Sliding Interface）恢复连接。事件定义见 [[Fluent动态网格事件-类型清单与触发口径]]。

## 缸内输出（`#L56471-#L56575`）

- 勾选 Write In-Cylinder Output 并 Output Controls...：In-Cylinder Data Write Frequency（时间步间隔，不可为 0 以完成设置）；Swirl Center Method：center of gravity（默认，取所选 cell zones 重心）、fixed（手填涡心坐标）、user-defined（编译 UDF）；Cell Zones 选择参与 swirl/tumble 计算的区域；Swirl Axis 默认 (0,1,0)，Tumble Axis 默认 (0,0,1)（仅 3D），Cross Tumble Axis 默认 (1,0,0)（仅 3D）；File Name 默认 case 名+.txt。
- swirl 描述绕气缸轴环流；tumble 绕垂直于气缸轴、正交于 swirl 的轴环流。
- 输出列（8 列）：CA（曲轴角）、m（所选区全流体质量）、L（相对涡心的流体角动量矢量）、|L|（角动量大小）、(L·sa)、(L·ta)、(L·cta)（与三轴点积）、I_sa/I_ta/I_cta（绕三轴的转动惯量）。

相关：[[Fluent滑移网格-动态网格更新方法与适用选择]]、[[Fluent动态网格事件-类型清单与触发口径]]、[[Fluent动态分层-分裂坍塌判据与适用条件]]。
