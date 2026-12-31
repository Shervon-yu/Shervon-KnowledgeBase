---
type: concept
title: Fluent电解与H2泵-启用与分区设置流程
question: 怎样在 Fluent 中启用电解与 H2 泵模型，并按 Model、Parameters、Anode、Electrolyte、Cathode、Electrical Tabs、Customization、Advanced 各页完成设置？
description: 启用 Potential Equation 与 Electrolysis and H2 Pump Model 后自动开 mixture 多相与组分输运；须指定集流体/流道/多孔层/催化层/膜区，逐页设 Model、Parameters、Anode、Electrolyte、Cathode、Electrical Tabs、Customization、Advanced，最后做边界收尾并求解。
aliases: [Electrolysis and H2 Pump Model, PEM电解, 碱性电解, H2 pump, 电解模型设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.3
    lines: "#L94996-#L95578"
related: ["[[Fluent电解与H2泵-几何区域识别]]", "[[Fluent电解与H2泵-Model页选项与设定方式速查]]", "[[Fluent电解与H2泵-Parameters页电化学参数速查]]", "[[Fluent电解与H2泵-Resolved与Unresolved膜电极层方法]]", "[[Fluent电解与H2泵-初始化阶段关闭电化学源项策略]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电解与H2泵-启用与分区设置流程

> 覆盖：§30.3 Setting the Electrolysis and H2 Pump Model（#L94996-#L95578）

## 前提与适用

- 可模拟 **PEM 电解**、**碱性电解**与 **H2 泵**；网格须能识别阳极/阴极流道、气体扩散层（多孔）、催化层、膜层，以及存在时的阳极/阴极集流体 #L95010-#L95033（见 [[Fluent电解与H2泵-几何区域识别]]）。
- 启用 **Electrolysis and H2 Pump Model** 后，Fluent 自动启用 **mixture 多相模型**与组分输运模型；**只能配 mixture 多相模型，不能与 VOF 或 Eulerian 同用** #L95072-#L95086。
- 通用前置工作流：读 case/mesh → 必要时缩放网格 → 进入模型设置 → 在 Create/Edit Materials 给集流体/多孔层/催化层/电解质设置电导率（可常数、温度分段函数或 UDF）→ 设操作条件与流动边界 → 计算 → 保存 → 后处理 #L95034-#L95068。

## 操作步骤

1. 在 Setup → Models → Potential/Electrochemistry 对话框勾选 **Potential Equation** 与 Electrochemistry 组中的 **Electrolysis and H2 Pump Model** #L95070-#L95082。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3310_1853.jpg)
整页界面截图：在模型树中打开 Potential/Electrochemistry 编辑入口处的模型对话框。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3310_1854.jpg)
整页界面截图：电解与 H2 泵模型启用后展开的模型设置界面。
2. 需要把电化学反应热计入能量方程时勾选 **Include Echem Heating in Energy Equation** #L95084-#95100（对应步骤2）。
3. 打开 **Model** 选项卡：选择 MEA 层方法（Resolved / Unresolved 0D）、Device Type（PEM/碱性电解或 H2 泵）、各项 Options 与 Electrical System Setup 方式 #L95146-#L95245。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.5%20The%20Potential·Electrochemistry%20Dialog%20Box%20·Model%20Tab.jpg)
图30.5：Potential/Electrochemistry 对话框的 Model 页，集中放置 MEA 方法、器件类型、选项和电气系统设置分组；字段速查见 [[Fluent电解与H2泵-Model页选项与设定方式速查]]。
4. 打开 **Parameters** 选项卡：填写阳极/阴极电化学参数（J_ref、Ea、C_ref、浓度指数、传递系数、标准态 E0、熵）与全局参数（Open Voltage、Standard Temperature/Pressure）#L95246-#L95315。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.6%20The%20Potential·Electrochemistry%20Model%20Dialog%20Box%20·Param.jpg)
图30.6：Potential/Electrochemistry 对话框的 Parameters 页；参数含义与出现条件见 [[Fluent电解与H2泵-Parameters页电化学参数速查]]。
5. 打开 **Anode** 选项卡：#L95316-#L95460
   - 在 Zone Type 下拉选择 Current Collector、Flow Channel、Porous Layer（显示 Porous Electrode）或 Catalyst Layer（仅 Resolved），并在 Zone(s) 列表选对应区域。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.7%20The%20Anode%20Tab%20of%20the%20Potential·Electrochemistry%20Dialog.jpg)
   图30.7：Anode 页，选择阳极侧各层 Zone Type 与对应 zone 列表。
   - Current Collector/Flow Channel/Porous/Catalyst 等选 Solid Material（默认 collector-default 等）并设电阻/接触相关参数；各层设置见源文 #L95316-#L95460。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.9%20The%20Anode%20Tab%20of%20the%20Potential·Electrochemistry%20Dialog.jpg)
   图30.9：Anode 页的电流收集器/相关层材料与属性设置界面。
   - 多孔层（Porous Layer）填 Porosity、Absolute Permeability、Capillary Pressure 方法（Leverett 函数或 UDF）及 Leverett 系数/接触角 #L95379-#L95426。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.10%20The%20Anode%20Tab%20of%20the%20Potential·Electrochemistry%20Dialo.jpg)
   图30.10：Anode 页多孔层属性设置界面。
   - 催化层（Catalyst Layer）在 Resolved 方法下设比活性表面积等，Unresolved 方法下设 surface volume ratio、层厚与催化层电导率 #L95427-#L95460。
6. 打开 **Electrolyte** 选项卡，按所选方法设置电解质/膜：Resolved 选电解质 zone、固体材料、孔隙率、绝对渗透率，并可按需设 Species/Water Permeation；Unresolved 选 Anode/Cathode Electrolyte 的 wall/wall-shadow 对，填 Membrane Thickness 与 Membrane Electrical Conductivity #L95461-#L95538。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.11%20The%20Electrolyte%20Tab%20of%20the%20Potential·Electrochemistry.jpg)
图30.11：Electrolyte 页（Resolved 方法）的电解质区与属性输入界面。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.12%20The%20Species%20Permeation%20Dialog%20Box.jpg)
图30.12：Species Permeation 对话框，用于设置穿过电解质/膜的物质渗透速率与活化能。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.13%20The%20Electrolyte%20Tab%20of%20the%20Potential·Electrochemistry.jpg)
图30.13：Electrolyte 页的 Unresolved 膜电极层参数界面（膜厚、膜电导率等）。
7. 打开 **Cathode** 选项卡，按与 Anode 相同的层类型与属性项设置阴极侧（选阴极侧 Zone(s)、材料与多孔/催化参数）#L95539-#L95542。
8. 打开 **Electrical Tabs** 选项卡，指定 Anode Tabs 与 Cathode Tabs 的外部壁面；外加电势按 Model 页选定的 Electrical System Setup 方式施加 #L95543-#L95552。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.14%20The%20Electrical%20Tabs%20Tab%20of%20the%20Potential·Electrochemi.jpg)
图30.14：Electrical Tabs 页，指定阳极与阴极外部接线壁面。
9. **Customization** 选项卡可挂接 DEFINE_ELECTROLYSIS_ECHEM_RATE 与 DEFINE_ELECTROLYSIS_RELATIVE_PERMEABILITY UDF #L95553-#L95556。
10. **Advanced** 选项卡可沿 cell zone 界面设置 Contact Resistivity（选 Available Zone(s) 并逐对填 Resistivity）；注意 porous jump 与 wall/wall-shadow 界面会在一侧各施加一次，只应在一侧指定以免电阻加倍 #L95557-#L95572。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.15%20The%20Advanced%20Tabs%20Tab%20of%20the%20Potential·Electrochemist.jpg)
图30.15：Advanced 页的接触电阻率设置界面。
11. 运行与收尾：求解前注意初始化策略（见 [[Fluent电解与H2泵-初始化阶段关闭电化学源项策略]]）；对话框虽简化输入，但不替代边界条件界面，建议先在此设好参数，再到边界条件做收尾 #L95066-#L95068。

## 边界与常见错误

- 不能与 VOF 或 Eulerian 多相模型同用，只可用 mixture 模型 #L95082-#L95086。
- 只关心基础电势场时可关闭 Electrochemistry Sources 抑制大部分电解效应，或先关后开用于启动 #L95164-#L95176（详见 Model 页速查）。
- Resolved 与 Unresolved 方法所需的区域与字段不同，不可混填 #L95461-#L95538。
- 接触电阻率两侧重复指定会翻倍 #L95557-#L95572。

## 相关

- [[Fluent电解与H2泵-几何区域识别]]
- [[Fluent电解与H2泵-Model页选项与设定方式速查]]
- [[Fluent电解与H2泵-Parameters页电化学参数速查]]
- [[Fluent电解与H2泵-Resolved与Unresolved膜电极层方法]]
- [[Fluent电解与H2泵-初始化阶段关闭电化学源项策略]]
