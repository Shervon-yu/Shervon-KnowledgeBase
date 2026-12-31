---
type: concept
title: Fluent壁面热边界条件类型与输入项速查
question: Fluent 壁面对话框 Thermal 标签下各种热边界条件（Heat Flux、Temperature、Convection、Radiation、Mixed 等）各自要输入哪些量，默认条件是什么，薄壁热阻和对流强化因子在哪里设？
description: 壁面有 7 类热边界：固定热流（默认零=绝热）、固定温度、对流换热（给 h 与自由流温度）、外部辐射（给外部发射率与外部辐射温度）、组合外部辐射+对流 Mixed、System Coupling 传递、mapped interface 热耦合；薄壁热阻默认厚度 0；对流强化因子经 TUI 设，默认 1。
aliases: [壁面热边界, wall thermal conditions, 壁面热条件速查]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4.15.5
    lines: "#L45835-#L45935"
related: ["[[Fluent单元区与边界区类型分类及改型规则速查]]", "[[Fluent流动入口出口边界条件选型]]", "[[Fluent边界条件复制流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent壁面热边界条件类型与输入项速查

> 覆盖：《Ansys Fluent User's Guide》§7.4（#L43575-#L47427）中的 §7.4.15.5（#L45835-#L45935）

## 查询对象与口径

查的是求解能量方程时，Wall 对话框 Thermal 标签下可选热边界类型（键）到其输入量/行为（值）的对应；前提是已开启能量方程（《Ansys Fluent User's Guide》§7.4.15.5 #L45837）。共 7 类（#L45837-#L45851）。若壁是两侧都有区域的 two-sided wall，只开放其中部分条件，并可选择两侧是否 coupled（#L45855）。输入在 Wall Dialog Box 的 Thermal 标签（#L45863）。

## 键值表

| 热条件（键） | 输入/行为（值） | 出处 |
|:---|:---|:---|
| Heat Flux（固定热流） | 在 Heat Flux 栏填壁面热流值；填 0 即绝热壁；**所有壁面的默认条件** | #L45871-#L45873 |
| Temperature（固定温度） | 在 Temperature 填壁面温度；对壁传热按式7.123 或 7.124 计算 | #L45875-#L45877 |
| Convection（对流换热） | 填 Heat Transfer Coefficient 与 Free Stream Temperature，Fluent 按式7.127 算壁面传热 | #L45879-#L45881 |
| Radiation（外部辐射） | 在 Wall 对话框启用 Radiation，设 External Emissivity 与 External Radiation Temperature | #L45885-#L45887 |
| Mixed（对流+外部辐射组合） | 同时填 Heat Transfer Coefficient、Free Stream Temperature、External Emissivity、External Radiation Temperature | #L45889-#L45891 |
| System Coupling（Workbench 跨系统热数据） | 用 System Coupling 在 Workbench 的另一系统与本系统间传递热数据 | #L45849-#L45851 |
| Mapped Interface（映射界面） | 跨 mapped interface 的热耦合 | #L45851 |

### 相邻设置键

| 键 | 含义/值 | 出处 |
|:---|:---|:---|
| Augmented Heat Transfer / Convective Augmentation Factor | 用于扰动流动或受扰边界层；表示实测 Nusselt 数与理想流动 Nusselt 数之比；TUI 路径 define → boundary-conditions → wall，按提示填 profile 或单值；默认 1 = 不强化扩散热流，>1 才强化；作用于 DEFINE_HEAT_FLUX 的 qid 方程 | #L45893-#L45901 |
| Thin-wall thermal resistance：Wall Thickness | 壁默认厚度 0；与任一热条件联用可模拟薄层材料（两流体间金属薄板、固体涂层、两固体间接触热阻）；Fluent 解 1D 稳态导热求壁热阻与壁内热生成 | #L45903-#L45907 |
| Thin-wall：Material Name、Wall Thickness、Heat Generation Rate | 依次选材料类型（Edit... 只改该材料属性）、填厚度、填壁内生成热率 | #L45907-#L45911 |

## 未定项

- 本节所述式7.123、7.124、7.127 的展开在 §7.4.15.14（#L46161 起），不在本表范围内；以其原文为准。
- 壁面对流换热系数计算公式见 §7.4.15.14.6（#L46251）。
- OCR 待核：壁面 Thermal 标签截图（图7.55，#L45867）为 GUI 截图，不引；式7.123/7.127 记号为原文交叉引用，未在本次读取范围内逐字核对。

## 相关

- [[Fluent单元区与边界区类型分类及改型规则速查]]
- [[Fluent流动入口出口边界条件选型]]
- [[Fluent边界条件复制流程]]
- [[Ansys Fluent User's Guide]]
