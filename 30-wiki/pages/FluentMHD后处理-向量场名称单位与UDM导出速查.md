---
type: concept
title: FluentMHD后处理-向量场名称单位与UDM导出速查
question: Fluent MHD 计算完成后可显示哪些 MHD 向量场、各自名称和单位是什么，存于 UDM 的变量应如何后处理和导出到 CFD-Post？
description: §33.3.4.3/表33.2：MHD 向量含 Induced-B-Field、External-B-Field（Tesla）、Current-Density、Electric-Field（V/m）、Lorentz-Force；UDM 变量应使用对应变量后处理，导出 CFD-Post 用 .cdat。
aliases: [MHD后处理, MHD向量表, MHD Vectors, Induced-B-Field, UDM后处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3.4.3 Postprocessing
  lines: "#L101802-#L101834"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD模型-导电流体定义兼容范围与求解域]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD后处理-向量场名称单位与UDM导出速查

## 查询对象与口径

MHD 结果用 Fluent 标准后处理设施显示：标量云图入口 **Results → Graphics → Contours Edit...**，在变量列表中选 MHD 变量；向量场入口 **Results → Graphics → Vectors Edit...**，在 `Vectors of` 下拉列表中选 MHD 向量（§33.3.4.3 #L101804-#L101818）。下表按手册 Table 33.2 列出可显示的 MHD 向量名称、单位与含义（#L101820-#L101828）。

## 键值表：MHD 向量场

| Vectors of 名称 | 单位 | 含义 | 出处 |
|:---|:---|:---|:---|
| **Induced-B-Field** | Tesla | 感应磁场矢量 | #L101824 |
| **External-B-Field** | Tesla | 施加的外磁场矢量 | #L101825 |
| **Current-Density** | （手册表格未印单位） | 感应电流密度场矢量 | #L101826 |
| **Electric-Field** | V/m | 电场矢量（原文 electric field density vector） | #L101827 |
| **Lorentz-Force** | （手册表格未印单位） | Lorentz 力矢量 | #L101828 |

## 规则与例外

- **UDM 变量**：存于 UDM 的场变量应使用对应的（内置）变量做后处理，**不建议直接后处理 UDM 本身**（#L101832）。
- **导出到 CFD-Post**：对含 UDM 或 UDS 的 case，要先把解数据导出为 CFD-Post 兼容文件（**.cdat**），再在 CFD-Post 中加载该文件（#L101834）。
- 云图变量列表还包含 MHD 相关标量；向量除上表外可在 Vectors 对话框的 `Vectors of` 中选择磁感应/电流密度等 MHD 向量（#L101806-#L101818）。
- 本页不引用图33.1–图33.12 的界面截图；操作流程见 [[FluentMHD建模流程-从加载模块到后处理]]。

## 未定项

- 抽取文本中 Table 33.2 的 `Induced-B-Field` 与 `External-B-Field` 名称里磁感应符号缺印（印作 `Induced- -Field`、`External- -Field`），本页按手册变量命名规则补为 B 并保留英文名；`Current-Density` 与 `Lorentz-Force` 的单位栏原表为空，未自行补单位（#L101822-#L101828）。

## 相关

- [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]
- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD模型-导电流体定义兼容范围与求解域]]
- [[Ansys Fluent User's Guide]]
