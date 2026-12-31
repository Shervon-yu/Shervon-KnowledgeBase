---
type: concept
title: Fluent燃料电池电解模型-边界条件与UDS编号
question: Fluent 的 Fuel Cell and Electrolysis 模型对阳/阴极入口、冷却液入口、压出口与电极端子分别要求哪些边界条件，低温 PEMFC 入口的 UDS 编号是什么？
description: 依据 §32.2.8：阳极、阴极与冷却液入口须给质量流率、温度、方向与组分质量分数，冷却通道开启时气相入口冷却液质量分数为 0，冷却液入口为 1，三种入口均要求 UDS-2（Water Saturation）=0；压出口给现实回流条件；阳极端子 UDS-0 接地，阴极端子按恒压设电压或按恒流设电流密度通量且符号为负。
aliases: [Fuel Cell Electrolysis boundary conditions, 燃料电池电解模型边界条件, 燃料电池UDS-2]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.2
    lines: "#L100103-#L100992"
  - book: Ansys Fluent User's Guide
    section: §32.2.8
    lines: "#L100749-#L100809"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent燃料电池电解模型-模型选项与默认状态速查]]", "[[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]", "[[FluentPEMFC外部端子边界-阳极接地与阴极符号]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent燃料电池电解模型-边界条件与UDS编号

> 覆盖：《Ansys Fluent User's Guide》§32.2.8（#L100749-#L100809）

## 单点断言

§32.2 Fuel Cell and Electrolysis 模型的阳极入口、阴极入口与冷却液入口都要求把 **UDS-2（Water Saturation）设为 0**；若启用冷却通道，阳极/阴极气相入口的冷却液质量分数必须为 0，冷却液入口的冷却液质量分数为 1；所有压出口给现实回流条件；阳极端子 UDS-0 接地为 0，阴极端子按恒压或恒流通量设置，且阴极侧 UDS-0 通量为负（`#L100749-#L100809`）。

## 边界条件对照表

| 边界 | 必设内容 | 出处 |
|:--|:--|:--|
| Anode Inlet | 质量流率、温度、方向指定方法、质量分数（例如 h2、h2o）；若冷却通道启用，coolant 质量分数设为 0；**UDS-2（Water Saturation）=0** | `#L100753-#L100765` |
| Cathode Inlet | 质量流率、温度、方向指定方法、质量分数（例如 o2、h2o、n2）；若冷却通道启用，coolant 质量分数设为 0；**UDS-2（Water Saturation）=0** | `#L100767-#L100779` |
| Coolant Inlet（若有） | 质量流率、温度、方向指定方法、coolant 质量分数=1；**UDS-2（Water Saturation）=0** | `#L100781-#L100791` |
| Pressure Outlets（全部） | 现实回流条件（realistic backflow conditions） | `#L100793-#L100795` |
| Terminal Anode | 温度（或已知热流）；**UDS-0（electric potential）设为接地电压** | `#L100797-#L100801` |
| Terminal Cathode | 温度（或已知热流）；若求恒定电压，UDS-0 设为阴极电压；若求恒定电流，UDS-0 通量设为电流密度（A/m²）；阴极侧 UDS-0 通量符号为负 | `#L100805-#L100809` |

## 编号差异与边界

- **UDS-2 ≠ §32.1 的 UDS-4**：在 §32.2 的低温 PEMFC 模型里，入口要求 UDS-2（Water Saturation）=0；§32.1 PEMFC 附加模块则要求气体入口及冷却液入口的 UDS-4（Water Saturation in Channels）=0。不要把两套 UDS 编号互换。
- 本页只写 §32.2.8 的边界类别与必设值；具体质量流率、温度、质量分数数值属于算例输入，手册未给默认值，不补造。
- 端子符号与 §32.2.6.2 的“阳极侧负电压”约定相关，见符号约定页；§32.2.7 的电流收集器 UDS-0 激活规则另页记录。

## 相关

- [[Fluent燃料电池电解模型-模型选项与默认状态速查]]：Model 分支与选项。
- [[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]：UDS-2 水饱和度的后处理归属。
- [[FluentPEMFC外部端子边界-阳极接地与阴极符号]]：§32.1 的端子边界与 UDS-4 入口对照。
- [[Ansys Fluent User's Guide]]：原书 §32.2.8。
