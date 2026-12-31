---
type: concept
title: Fluent燃料电池电解模型-电解模式电压电流符号约定
question: Fluent 的 Fuel Cell and Electrolysis 模型在阳极/阴极与电压符号上采用什么约定，为什么手册称其与耗电电解设备的惯例相反？
description: 依据 §32.2.6.2：耗电设备（如电解槽）惯例把负电压加在阴极侧；Fluent 的 Fuel Cell and Electrolysis 模型反过来把负电压加在阳极侧，让阴极保持正电，原因是电解与燃料电池共用同一套模型框架；手册和界面中 anode/cathode 应按供电器件的惯例解释。
aliases: [Fluent electrolysis voltage sign, 燃料电池电解模型符号约定, Fluent阳极阴极反记法]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.2
    lines: "#L100103-#L100992"
  - book: Ansys Fluent User's Guide
    section: §32.2.6.2
    lines: "#L100389-#L100397"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent燃料电池电解模型-模型选项与默认状态速查]]", "[[Fluent燃料电池电解模型-边界条件与UDS编号]]", "[[FluentPEMFC外部端子边界-阳极接地与阴极符号]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent燃料电池电解模型-电解模式电压电流符号约定

> 覆盖：《Ansys Fluent User's Guide》§32.2.6.2（#L100389-#L100397）

## 单点断言

Fluent 的 Fuel Cell and Electrolysis 模型采用与耗电设备惯例**相反**的电压符号记法：耗电设备（如电解槽）通常把**负电压加在阴极侧**，而该模型把**负电压加在阳极侧、让阴极保持正电**；原因是电解与燃料电池模型共用同一套基础设施，手册与界面中的 “anode”“cathode” 应按**供电设备（power-supplying devices）**的惯例解释（`#L100397`）。

## 原文依据

- §32.2.6.2 在参数说明末尾专门加注：`conventionally, the negative voltage is supplied to the cathode side in power consuming devices such as electrolyzers. Ansys Fluent adopts the inverse notation where the negative voltage is supplied to the anode side whilst cathode remains positively charged.`（`#L100397`）。
- 同段给出的原因是：电解与燃料电池模型共用同一套基础设施（same infrastructure is used for both the electrolysis and fuel cells models）（`#L100397`）。
- 同段结论：本手册与用户界面中 “anode”“cathode” 应按 power-supplying devices 的惯例解释（`#L100397`）。

## 适用范围与边界

- 本页只记录 §32.2 Fuel Cell and Electrolysis 模型的符号/命名约定，不把它扩展为所有 Fluent 电化学模型的统一规则。
- 不要据此自行把 §32.1 PEMFC 附加模块的端子电压符号改写；§32.1.7 另行要求阳极端子 UDS-0 接地、阴极侧 UDS-0 通量符号为负（另页记录）。
- 本段是约定说明，不是可变参数；原文未给出具体电压数值或换算公式。

## 相关

- [[Fluent燃料电池电解模型-模型选项与默认状态速查]]：§32.2 Model 选项与默认。
- [[Fluent燃料电池电解模型-边界条件与UDS编号]]：UDS-0 的外端子边界写法与编号。
- [[FluentPEMFC外部端子边界-阳极接地与阴极符号]]：§32.1 PEMFC 的端子接地与通量符号，注意区分。
- [[Ansys Fluent User's Guide]]：原书 §32.2.6.2。
