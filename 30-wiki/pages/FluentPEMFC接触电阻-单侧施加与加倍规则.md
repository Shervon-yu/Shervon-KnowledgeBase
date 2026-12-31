---
type: concept
title: FluentPEMFC接触电阻-单侧施加与加倍规则
question: Fluent PEMFC 的接触电阻可施加在哪些界面类型上，为什么 porous jump 与 wall/wall-shadow 界面只需在一侧指定？
description: 依据 §32.1.6.7.1：Contact Resistivity 仅施加于 wall 与 porous jump 类型界面；porous jump 及 wall/wall-shadow 界面每面都会施加一次，因此只应在一侧壁面给电阻率，否则界面实际电阻会翻倍；可用 Use First Value for All 复制首项值。
aliases: [PEMFC contact resistivity, PEMFC接触电阻率, PEM界面接触电阻]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.6.7.1
    lines: "#L99556-#L99576"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]", "[[Fluent多孔跃迁边界压降公式与使用要点]]", "[[FluentPEMFC冷却通道-自动混合材料与组分归属]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC接触电阻-单侧施加与加倍规则

> 覆盖：《Ansys Fluent User's Guide》§32.1.6.7.1（#L99556-#L99576）

## 单点断言

PEMFC 的 **Contact Resistivity** 只会施加到 **wall** 与 **porous jump** 类型界面；在 porous jump 和 wall/wall-shadow 界面上，接触电阻率在**每个面**都施加一次，因此只需在界面壁面中的**一侧**指定电阻率，否则界面实际电阻会被加倍（`#L99568`、`#L99572`）。

## 设置规则

1. 在 `PEM Fuel Cell Model` 对话框的 **Advanced** 选项卡，Advanced Setup 选 **Contact Resistivity**（`#L99562`）。
2. 从 `Available Zone(s)` 选择材料界面面区；这些是导电不完善造成电势跳变的界面（`#L99564`）。
3. 为每个指定区域填写 **Resistivity**（`#L99570`）。
4. 若希望所有其他区域沿用第一个所选区域的值，选 **Use First Value for All**（`#L99576`）。

## 依据与边界

- 原文注明接触电阻只对 wall 与 porous jump 两类界面生效（`#L99568`）。
- porous jump 与 wall/wall-shadow 界面会各自在每个面上施加电阻率，故重复设置会使实际电阻加倍（`#L99572`）。
- 本页属于 §32.1 PEMFC 附加模块；§32.2 的 Fuel Cell and Electrolysis 模块也在 Advanced 选项卡提供 Contact Resistivity，界面与加倍提醒见原文 `#L100605-#L100623`，但本页不把两者参数混写。
- 原文没有给出接触电阻率的默认数值或换算公式，本页不补造。

## 相关

- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：PEMFC Model 选项卡。
- [[Fluent多孔跃迁边界压降公式与使用要点]]：porous jump 界面背景。
- [[FluentPEMFC冷却通道-自动混合材料与组分归属]]：同一 Advanced 选项卡下的另一设置。
- [[Ansys Fluent User's Guide]]：原书 §32.1.6.7.1。
