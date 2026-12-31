---
type: concept
title: FluentSOFC未解析电解质模型-模型参数选项速查
question: Fluent SOFC with Unresolved Electrolyte 的 Model Parameters 选项卡各模型选项分别启用或禁用何效果，有没有必须始终开启或互斥的选项？
description: 依据 §32.3.5.1：查 Electrolyte Conductivity、Volumetric/Surface Energy Source、Knudsen Diffusion、Species Sources、Electrolysis Mode、Disable CO Electrochemistry 的用途与约束，并录电流欠松弛 0.3 或 0.2、F-cycle 默认启用。
aliases: [SOFC Model Parameters, SOFC模型选项, SOFC表面能量源, SOFC电解模式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.3
    lines: "#L100993-#L101445"
  - book: Ansys Fluent User's Guide
    section: §32.3.5.1
    lines: "#L101222-#L101307"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSOFC未解析电解质模型-电导率温度式与适用温度]]", "[[FluentSOFC未解析电解质模型-电化学默认参数速查]]", "[[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]", "[[FluentSOFC未解析电解质模型-迂曲度与有效扩散系数]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSOFC未解析电解质模型-模型参数选项速查

> 覆盖：《Ansys Fluent User's Guide》§32.3.5.1（#L101222-#L101307）

## Model Options 速查

| 选项 | 启用后的含义 | 约束 / 建议 / 原文注意 | 出处 |
|:--|:--|:--|:--|
| Enable Electrolyte Conductivity Submodel | 电解质离子电导率（或电阻率）随温度按 Eq 32.2 变化 | 仅 1073–1373 K 有效；电阻率随温度变化时应选；公式见专页 | `#L101236-#L101246` |
| Enable Volumetric Energy Source | 计入所有导电区的欧姆热（内部欧姆热） | 建议先关闭以免拖慢收敛，待电势场达到一定收敛后再手动打开；开启对计入内部欧姆热重要 | `#L101248-#L101250` |
| Enable Surface Energy Source | 原文：启用时 Fluent **排除**电化学与所有可逆过程带来的热量 | 紧接着原文称 “This option must be turned on at all times.” 两句语义看似相悖，照录原文并列为待核；不要擅自反推为“必开才计入热量” | `#L101252-#L101254` |
| Enable Knudsen Diffusion | 在有效气体扩散率计算中计入 Knudsen 扩散影响 | 多孔介质 Knudsen Number（平均自由程/平均孔径，$D_{k,ij}$ Eq 20.105）远大于 10 时有用；需另给多孔区有效孔半径 | `#L101256-#L101258` |
| Enable Species Sources | 组分源项 | 原文：must be enabled on at all times（必须始终启用） | `#L101260-#L101262` |
| Enable Electrolysis Mode | 反向运行 SOFC，由水蒸气制氢和氧 | 指定 Total System Current 时须输负值；若输正值 Fluent 内部自动改符号；指定 Total System Voltage（Converge to Specified System Voltage）时须输入大于电池开路电压的值；与 Disable CO Electrochemistry 不可同用 | `#L101264-#L101270`、`#L101276` |
| Disable CO Electrochemistry | 燃料线含 CO 且不想把 CO 纳入电化学时必须启用 | Enable Electrolysis Mode 下不可用 | `#L101274-#L101276` |

## Electrical and Electrolyte Parameters

- **Total System Current**、**Converge to Specified System Voltage**（用指定总系统电压代替总电流作输入）、**Set Individual Electrical Boundary Condition from Boundary Conditions Task Page**（启用后可在边界条件页为各集流边界分别指定电流密度或电压，可施加多组电流/电压类型，常数或变量）（`#L101286-#L101294`）。
- **Leakage Current Density**：氧化剂经电解质漏到燃料侧及短路造成的跨电解质总电流（原文称总电流 amount of current；参数名与原文均以 current density 表述）；若其随温度变化，可修改 `constit.c` 中 `Leakage_Current_Density(real T)` 并重编译 `sofc` UDF 库（`#L101296-#L101304`）。
- **Current Under-Relaxation Factor**：建议设为 **0.3 或 0.2**；原文理由是早期对大幅电流波动很敏感，这些值有助于更有效求解（`#L101278-#L101280`）。
- **F-Cycle for All Equations**：默认启用；点 OK/Apply 后把所有求解方程的 multigrid cycle 设为 F cycle，原文推荐；仍可在 Advanced Solution Controls 调整各方程循环（`#L101306`）。

## 边界

- 表中“必须始终启用”与“不可用”均为原文字面；本页不替作者推断未明说的默认勾选状态（除 F-Cycle 原文明确 default enabled）。
- 公式、电化学常数、电极-电解质界面与电场区设置分别见同节专页；勿把本页选项当成所有 SOFC 模型的通用规则，本页仅 §32.3 Unresolved Electrolyte 模型。

## 相关

- [[FluentSOFC未解析电解质模型-电导率温度式与适用温度]]：Eq 32.2 形式与 1073–1373 K 限制。
- [[FluentSOFC未解析电解质模型-电化学默认参数速查]]：交换电流密度、参考摩尔分数、指数与对称因子。
- [[FluentSOFC未解析电解质模型-三维双精度与不兼容项]]：进入该对话框前的运行前提。
- [[Ansys Fluent User's Guide]]：原书 §32.3.5.1。
