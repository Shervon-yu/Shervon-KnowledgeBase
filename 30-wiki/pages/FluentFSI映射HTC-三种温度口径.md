---
type: concept
title: FluentFSI映射HTC-三种温度口径
question: Fluent 的 Surface FSI Mapping 中，按 HTC Type 的 ref-temp、cell-temp 与 wall-func-htc 三个键查表时分别对应什么传热系数口径？
description: 依据 §52.1.60.1：ref-temp 用等于参考温度的温度，cell-temp 用壁面相邻单元温度，wall-func-htc 按 Theory Guide 式 42.69 计算有效传热系数 h_eff，且与 Wall Func. Heat Tran. Coef. 场变量定义相同。
aliases: [Surface FSI Mapping, HTC Type, ref-temp, cell-temp, wall-func-htc]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.1（File 选项卡参考，整节）
    lines: "#L158375-#L159680"
  - book: Ansys Fluent User's Guide
    section: §52.1.60.1（FSI Mapping Dialog Box）
    lines: "#L159555-#L159571"
related:
  - "[[Fluent支持的第三方软件与耦合边界]]"
  - "[[FluentWorkbench集成与外部耦合限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentFSI映射HTC-三种温度口径

《Ansys Fluent User's Guide》§52.1.60.1（#L159555-#L159571）说明 Surface FSI Mapping 对话框中 HTC Type 三种选项各自的传热系数口径。本页为 **P-04 查表页**：按键 `HTC Type` 的离散取值查传热系数所用的温度或定义。

## 查询对象与口径

- 查询键：**Surface FSI Mapping** 对话框的 **HTC Type** 下拉项（`ref-temp`、`cell-temp`、`wall-func-htc`）。
- 值：各选项计算传热系数（heat transfer coefficient）所采用的温度或定义（#L159555-#L159557）。
- 背景：Surface FSI Mapping 用于把 Fluent 的面数据映射到采用不同网格或格式的文件（§52.1.60.1 #L159431）。

## 键值表

| HTC Type（键） | 对应值 / 口径 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| `ref-temp` | 使用等于参考温度（reference temperature）的温度计算传热系数 | 原文只说“等于参考温度的温度”，未在本段说明参考温度取自哪个面板或场变量 | §52.1.60.1（#L159559-#L159561） |
| `cell-temp` | 使用与壁面相邻的单元温度计算传热系数 | 手册写的是“与壁面相邻的单元温度”，不是“壁温” | §52.1.60.1（#L159563-#L159565） |
| `wall-func-htc` | 按 Theory Guide 式 42.69 计算有效传热系数 $h_{eff}$ | 手册称其定义与场变量 **Wall Func. Heat Tran. Coef.** 相同 | §52.1.60.1（#L159569-#L159571） |

## 未定项与边界

- 三种口径只针对 **Surface FSI Mapping** 的 **HTC Type** 选项，不外推到其他面板的传热系数设置。
- `wall-func-htc` 在原文中以 Theory Guide 式 42.69 定义 $h_{eff}$；该公式不在本节正文中，本页不重建其形式。
- `ref-temp` 的参考温度来源在此段未展开，本页不推断；`cell-temp` 不改写成“壁温”。

## 相关

- [[Fluent支持的第三方软件与耦合边界]]：外部耦合与第三方映射能力和平台限制。
- [[FluentWorkbench集成与外部耦合限制]]：Workbench 与外部耦合中的已知问题。
- [[Ansys Fluent User's Guide]]
