---
type: concept
title: FluentMHD外磁场施加-B0的Patch与Import选项速查
question: Fluent MHD 在 External Field B0 标签下用 Patch 或 Import 施加外磁场时各有哪些选项，DC/AC 与叠加规则是什么？
description: §33.3.3.3：B0 可用 Patch（常数 DC 与/或随时间、空间变化的 AC，移动场可选正弦/方波）或 Import 磁场数据文件；导入的数据类型由文件决定，同时选 DC、AC 会导入两段并叠加。
aliases: [MHD外磁场, External Field B0, B0 Patch, B0 Import, Apply External B0 Field]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3.3.3 Applying an External Magnetic Field
  lines: "#L101674-#L101714"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD方法-磁感应与电势法的UDS标量速查]]", "[[FluentMHD求解控制-方程开关源项与比例因子速查]]", "[[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]", "[[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD外磁场施加-B0的Patch与Import选项速查

## 查询对象与口径

外磁场在 **MHD Model 对话框的 External Field B0 标签**施加（§33.3.3.3 #L101676）。B0 输入选项只有两种：**Patch**（给计算域赋常数 DC 磁场和/或变化的 AC 磁场）与 **Import**（从用户提供的磁场数据文件导入）；二者不是先后步骤，而是同一个 `B0 Input Option` 的互斥选择。下表按选项列出字段与规则。

## 键值表：B0 输入选项

| 选项/字段 | 取值或行为 | 适用条件与注意 | 出处 |
|:---|:---|:---|:---|
| **Patch → DC Field** | 以常数形式补丁设置外加磁场 | 与 AC Field 可同时/分别使用（原文“constant (DC Field) and/or varying (AC Field)”） | #L101676 |
| **Patch → AC Field** | 以时间为 `Frequency` 的函数，并以空间参数（波长、传播方向、初始相位偏移）描述的时变场 | 分量在 `B0 Component` 下设置 | #L101678 |
| **Moving Field** | 波形可选**正弦波**或**方波**函数 | 需与 B0 波形/传播参数配套；定义式见 §33.5 | #L101684-#L101688 |
| **Import → B0 Data File Name** | 直接键入数据文件名，或用 `Browse...` 选择本机文件 | 磁场数据也可由 MAGNA 等第三方程序生成；文件格式见 §33.6 | #L101694 |
| **Import → B0 Data Media** | **Non-Conducting** 或 **Conducting** | 取决于生成磁场数据时采用的假设，分别对应理论中的“Case 1”与“Case 2” | #L101696 |
| **Import → Field Type** | 由数据文件决定是 DC 还是 AC | 数据本身为 DC 或 AC 时，在对话框选 DC Field 或 AC Field 都无关紧要 | #L101704 |
| **Import → DC 与 AC 都选** | 从同一文件导入两种场数据并**叠加**为最终外场 | 数据文件必须含所需 DC 与 AC **两段**数据 | #L101704 |

## 外场作用范围与重置

| 控件 | 作用 | 出处 |
|:---|:---|:---|
| `Apply External Field...` | 打开 **Apply External B0 Field** 对话框，勾选要施加外场数据的 zone 名称或 register 名称，再点 `Apply` | #L101706 |
| `Reset External Field` | 把外磁场变量置零 | #L101708 |

## 例外与边界

- Import 时数据文件的频率会覆盖 GUI 中输入的值；导入磁场按瞬时快照解释，复数形式用于振荡/移动场，见 [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]（§33.6 #L102004、#L102020）。
- Patch 的正弦/方波定义见 [[FluentMHD外加磁场-正弦与方波磁场定义式]]；数据文件的行结构见 [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]。
- 本页未引用图33.3–图33.6（界面截图）；操作后的求解参数在 Solution Control 标签设置，见 [[FluentMHD求解控制-方程开关源项与比例因子速查]]。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD方法-磁感应与电势法的UDS标量速查]]
- [[FluentMHD求解控制-方程开关源项与比例因子速查]]
- [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]
- [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]
- [[Ansys Fluent User's Guide]]
