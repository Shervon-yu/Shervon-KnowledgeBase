---
type: concept
title: FluentNIST真实气体-限制启用与查表流程
question: NIST 真实气体模型如何启用，纯流体与多组分分别选什么密度方法，NIST look-up table 怎样创建，有哪些限制与收敛策略？
description: 依据 §8.16.4，给出 REFPROP v10.0 的 152 流体、real-gas-nist(-mixture) 启用、lookup table 输入与 12 点下限、legacy TUI/二元饱和表、限制与收敛策略。
aliases: [NIST真实气体, REFPROP, real-gas-nist, NIST lookup table, 真实气体查表]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.16.4
    lines: "#L52402-#L52970"
related: ["[[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]", "[[Fluent立方EOS真实气体-输入步骤与亚临界相态]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentNIST真实气体-限制启用与查表流程

## 基础与限制（§8.16.4–§8.16.4.2，`#L52402-#L52622`）

NIST 模型用 **REFPROP v10.0**（REF-PROP 库动态加载）估算约 **152 种流体**或混合物的热力学与输运物性；启用后物性计算由 REFPROP 接管。支持纯流体（.FLD）与伪流体/混合物（.PPF）；纯流体 EOS 基于 MBWR、Helmholtz 能量、扩展对应态 ECS；混合物用对组分 Helmholtz 能的混合规则。**带 * 的物种无输运物性模型 → 只能用于无黏流**。

限制（`#L52408-#L52427`）：假设流体为过热汽、超临界流体或液体，**不支持亚临界汽液两相**；所有 fluid zone 必须都含该真实气体（不能与其他流体同算）；进出流边界仅 pressure-inlet、mass-flow-inlet、pressure-outlet；密度基不兼容 NRBC；NIST 混合物不允许化学反应；多组分 NIST 不可与任何多相模型（单组分可用于单组分多相）；DPM 仅 massless/inert 颗粒；不可改 REFPROP 物性或加自定义材料；一个模拟只能有一种纯流体或一种多组分混合物用 NIST。

## GUI 启用流程（§8.16.4.3，`#L52623-#L52670`）

1. **纯流体**：Physics → Materials → Create/Edit…，Density 选 `real-gas-nist`；对 Density 点 Edit… → 在 NIST Fluid Data 对话框选有效流体，显示物性及适用 P/T 范围。
2. **多组分**：先启用 Species Transport 并指定物种数与名称；再把 mixture Density 选 `real-gas-nist-mixture`。
3. Cp、Thermal Conductivity、Viscosity **自动设为** real-gas-nist / real-gas-nist-mixture。
4. 混合物组合限制：某些组合缺二元对数据 → NIST 报错、不允许建材料；部分组合可估计混合数据 → 控制台警告、允许建材料；含**水摩尔浓度 >5%** 的混合物不支持输运物性计算（警告）；ammonia/water 混合物及含醇混合物无输运方程 → 只能做无黏流。
5. 无 NIST 表而需液相时，在 Operating Conditions 设 **Real Gas State = liquid**；也可对特定 fluid zone/相用 TUI。

## NIST Look-up Tables（§8.16.4.3.1，`#L52671-#L52732`）

默认每次迭代更新热物性都直接调 NIST 函数；用 lookup table 可减少调用时间。步骤：启用 NIST → 选 **Create Lookup Table**；单/多组分都需给 **Pressure and Temperature bounds**（须严格在 NIST 加载时显示的适用范围之内）与 **Number of pressure and temperature points**（**最小 12、无上限**；表越大内存与计算时间越多，建议试算平衡）；单组分另给 Saturation（Bubble/Dew）点数；多组分另给质量或摩尔基组成（分数和=1，最多 **20 物种**）。超出表的工况 Fluent 自动调用原 NIST 函数；若超过 **10%** 的物性评估需表外直接计算，Fluent 打印直接计算百分比（据此调整表范围）。表仅适用**单相**固定组成（组成恒定、无反应、不同组成不混合）；T/P 范围过窄则省时被抵消；结构化表不一定适合临界点附近高分辨率需求。

## Legacy TUI（§8.16.4.4，`#L52733-#L52932`）

- 两步激活：TUI 启用单/多组分 NIST 模型 → 从 REFPROP 列表选纯流体名（多组分先输物种数再逐个输引号内流体名）；加载 `librealgas.so` 并报告物性及 P/T 范围。材料显示为 `real-gas-_name` 或 `real-gas-mixture`，物性输入禁用，可改的仅：多组分 Mass diffusivity（无 kinetic-theory）、辐射物性、其他非 NIST 材料物性。
- **Full NIST Look-up Tables**：提示 Create Full NIST LookUp Tables for multi components? 答 yes；给 P/T bounds 与 P、T、饱和点数（最小 12）；多组分另给泡/露点摩尔密度上下界、组成（最多 20 物种，和为 1）、泡/露点文件名与目录；表同时适用液/汽相，不随 case 保存（重启/重读后须重建）；多组分泡/露点存为 `Bubble_PT.xy`、`Dew_PT.xy`；可模拟单相内闪蒸（配质量传递模型）。
- **二元饱和表**：第一问答 no、第二问 Create Saturation Table For Binary Mixture Only? 答 yes；允许组合由 `hmx.bnc` 决定；参数：饱和曲线数（质量分数点数）、每条曲线点数（默认 12，实际可少）、摩尔密度上下界、文件名与已存在目录；表文件结构：第 1 行第一物种质量分数、第 2 行数据对数、其后为饱和 P–T 数据对（最后对应临界条件）。

## 收敛与保存（§8.16.4.5）

- 收敛远慢于理想气体；物性计算复杂，密度基须用更低 Courant 数、压力基更低欠松弛；**先一阶离散再切二阶**；给定工况必须落在数据库定义范围，越界会立即发散或报错；若只是过渡态越界可降 CFL/欠松弛；从入口条件初始化若物性例程报错说明工况不在库范围。
- 保存 case 时共享库链接与 NIST 材料物性数据一并保存；`/define/materials/list-properties <material-name>` 可报告。后处理可显示 density、enthalpy、entropy、molecular weight、molecular viscosity、sound speed、specific heat、thermal conductivity、compressibility factor 及导出量。
- 出处：[[Ansys Fluent User's Guide]] §8.16.4；模型选型见 [[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]。
