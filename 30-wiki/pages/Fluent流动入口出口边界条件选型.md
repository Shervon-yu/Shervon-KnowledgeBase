---
type: concept
title: Fluent流动入口出口边界条件选型
question: Fluent 的 12 种流动入口/出口边界条件各用于什么情况，按可压缩性、已知量、是否允许回流应该选哪一种？
description: Fluent 的 12 种流动出入口边界速查：速度入口给速度与标量；压力入口给总压；质量流量入口用于可压缩流；压力出口给静压且回流时收敛常优于 outflow；压力远场仅可压缩；outflow 不用于可压缩流；inlet/outlet vent 用损失系数，intake/exhaust fan 用压升，degassing 仅 Eulerian 两相液-气。
aliases: [流动边界条件选型, flow boundary conditions, 入口出口BC]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: "§7.4（整节）"
    lines: "#L43575-#L47427"
  - book: Ansys Fluent User's Guide
    section: §7.4.1–§7.4.2
    lines: "#L43661-#L43696"
related: ["[[Fluent入口湍流参数估算公式]]", "[[Fluent壁面热边界条件类型与输入项速查]]", "[[Fluent多孔跃迁边界压降公式与使用要点]]", "[[Fluent单元区与边界区类型分类及改型规则速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent流动入口出口边界条件选型

> 覆盖：《Ansys Fluent User's Guide》§7.4（#L43575-#L47427）中的 §7.4.1–§7.4.2（#L43661-#L43696）

## 选择任务与约束

Fluent 共提供 12 种用于流动入口与出口的边界 zone 类型（《Ansys Fluent User's Guide》§7.4.2 #L43669）。选择取决于：流场是否可压缩、入口已知的是速度/总压/质量流量、出口是否关心静压或回流、是否用简化风机/通风口模型（#L43671-#L43695）。

## 候选×准则对照

| 边界条件 | 定义什么/适用前提 | 关键限制或优势 | 出处 |
|:---|:---|:---|:---|
| Velocity Inlet 速度入口 | 入口边界的速度与标量性质 | 不可压缩流中由它固定质量流量 | §7.4.2 #L43673、#L43677 |
| Pressure Inlet 压力入口 | 入口总压及其他标量 | 适用可压缩与不可压缩流 | §7.4.2 #L43675；§7.4.3 #L43887 |
| Mass-Flow Inlet 质量流量入口 | 可压缩流中给定入口质量流量，并给其他入口标量 | 不可压缩流中没必要用它（密度恒定，速度入口已固定质量流量） | §7.4.2 #L43677 |
| Pressure Outlet 压力出口 | 出口静压，回流时还给其他标量变量 | 迭代中发生回流时，用它替代 outflow 常带来更好收敛 | §7.4.2 #L43679 |
| Pressure Far-Field 压力远场 | 用自由流马赫数与静条件模拟无穷远自由流可压缩流 | 仅可压缩流可用 | §7.4.2 #L43681 |
| Outflow 出流 | 出口速度和压力在求解前未知；近似充分发展流，除压力外所有流动变量流向梯度为零 | 不适用于可压缩流计算 | §7.4.2 #L43683 |
| Inlet Vent | 入口通风口：给定损失系数、流向、环境（入口）总压与总温 | 无限薄，压降 ∝ 动压头 | §7.4.2 #L43685；§7.4.7 #L44802 |
| Intake Fan | 外部进气风扇：给定压升、流向、环境（进气）总压与总温 | 无限薄，压升为通过风扇速度的函数 | §7.4.2 #L43689；§7.4.8 #L44826 |
| Outlet Vent | 出口通风口：给定损失系数与环境（排放）静压、温度 | 损失系数经验给出 | §7.4.2 #L43691 |
| Exhaust Fan | 外部排气风扇：给定压升与环境（排放）静压 | 压升为速度函数 | §7.4.2 #L43693 |
| Degassing 脱气 | 允许分散气泡逃逸、连续液相不逃逸的自由表面 | 仅 Eulerian 多相模型的液-气两相流可用；典型用于鼓泡塔省去液面上部区域 | §7.4.2 #L43695 |

## 推荐分支

- 入口给速度（或不可压缩流需要固定质量流量）→ Velocity Inlet；入口给总压 → Pressure Inlet；可压缩流入给定质量流量 → Mass-Flow Inlet（#L43673-#L43677）。
- 出口要先给静压，或迭代中可能出现回流 → Pressure Outlet；出口充分发展且可压缩性无关 → Outflow；无穷远来流可压缩 → Pressure Far-Field（#L43679-#L43683）。
- 用集总通风口/风扇简化 → 按是否指定损失系数（vent）或压升（fan）选 Inlet/Outlet Vent、Intake/Exhaust Fan（#L43685-#L43693）。
- 两相 Eulerian 气泡柱要隐去液面上方 freeboard → Degassing（#L43695）。

## 验证与检查要求

- 其余 12 类之外的风扇/散热器/多孔跳变等内部面或特殊类型见 [[Fluent单元区与边界区类型分类及改型规则速查]]。
- 各类流动边界内的湍流量指定按 [[Fluent入口湍流参数估算公式]] 的公式换算（§7.4.2.1 #L43697-#L43699）。

## 相关

- [[Fluent入口湍流参数估算公式]]
- [[Fluent壁面热边界条件类型与输入项速查]]
- [[Fluent多孔跃迁边界压降公式与使用要点]]
- [[Fluent单元区与边界区类型分类及改型规则速查]]
- [[Ansys Fluent User's Guide]]
