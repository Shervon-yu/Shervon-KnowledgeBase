---
type: concept
title: FluentPEMFC电气系统设置-三种方式速查
question: Fluent PEMFC 的 Electrical System Setup 三种方式分别如何确定外端子电势边界，哪两种会忽略边界条件对话框中的 UDS-0 设置？
description: 依据 §32.1.6.1：Set Up in B.C. Panels 使用各边界条件面板的 UDS-0；Specify Total Voltage/Current 会忽略面板 UDS-0，自动把阳极端子设为 0 V，并在阴极端分别施加固定总电压或由总电流/电解质投影面积得到的恒定电流密度。
aliases: [PEMFC Electrical System Setup, PEMFC总电压总电流设置, PEMFC外电路设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.6.1
    lines: "#L98958-#L98976"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]", "[[FluentPEMFC外部端子边界-阳极接地与阴极符号]]", "[[Fluent燃料电池电解模型-报告面积与电池电压口径]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC电气系统设置-三种方式速查

> 覆盖：《Ansys Fluent User's Guide》§32.1.6.1（#L98958-#L98976）

## 查询对象与口径

本表只回答 **PEM Fuel Cell Model → Model 选项卡 → Electrical System Setup** 三种方式如何给外端子电势 UDS-0 施加边界，以及是否还读取普通边界条件对话框里的 UDS-0 值。PEMFC 的阳极端面始终需在 UDS-0 上锚定为零（见外部端子页）。

## 键值表

| Electrical System Setup 方式 | 如何确定外端子电势边界 | 是否忽略 B.C. 面板中的 UDS-0 | 出处 |
|:--|:--|:--|:--|
| Set Up in B.C. Panels | 使用用户在阳极、阴极端子相应边界条件对话框里指定的电势边界条件 | 否；使用面板里指定的值 | `#L98962-#L98964` |
| Specify Total Voltage | 指定电池或电堆的 **Total Voltage**（V），可输入常数（默认）或表达式；Fluent 自动把阳极端子的电势设为 **0**、阴极端子施加固定值 **Total Voltage** | 是；忽略面板中的 UDS-0 条件 | `#L98966-#L98970` |
| Specify Total Current | 指定电池或电堆产生的 **Total Current**（A），可输入常数（默认）或表达式；Fluent 自动把阳极端子电势设为 **0**，并在阴极端子施加恒定电流密度通量；电流密度 = Total Current ÷ **Electrolyte Projected Area**（在 Reports 选项卡指定） | 是；忽略面板中的 UDS-0 条件 | `#L98972-#L98976` |

## 未定项与边界

- 两种总量方式的原句均写明“can specify … as a constant (default) or expression”；表达式写法另有专章，本页不展开。
- Specify Total Current 使用 Reports 选项卡的 **Electrolyte Projected Area**；面积如何取，见报告面积页。
- 本表属于 §32.1 PEMFC 附加模块。§32.2 的 Fuel Cell and Electrolysis 报告口径与电解符号约定不同，不可直接套用。
- §32.1.6.1 未给出总电流/总电压的正负号约定；不要拿 §32.2 的电解模式说明替换这里的 PEMFC 规则。

## 相关

- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：Model 选项卡其余选项与默认。
- [[FluentPEMFC外部端子边界-阳极接地与阴极符号]]：报告与面板边界页中阳极接地和阴极 UDS-0 符号要求。
- [[Fluent燃料电池电解模型-报告面积与电池电压口径]]：§32.2 的投影面积与电池电压定义，可对照差异。
- [[Ansys Fluent User's Guide]]：原书 §32.1.6.1。
