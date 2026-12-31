---
type: concept
title: Fluent边界通量报告-41.4通用选项与模型分支总览
question: Fluent 2024 R2 §41.4 的边界通量报告有哪些可选项与共同限制，反应流、颗粒、多相、DDPM、电势及其他体积源分别会改变哪些报告字段或口径？
description: §41.4 导航：Flux Reports 仅在边界算质量流、总热/显热、辐射、压力功、黏性功、液膜与电流等；能流只含边界+DPM+用户源，其他体积源会表现为净不平衡；各模型分支看专门页。
aliases: [Fluxes Through Boundaries, Flux Reports对话框, 边界通量报告, Heat of Reaction Source, DDPM In-domain Mass Rate]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.4 Fluxes Through Boundaries
  lines: "#L117572-#L117831"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent通量报告-总热与显热口径及化学反应热源]]", "[[Fluent通量报告-反应之外各模型源项与相归属速查]]", "[[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]", "[[Fluent报告与监视-41.2报告定义类型与报告文件图总览]]", "[[Fluent输出参数-41.3单值报告来源与保存管理]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent边界通量报告-41.4通用选项与模型分支总览

> P-04 导航速查页：覆盖 §41.4 Fluxes Through Boundaries（`#L117572-#L117831`）。本页回答“Flux Reports 能算什么、各选项在什么模型下出现、各模型把源项记到哪个字段”；推导背景在 Fluent Theory Guide，逐模型细节见文内链接。

## 单点结论

**Flux Report 针对所选边界区给出质量、热量或其他通量。** 入口 `Results → Reports → Fluxes → Edit...`（`#L117594-#L117600`）。通量**只能在边界上计算**，不能用于 plane、point、iso-surface 等用户定义面（`#L117644-#L117650`）。手册特别说明：这里报告的是求解器实际算出的通量，因而本质上比 Surface Integrals 对话框的 Flow Rate 选项更准确（`#L117680`）。

## §41.4.1 通用选项：条件与报告字段

| Options 下的选项 | 何时可用/何时为零 | 关键口径 |
|:---|:---|:---|
| **Mass Flow Rate** | 任意边界；只选 interior 时净质量流可能显示 0 | 内部边界在净流入/流出计算中被跳过。同一流体两侧的 interior 若面法向不一致会高估/错算该区总通量：先把该 zone Type 改 wall、再改回 interior 以重定面积矢量，然后重算（`#L117670-#L117680`） |
| **Total Heat Transfer Rate** | 总能流；有 Solar Load 时太阳热流另列 **Total Solar Source** | 反应流中为总焓通量（热焓 + 体积反应开启时的组分生成焓），是守恒量（`#L117612`、`#L117686-#L117688`） |
| **Total Sensible Heat Transfer Rate** | 反应流需启用 Species 模型之一才会出现该选项 | 表示总能量通量；反应流中不守恒，化学热另在 **Heat of Reaction Source**。混合物相时汇总各气相与多相反应热（`#L117614`、`#L117686-#L117690`、`#L117742-#L117748`） |
| **Radiation Heat Transfer Rate** | 辐射模型启用时 | 体积辐射源净通量列在 **Net Radiation Source**（`#L117616-#L117618`） |
| **Pressure Work Rate** | 需能量方程、绝对速度格式，且 Fluid 对话框启用 Frame Motion 和/或 Mesh Motion | 流体区相对相邻固体区法向运动时压差做功；只计流体侧，不计固体侧（`#L117620-#L117626`） |
| **Viscous Work Rate** | 需能量方程且 pressure-based 求解器 | 外边界上黏性应力·速度的积分（法向朝内）；**读入 case+data 后为零，至少算 1 次迭代/时间步才有值**（`#L117628-#L117630`） |
| **Film Mass Flow Rate** | 仅 Eulerian Wall Film 启用时 | 见 §41.4.1（`#L117632-#L117634`） |
| **Film Heat Transfer Rate** | 仅 Eulerian Wall Film 启用时 | 见 §41.4.1（`#L117636-#L117638`） |
| **Electric Current Rate** | 仅 potential equation 启用时 | 所选边界通过的总电流（`#L117640-#L117642`） |

## §41.4.1 通用操作与守恒口径

| 步骤/字段 | 口径 | 出处 |
|:---|:---|:---|
| 选边界 | 在 Boundaries 列表选一个或多个 zone；可用 Filter Text 过滤 | `#L117644-#L117650` |
| 存输出参数 | 点 **Save Output Parameter...**，弹框命名或覆盖同类型参数；默认名如 `parameter-1`；保存 case/data 后读入 case 会自动生成等价报告定义 | `#L117652-#L117664` |
| Compute | 显示各所选 zone 的结果；**Net Results** 是各 zone 汇总 | `#L117666-#L117668` |
| 源项并入净结果 | 在 Fluid 对话框指定的质量源积分值列 **User Source** 并加到质量 Net Results；能量源积分总值同列 User Source 并加到热平衡 Net Results | `#L117668` |
| 内部同流体边界定向 | 先改 zone Type 为 wall，再改回 interior，之后生成通量报告 | `#L117670-#L117674` |
| 热源与净热量级 | 对收敛的反应流，若除反应热与 DPM 外无其他热源，Total Heat 与 Total Sensible 的 Net Result 都应较小；若 energy 与 species 未同时收敛，两者 Net Result 可能不同 | `#L117698-#L117700` |
| 非预混/部分预混 | **Heat of Reaction Source** 由净 Total Heat 与净 Total Sensible 之差计算；这两类模型没有 Heat of Reaction 场函数 | `#L117702-#L117704` |

## 模型分支查表

| 子节 | 模型/场景 | 报告上体现的变化 | 详见 |
|:---|:---|:---|:---|
| §41.4.2 | Reacting Flows | Total Heat 含形成焓且守恒；Total Sensible 不守恒，反应热在 Heat of Reaction Source（放热正、吸热负；多反应求和；非预混/部分预混由两净热之差） | [[Fluent通量报告-总热与显热口径及化学反应热源]] |
| §41.4.3 | Particles（DPM） | 颗粒注入贡献单列并并入净质量/热平衡：Mass Flow→**DPM Mass Source**；Total Heat→**DPM Enthalpy Source**；Total Sensible→**DPM Sensible Enthalpy Source**。P1/DO 且 Particle Radiation Interaction 时辐射报告给 **DPM Radiation Source**；反应流中颗粒反应热进入 DPM Sensible Enthalpy Source；Lagrangian wall film 的 Net Total Heat 等于壁膜热通量面积分（`#L117708-#L117732`） | 反应之外源项见 [[Fluent通量报告-反应之外各模型源项与相归属速查]]；界内质量/热率见 [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]] |
| §41.4.4 | Multiphase | 可分别报告各相或 mixture；相间传质/传热会在单相报告里表现为不平衡，核总体平衡应选 **mixture**。指定相质量/能量源列该相 **User Source** 并加到 Net Results；气相反应热按所选相或 mixture 汇总（`#L117738-#L117748`） | [[Fluent通量报告-反应之外各模型源项与相归属速查]] |
| §41.4.5 | DDPM | 边界通量按多相各相报告；对离散（DDPM）相另有域内字段 **DDPM In-domain Mass Rate**（质量流报告）与 **DDPM In-domain Heat Rate**（总热报告），含域内释放和域内消失颗粒，仅限归入离散相的颗粒；未归入离散相的 DPM 注入仍走 DPM mass/enthalpy source（`#L117752-#L117790`） | [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]] |
| §41.4.6 | Potential Solver | 可报 **Electric Current Rate**；启用 Include Joule Heating in Energy Equation 后，Total Heat 的 **Joule Heat Source** 单列域内总焦耳热并计入 Net Results（`#L117808-#L117822`） | [[Fluent通量报告-反应之外各模型源项与相归属速查]] |
| §41.4.7 | Other Volumetric Sources | 通用质量/热平衡只含边界进出流、DPM 源与用户自定义源，**不含**其他体积源（如 Heat Exchanger 热交换）。因此收敛算例的报告不平衡量可等于该体积源；辐射的净体积源由 **Net Radiation Source** 报出，为发射与吸收体积源之差（`#L117824-#L117828`） | [[Fluent通量报告-反应之外各模型源项与相归属速查]] |

## §41.4.5 DDPM 读入旧数据后的限制

- 读入已保存 data 后，稳态需补做 **1 次 DPM iteration**，瞬态（注入流动时间跨多个时间步）需补算 **1 个时间步**，才会更新 DDPM In-domain Mass Rate / Heat Rate。
- 若 domain 内同时存在“归入离散相”和“未归入离散相”的注入，必须重算才能得到正确 DPM mass/enthalpy source。
- 上述只是 DDPM 通量后处理的更新要求，不改变仿真结果，也不要求为其他后处理量额外操作（`#L117796-#L117806`）。

## 相关

- [[Fluent通量报告-总热与显热口径及化学反应热源]]
- [[Fluent通量报告-反应之外各模型源项与相归属速查]]
- [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]
- [[Fluent报告与监视-41.2报告定义类型与报告文件图总览]]
- [[Fluent输出参数-41.3单值报告来源与保存管理]]
