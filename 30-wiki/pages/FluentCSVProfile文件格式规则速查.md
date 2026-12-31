---
type: concept
title: FluentCSVProfile文件格式规则速查
question: Fluent CSV 格式 profile 支持哪些类型、节标识 [Name]/[Parameters]/[Spatial Fields]/[Data]/[Faces] 的顺序与写法、[Data] 后各类型必须的数据标签、哪些字段名被保留给 X 轴、逗号/单位/SI 有哪些强制规则？
description: CSV profile 可读写；可写 Radial、Axial、Point(X,Y,Z)、Transient、Transient-Periodic。含 [Name]、可选 [Parameters]（有单位者值旁方括号注单位）、[Spatial Fields]、[Data]、[Faces]；[Data] 后须按类型给标签；x,y,z,r,time,angle 保留给 X 轴；仅逗号分隔。
aliases: [CSV profile, Fluent CSV profile格式, Profile Data Format]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.2.2
    lines: "#L48608-#L48692"
related: ["[[FluentProfile配置与使用流程]]", "[[FluentProfile类型与插值口径速查]]", "[[Fluent标准Profile文件语法速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCSVProfile文件格式规则速查

> 覆盖：《Ansys Fluent User's Guide》§7.9.2.2（#L48608-#L48692）。页型：P-04 查表页。

## 查询对象与口径

CSV 格式 profile 文件（逗号分隔、兼容电子表格）可读写；Fluent 自身及其他 Ansys 产品能写出的类型与 CSV 语法规则（《Ansys Fluent User's Guide》#L48608-#L48612）。

## 可写 CSV 的类型与来源

| 来源 | 可写/可用类型 | 出处 |
|:---|:---|:---|
| Fluent | Radial、Axial、Point (X,Y,Z)、Transient、Transient-Periodic；在 Write Profile 对话框把文件存为 .csv 即 CSV 格式 | #L48610-#L48614 |
| Ansys Mechanical | 支持 EXOPTION 的 CSV profile | #L48614 |
| Ansys CFX | Profile Data Format | #L48614 |
| 其他 Ansys 产品 | 如多体动力学分析：Aerodynamic Damping (Blade Flutter Analysis p.1972)、Blade Film Cooling for Gas Turbines (p.2013) | #L48616 |

## 节标识（Formatting Rule 1）

| 节标识 | 下一行内容 | 必需性 | 出处 |
|:---|:---|:---|:---|
| [Name] | profile 名；名称中空格替换为 '-'（不允许空格） | 必需 | #L48618-#L48620 |
| [Parameters] | 参数名与值的列；有单位的参数值旁用方括号注明单位 | 可选 | #L48622 |
| [Spatial Fields] | 所用笛卡尔坐标系的坐标名与单位；个数=1D/2D/3D 维数 | 可选 | #L48624-#L48628 |
| [Data] | 下一行起为数据值 | 必需 | #L48626-#L48628 |
| [Faces] | face-node connectivity（可选字段，用于预览为 surface） | 可选 | #L48630 |

## [Data] 后必须的数据标签（Formatting Rule 2）

| 数据类型 | 期望标签 | 出处 |
|:---|:---|:---|
| radial | radius | #L48634 |
| axial | axis | #L48634 |
| point | X,Y,Z | #L48634 |
| transient | time, angle | #L48634 |
| transient-periodic | time-periodic, angle-periodic | #L48634 |

找不到期望标签 → 读 profile 失败（#L48634）。

## 强制规则与例外

| 规则 | 内容 | 出处 |
|:---|:---|:---|
| X 轴保留标签（Important） | x、y、z、r、time、angle 保留给 X 轴函数：数据标签中含这些名字段被当作 X 轴函数；Y 轴函数必须用未保留给 X 轴的名称 | #L48636-#L48638 |
| 不支持的节标识 | 被忽略；Fluent 继续找 [Name] 与 [Data]（Rule 3） | #L48642 |
| 单文件 profile 数 | 可含任意多个 profiles（Rule 4） | #L48644 |
| 分隔符（Important） | 仅用逗号作分隔符，不用空格（空格会混淆外部表格） | #L48646-#L48648 |
| 只有 Name 与 Data | 仅支持 SI 值，量不能带单位输入 | #L48650 |
| 含任一附加字段 | 必须提供单位，且不必是 SI | #L48650-#L48652 |

## 例外与未定项

- 原文给出三类 CSV 示例（单 profile；双 profile，第一为空间稳态、第二为瞬态；含全部可选字段的单 profile），示例文本在 OCR 中缺失（#L48654-#L48692，OCR 待核）。
- 原文末尾 Note 提示更多 CSV 细节见附件文件；该文件名 OCR 缺失（#L48692，OCR 待核）。
- Profile 类型与插值见 [[FluentProfile类型与插值口径速查]]；Standard 格式见 [[Fluent标准Profile文件语法速查]]。

## 相关

- [[FluentProfile配置与使用流程]]
- [[FluentProfile类型与插值口径速查]]
- [[Fluent标准Profile文件语法速查]]
- [[Ansys Fluent User's Guide]]
