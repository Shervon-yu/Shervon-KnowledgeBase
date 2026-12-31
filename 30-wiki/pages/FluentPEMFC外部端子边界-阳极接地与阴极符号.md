---
type: concept
title: FluentPEMFC外部端子边界-阳极接地与阴极符号
question: Fluent PEMFC 模型中阳极与阴极端子的 UDS-0 电势边界如何设置，阴极 UDS-0 通量为什么应取负值？
description: 依据 §32.1.7：阳极端子 UDS-0 必须锚定为零，无论阴极采用总电压还是总电流；阴极端子在 Specified Value 下取电压、在 Specified Flux 下取电流密度 A/m²；因正电荷离开阴极端子，阴极侧 UDS-0 通量应为负。
aliases: [PEMFC terminal boundary conditions, PEMFC阳极接地, PEMFC阴极UDS-0符号]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.7
    lines: "#L99815-#L99885"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC电气系统设置-三种方式速查]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]", "[[Fluent燃料电池电解模型-边界条件与UDS编号]]", "[[FluentPEMFC入口条件计算器-输出用途与多入口拆分]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC外部端子边界-阳极接地与阴极符号

> 覆盖：《Ansys Fluent User's Guide》§32.1.7（#L99815-#L99885）

## 单点断言

PEMFC 仿真中，**阳极端子的电势 UDS-0 必须锚定为接地电压（0）**，无论阴极侧采用总电压还是总电流条件；阴极端子在 `Specified Value` 下把 UDS-0 设为阴极电压（V），在 `Specified Flux` 下设为电流密度（A/m²），且阴极侧 **UDS-0 通量的符号应为负**（`#L99871`、`#L99879-#L99885`）。

## 依据与设置规则

- 在阳极端子的 Wall 对话框 UDS 选项卡，把 Electric Potential（UDS-0）设为 ground voltage（zero）；原文强调，无论想给阴极指定 total voltage 还是 current density 条件，阳极端子的电压都必须锚定为零（`#L99871`）。
- 在阴极端子的 Wall 对话框 UDS 选项卡：采用 `Specified Value` 时，UDS-0 设为阴极电压（V）；采用 `Specified Flux` 时，设为电流密度（A/m²）（`#L99879-#L99883`）。
- 原文注明：阴极侧 UDS-0 通量符号应为负，因为电流（正电荷）正在离开阴极电气端子（`#L99885`）。
- 原表列出的边界输入还包括：入流的质量流率、温度、方向指定方法与各组分质量分数；压出口的现实回流条件；两端子的温度（或已知热流）；详见原文 `#L99817-#L99883`。

## 适用范围与边界

- 上述“阳极端子必须 UDS-0=0”属于 §32.1 PEMFC 附加模块。
- §32.2 的 Fuel Cell and Electrolysis 模型边界条件中，低温 PEMFC 的 UDS 编号不同于这里：其阳极/阴极入口与冷却液入口要求 UDS-2（Water Saturation）=0，而不是本页 §32.1 的 UDS-4（Water Saturation in Channels）=0。
- 本页不代替各入口质量分数、回流条件和热边界的具体取值；原文只给出必要边界类别，未给固定数值。

## 相关

- [[FluentPEMFC电气系统设置-三种方式速查]]：三种电气系统设置方式如何决定是否读取面板 UDS-0。
- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：PEMFC Model 选项卡默认与适用条件。
- [[Fluent燃料电池电解模型-边界条件与UDS编号]]：§32.2 的边界与 UDS 编号对照，注意与 §32.1 不同。
- [[Ansys Fluent User's Guide]]：原书 §32.1.7。
