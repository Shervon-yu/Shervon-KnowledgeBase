---
type: concept
title: Fluent立方EOS真实气体-输入步骤与亚临界相态
question: 在 Fluent 中启用立方状态方程真实气体要选哪些 Density 选项、给单组分与混合物各输入什么，亚临界时 Vapor/Liquid 如何决定，收敛策略是什么？
description: 依据 §8.16.3.5.1–§8.16.3.5.2，给出四种 real-gas 密度选项的输入清单（单组分/混合物）、Change/Create、Real Gas State 设置、三根选择与越过 spinodal 的警告及一阶到二阶策略。
aliases: [立方EOS输入, Real Gas State, real-gas-peng-robinson, 亚临界相态选择]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.16.3.5.1
    lines: "#L52172-#L52265"
  - book: Ansys Fluent User's Guide
    section: §8.16.3.5.2
    lines: "#L52266-#L52289"
related: ["[[Fluent立方状态方程真实气体-四种EOS与限制]]", "[[Fluent立方EOS偏离函数与混合物伪临界混合规则]]", "[[Fluent真实气体与DPM液滴-适用温度与沸点切换]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent立方EOS真实气体-输入步骤与亚临界相态

## 启用与输入（§8.16.3.5.1，`#L52172-#L52265`）

1. **选择模型**：Setup → Materials → Create/Edit…，Density 下拉（单组分或多组分均）选 `real-gas-soave-redlich-kwong`、`real-gas-peng-robinson`、`real-gas-aungier-redlich-kwong` 或 `real-gas-redlich-kwong`。
2. **单组分流体材料**输入：ideal specific heat、molecular weight、standard state entropy、reference temperature、critical temperature、critical pressure、critical specific volume、acentric factor。Cp 输入用于计算理想气体 $H_{ideal}$、$c_{p,ideal}$、$S_{ideal,0}$；Fluent 再算偏离项加回得真实气体 cp、焓、熵。
3. **混合物**：为 mixture 输 ideal specific heat、critical temperature、critical pressure、critical specific volume、acentric factor；为**每个组分**输 molecular weight、standard state entropy、reference temperature。
4. **混合物临界常数方法**（下拉）：`constant`（直接给混合物临界常数）、`mole-weighted-mixing-law`（式 8.97）、`one-fluid-van-der-waals-mixing-law`（式 8.100–8.103）。若混合物 ideal Cp 选 mixing-law，还须给各组分 ideal Cp；任何临界性质未选 constant 时必须输纯组分相应临界性质。
5. **必须点 Change/Create**，属性才被载入并显示。
6. **亚临界相态**：在 Operating Conditions 对话框设 **Real Gas State = Vapor（默认）或 Liquid**，或 TUI `define/operating-conditions/set-state`；也可对特定 fluid zone 或相（多相时）用 TUI 指定。工况完全在超临界区时此设置无效。

## 亚临界根选择与警告（§8.16.3.5.2，`#L52266-#L52289`）

- 立方 EOS 的真实气体模型**不确定饱和条件、不模化汽液共存的两相流**；相态由摩尔体积取三次方程哪个根决定：Vapor 取过热汽根（如 P1 下 D1，或 P2 下 D2 亚冷汽）；Liquid 取液根（P1 下 A1 亚稳过热液，或 P2 下 A2）。
- 计算落入饱和穹顶内求解器**不限制**，但预测越过汽 spinodal（曲线 BCE）时会发出警告：“Cubic equations of state real gas models are not available for two-phase flows but can be applied to conditions of supercritical pressure P>Pc and subcritical temperature T<Tc, where the fluid is in the liquid state, and the supercritical liquid co-exists with gas and supercritical fluid in the same simulation.”；超临界压力+亚临界温度可液相并与气/超临界共存，相变可在无工况落入穹顶时发生。
- 多组分启用 Diffusion Energy Source 时，物种能量扩散默认在超临界液区及跨气液边界被抑制；可在液区计入：TUI `define/models/species/liquid-energy-diffusion?`。

## 求解策略

- 真实气体流收敛慢于理想气体；推荐**先用一阶离散收敛，再切二阶并继续迭代收敛**（`#L52261-#L52262`）。
- 出处：[[Ansys Fluent User's Guide]] §8.16.3.5.1–§8.16.3.5.2。
