---
type: concept
title: Fluent锂离子电池-启用与设置流程
question: 怎样在 Fluent 中启用详细锂离子电池模型并完成区域、Butler-Volmer 速率、材料属性、边界、残差与报告设置？
description: 启用 Lithium-ion Battery Model 后自动转瞬态；须设 Zone Selection、Echem Rate、Material Properties、Report 四页；15步流程涵盖浓度、材料电导率与锂扩散系数、壁面电势/电流、残差收紧、欠松弛、报告定义与电极电流平衡检查。
aliases: [Lithium-ion Battery model, 详细锂离子电池模型, Li-ion battery setup, Butler-Volmer, li-ion-battery-soc]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.2
    lines: "#L94802-#L94995"
related: ["[[Fluent锂离子电池模型-全电极与固液分区限制]]", "[[Fluent锂离子电池-ButlerVolmer速率参数速查]]", "[[FluentMSMD电池模型-三种子模型选型与建模流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent锂离子电池-启用与设置流程

> 覆盖：§30.2 Simulating the Lithium-ion Battery（#L94802-#L94995）

## 前提与适用

- 详细锂离子电池模型适合**很小的电极尺度**上的充放电物理；若只关心整个电池单体或电池包的热行为，应改用双电势 MSMD 电池模型 #L94806-#L94810。
- **限制**：电极 cell zone 必须为 solid，电解质 cell zone 必须为 fluid；只能是全电极模拟（同时含正极、电解质、负极），不支持半电池 #L94820-#L94822（详见 [[Fluent锂离子电池模型-全电极与固液分区限制]]）。

## 操作步骤（15 步）

1. 在 Setup → Models → Potential/Electrochemistry 同时启用 Potential Equation 与 Electrochemistry 组中的 **Lithium-ion Battery Model**；启用后自动切换到瞬态求解器；须依次设置 **Zone Selection、Echem Rate、Material Properties、Report** 四个选项卡 #L94826-#L94852。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.1%20The%20Potential·Electrochemistry%20Dialog%20Box%20-%20Lithium-io.jpg)
图30.1：启用 Lithium-ion Battery Model 后的 Potential/Electrochemistry 对话框，可见扩展出的锂电池参数区域。
2. 需要把电化学反应热计入能量方程时，勾 **Include Echem Heating in Energy Equation** #L94854。
3. 在 **Zone Selection** 页选择 Positive Electrode、Electrolyte Zone、Negative Electrode 三类区域 #L94856。
4. 在 **Echem Rate** 页为 cathode 与 anode 定义 Butler-Volmer 参数：Exchange Current Density（i0）、ce Rate Exponent（α1）、(csmax-cs) Rate Exponent（α2）、cs Rate Exponent（α3）、Anodic Transfer Coefficient（αa）、Cathodic Transfer Coefficient（αc）、Equilibrium Potential；后者可用 DEFINE_EC_KINETICS_PARAMETER UDF 定制，也可勾 Use Linearized Butler-Volmer Equation 用线性化形式（式18.10）#L94858-#L94884。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.2%20The%20Potential·Electrochemistry%20Dialog%20Box%20-%20Echem%20Rate.jpg)
图30.2：Potential/Electrochemistry 对话框的 Echem Rate 页，列出阳极/阴极 Butler-Volmer 速率参数输入项。
5. 在 **Material Properties** 页设置锂浓度信息与材料属性：Cathode cmax、Anode cmax、Cathode Initial c、Anode Initial c、Electrolyte Initial c；Transient Number（锂离子迁移数）、Activity Term（1 + d(ln f±)/d(ln c)）#L94886-#L94912。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.3%20The%20Potential·Electrochemistry%20Dialog%20Box%20-%20Material%20P.jpg)
图30.3：Potential/Electrochemistry 对话框的 Material Properties 页，用于输入最大/初始锂浓度、迁移数与活度项。
6. 在 Create/Edit Material 中为负极、正极、电解质材料分别给 Electrical Conductivity 与 Lithium Diffusivity #L94914-#L94916。
7. 在 Cell Zone Conditions 中为各区域指定材料，确保电极 solid、电解质 fluid #L94918-#L94920。
8. 在 Wall 对话框 Potential 页为 anode/cathode 壁设电势边界：anode 选 Specified Value，Potential 默认 0 通常足够；cathode 若给 Current Density，负值=电流流出域、正值=电流流入域；**不需要为锂设任何边界条件** #L94922-#L94940。
9. 在 Residual Monitors 收紧电势与锂浓度方程收敛判据，例如 potential 1.0e-10、lithium concentration 1e-12 #L94942-#L94944。
10. 无流场时可禁用 Flow 与 Energy 方程（可选）#L94946-#L94948。
11. 初始化流场；lithium 与 potential 场按对话框信息自动初始化，无须手动输入 #L94950-#L94954。
12. 在 Solution Controls 调整 Faradaic Interface Current 欠松弛：平衡电势取常数时可用默认 0.01 或更大；用 UDF 把平衡电势设为锂浓度函数时耦合强，有时需小到 0.001 #L94956-#L94960。
13. 启用后自动生成两个报告定义 **li-ion-battery-soc** 与 **li-ion-battery-capacity**；可加入 report files/plots。要正确计算须在 Report 页正确设置 CLI at 0% SOC 与 CLI at 100% SOC #L94962-#L94968。
14. 运行计算；欠松弛取小值时可能需加大 Max Iterations/Time Step。检查每个时间步阳极与阴极总电流须充分平衡 #L94972-#L94974。
15. 在 Report 页填写 Anode/Cathode 的 CLI at 0% SOC、CLI at 100% SOC 后点 **Compute...**，Current Report 给出 battery current capacity、SOC、anode/cathode SEI 总电流；两电流接近才说明收敛良好，不匹配则增大 Max Iterations/Time Step 重算 #L94976-#L94994。![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图30.4%20The%20Potential·Electrochemistry%20Dialog%20Box%20-%20Report%20Tab.jpg)
图30.4：Potential/Electrochemistry 对话框的 Report 页，填 0%/100% SOC 锂浓度并查看 SEI 电流平衡报告。

## 边界与常见错误

- 只设电极区漏选电解质或负极会违反全电极要求 #L94822。
- 启用后求解器自动变瞬态，不能按稳态运行 #L94840。
- 把阳极默认 Potential=0 改大并非必要；阴极电流密度正负号按“流入为正、流出为负” #L94932-#L94936。
- 误给锂浓度设置边界条件：手册明确不需要 #L94940。

## 相关

- [[Fluent锂离子电池模型-全电极与固液分区限制]]
- [[Fluent锂离子电池-ButlerVolmer速率参数速查]]
- [[FluentMSMD电池模型-三种子模型选型与建模流程]]
