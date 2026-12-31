---
type: concept
title: FluentVBM场变量-15项单元变量清单
question: Fluent VBM 提供多少个场变量，它们是单元变量还是节点变量、在哪些单元中计算，包含哪些气动/几何量？
description: §18.7：VBM 对全域每单元提供 15 个 cell-based 数据场，作为 node variables 不会正确显示，且仅在附着于 actuator disks 的单元中计算；包括半径、入射速度、桨距、弦长、Re/Ma、AoA、cl/cd、三向瞬时力与 X/Y/Z 时间平均力。
aliases: [VBM Field Variables, Table 18.2, VBM Radius, VBM AoA, VBM Force]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §18.7 VBM Field Variables
  lines: "#L69204-#L69234"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentVBM旋翼输入-默认参数与保存口径]]", "[[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]]", "[[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVBM场变量-15项单元变量清单

## 计数与显示口径

- VBM 对整个计算域中的每个单元提供 **15 个 VBM 数据场**（§18.7 #L69206）。
- 这些变量是 **cell-based（单元变量）**，作为 node variables（节点变量）显示不会正确（#L69206）。
- 它们只在**附着于 actuator disks 的单元**中计算（#L69206）。
- 场变量可按 Table 18.2 的标签在后处理中选择（#L69208-#L69233）。

## 变量清单（Table 18.2）

| 序号 | Variable Name | Description |
|---|---|---|
| 1 | VBM Radius | 半径（Radius） |
| 2 | VBM Incident Velocity | 气流相对入射速度（relative incident velocity） |
| 3 | VBM Pitch Angle | 有效桨距角（定义见 Blade Pitch） |
| 4 | VBM Chord | 叶片弦长 |
| 5 | VBM Reynolds Number | Reynolds 数 |
| 6 | VBM Mach Number | Mach 数 |
| 7 | VBM AoA | 迎角（angle of attack） |
| 8 | VBM cl | 升力系数 |
| 9 | VBM cd | 阻力系数 |
| 10 | VBM Normal Force | 瞬时旋翼力的法向分量 |
| 11 | VBM Tangential Force | 瞬时旋翼力的切向分量 |
| 12 | VBM Radial Force | 瞬时旋翼力的径向分量 |
| 13 | VBM X-Force | 时间平均力的 x 分量 |
| 14 | VBM Y-Force | 时间平均力的 y 分量 |
| 15 | VBM Z-Force | 时间平均力的 z 分量 |

## 边界

- 前 12 项中力分量是**瞬时**旋翼力，后三项 X/Y/Z-Force 是**时间平均**力，二者不可混用（#L69228-#L69233）。
- 场变量只存在于作动盘附着单元，不应期待在远离盘的流场单元中有有效 VBM 值（#L69206）。

## 相关

- [[FluentVBM旋翼输入-默认参数与保存口径]]
- [[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]]
- [[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]]
- [[Ansys Fluent User's Guide]]
