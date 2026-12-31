---
type: concept
title: FluentSOFC未解析电解质模型-电流密度与UDM解读规则
question: Fluent SOFC with Unresolved Electrolyte 模型默认定义了哪些 UDM 与 UDS，界面电流密度与单元中心电流密度在守恒性上有何区别，后处理时怎样选用？
description: 依据 §32.3.4：UDM-0 为界面电流密度（守恒通量，电解质面积分等于总电流）；UDM-4~6 为单元中心电流密度分量，不守恒，可能与 UDM-0 值不一致；UDM-7/8 为线性化量、UDM-10/11 为分解的活化极化；默认仅 UDS-0 电势，后处理用对应场变量或导出 .cdat。
aliases: [SOFC UDM, SOFC current density postprocessing, SOFC Interface Current Density, SOFC UDS-0]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.3
    lines: "#L100993-#L101445"
  - book: Ansys Fluent User's Guide
    section: §32.3.4
    lines: "#L101149-#L101193"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]", "[[FluentSOFC未解析电解质模型-模型参数选项速查]]", "[[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]", "[[FluentSOFC未解析电解质模型-壳传导仅支持传热不支持横向电流]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSOFC未解析电解质模型-电流密度与UDM解读规则

> 覆盖：《Ansys Fluent User's Guide》§32.3.4（#L101149-#L101193），Table 32.6、Table 32.7

## 单点断言

该模型的 **UDM-0 Interface Current Density** 是电场求解中在电解质面计算的电流密度（原文单位为 A/m²），它是**守恒通量**，在电解质面上面积分等于总电流；**UDM-4~6** 是单元中心电流密度矢量的 x/y/z 分量，**不守恒**，会因材料电导率与几何构型，可能在单元面上求值时不可避免地与 UDM-0 值不一致。后处理应使用对应场变量，不推荐直接后处理 UDM；CFD-Post 需先导出 `.cdat`（`#L101149-#L101156`、`#L101188-#L101192`）。

## UDM 分配与读法（Table 32.6）

| UDM | 原文名称 | 单位 / 读法 | 出处 |
|:--|:--|:--|:--|
| UDM-0 | Interface Current Density | A/m²；电解质面上面积分=总电流，守恒；在电场求解中于电解质面计算，不同于单元中心 UDM-4~6 | `#L101149-#L101156` |
| UDM-1 | Nernst Potential | Volts | `#L101157` |
| UDM-2 | Activation Overpotentail（原文拼写） | Volts | `#L101158` |
| UDM-3 | Volumetric Ohmic Source | W/m³ | `#L101160` |
| UDM-4 | x Component of Current Density | A/m²；单元中心电流密度矢量分量，不守恒 | `#L101162`、`#L101149-#L101154` |
| UDM-5 | y Component of Current Density | A/m²；同上 | `#L101163` |
| UDM-6 | z Component of Current Density | A/m²；同上 | `#L101164` |
| UDM-7 | Electrolyte Voltage Jump | 线性化值；求解电势场与电化学耦合所必需，但无实际物理意义 | `#L101170`、`#L101176` |
| UDM-8 | Electrolyte Resistivity | 同上，线性化值，无实际物理意义 | `#L101171`、`#L101176` |
| UDM-9 | Effective Electric Resistance | 原文表列，未加特别解读 | `#L101173` |
| UDM-10 | Anode Activation | 含阳极侧分解的活化极化分量 | `#L101174`、`#L101178` |
| UDM-11 | Cathode Activation | 含阴极侧分解的活化极化分量 | `#L101175`、`#L101178` |
| UDM-12 | Electrochemical Source | W/m³；电化学热源 | `#L101177` |
| UDM-13 | Magnitude of Current Density | A/m²；电流密度模 | `#L101179` |

> 名称拼写与大小写按原文/OCR 记录；`Overpotentail` 为原文排印。

## 默认 UDS 与后处理

- Table 32.7：默认只有一个标量 **UDS-0 Electric Potential**，单位 Volts（`#L101180-#L101186`）。
- **选择变量**：对存放在 UDM 中的场变量，后处理应使用对应变量，不推荐直接后处理 UDM 本身（`#L101188`）。
- **CFD-Post**：若后处理涉及 UDM 或 UDS，应先把解导出为 CFD-Post 兼容的 `.cdat` 文件再载入（`#L101190-#L101192`）。
- **读值边界**：检查总电流/守恒通量时用 UDM-0（或按原文积分定义），不要拿 UDM-4~6 的单元中心分量替代界面守恒通量；UDM-7、UDM-8 是数值耦合线性化量，不能当物理压降/真实电阻率解读；UDM-10、UDM-11 才是按阳极/阴极分开的活化极化。
- 这是 §32.3 的 1 个 UDS + 14 个 UDM（0–13）；不要套用 §32.1 PEMFC（5 UDS + 0–18 UDM）或 §32.2 的编号表。原文未给 UDM-2 拼写校正，表格保留原字样。

## 相关

- [[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]：启用时模型与材料的自动设置。
- [[FluentSOFC未解析电解质模型-模型参数选项速查]]：相关物理选项与约束。
- [[Fluent燃料电池电解模型-后处理UDS与UDM分配速查]]：§32.2 电解模型的 UDS/UDM 对照，避免混表。
- [[Ansys Fluent User's Guide]]：原书 §32.3.4 Table 32.6/32.7。
