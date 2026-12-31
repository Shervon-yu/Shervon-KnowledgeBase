---
type: concept
title: Fluent单元区源项类型与单位速查
question: Fluent 流体/固体 cell zone 可设哪些源项（质量、动量、能量、湍流、混合物分数、P1辐射、进度变量、NOx、群体平衡、UDS），各自输入关键字、SI 单位与进入的方程项是什么？
description: 源项按单位体积、SI：Mass/species 质量源 kg/m³·s；X/Y/Z Momentum N/m³；Energy W/m³；k-ε/SA/k-ω/RSM 湍流量；Mean Mixture Fraction 与 Variance；P1 源 W/m³；Progress Variable；NOx 的 no/hcn/nh3；PBM Bin-i-fraction；UDS 逐方程。
aliases: [Fluent源项单位, Fluent源项列表, Fluent source terms units, Fluent volume source table]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.7.2.1–§7.2.7.2.10
    lines: "#L43315-#L43407"
related: ["[[Fluent单元区源项设置流程]]", "[[Fluent单元区质量源与能量源配套关系]]", "[[Fluent多孔介质能量源项不按孔隙率折算]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent单元区源项类型与单位速查

> 覆盖：《Ansys Fluent User's Guide》§7.2.7.2.1–§7.2.7.2.10（#L43315-#L43407）。页型：P-04 查表页。

## 查询对象与口径

Fluid/Solid 对话框 Source Terms 标签下各源项的名称、SI 单位、在控制方程中出现的项；源项按单位体积定义、正为源负为汇（《Ansys Fluent User's Guide》#L43267、#L43289）。源项通用操作见 [[Fluent单元区源项设置流程]]。

| 分组/输入项 | 单位 | 进入方程项/说明 | 出处 |
|:---|:---|:---|:---|
| Mass（单组分） | kg/m³·s | 连续方程 $S_m$；单组分直接设 Mass | #L43317 |
| h2、o2 等各组分源（多组分） | kg/m³·s | 组分守恒方程 $S_i$；除最后定义组分的每个组分显式设源；最后组分由总 Mass 源减其他组分源之和得；总源为 0 时 Mass 输 0 并设非零组分源（例 H2 .01、O2 .02、N2 .015→h2 .01、o2 .02、Mass .045）；UDF 组分源源项同法逐 cell 适用 | #L43319-#L43327 |
| X Momentum、Y Momentum、Z Momentum | N/m³ | 动量方程 $\vec F$ 项 | #L43333-#L43335 |
| Energy | W/m³ | 能量方程 $S_h$ 项 | #L43337-#L43339 |
| Turbulent Kinetic Energy（k-ε） | kg/m·s³ | k 方程右端 $S_k$（例 Theory Guide 式4.39） | #L43343-#L43349 |
| Turbulent Dissipation Rate（k-ε） | kg/m·s⁴（原文 OCR 缺分母指数） | ε 方程右端 $S_\varepsilon$（式4.40） | #L43345-#L43349 |
| Modified Turbulent Viscosity（SA） | kg/m·s（原文 OCR 只印 kg/m-） | SA 输运方程 $S_{\tilde\nu}$（式4.15） | #L43351-#L43353 |
| Turbulent Kinetic Energy（k-ω） | kg/m·s³（原文 OCR 缺） | k 方程右端 $S_k$（式4.71） | #L43357-#L43363 |
| Specific Dissipation Rate（k-ω） | kg/m³·s² | ω 方程右端 $S_\omega$（式4.72） | #L43359-#L43363 |
| RSM：Turbulence Kinetic Energy、Turbulence Dissipation Rate、Specific Dissipation Rate、UU/VV/WW/UV/VW/UW Reynolds Stress | k 与雷诺应力源 kg/m·s³；ε 源 kg/m·s⁴（原文 OCR 部分缺） | 雷诺应力源入 $S_{user}$（式4.226）；k 源入式4.254 的 $S_k$；ε 源入式4.257 的 $S_\varepsilon$ | #L43365-#L43373 |
| Mean Mixture Fraction、Mixture Fraction Variance（非预混） | kg/m³·s（两者原文均印此，方差量纲疑应为 kg/m³/s，OCR 待核） | 平均值源入混合物分数输运式8.4 的 $S_{user}$；方差源入式8.5 的 $S_{user}$；two-mixture-fraction 可另设 Secondary Mean Mixture Fraction 与 Secondary Mixture Fraction Variance | #L43375-#L43383 |
| P1（P-1 辐射模型） | W/m³ | 辐射式5.57 的 $S_G$；Note 若源项表示内能→辐射能转移（如吸收/发射），须同时给等量反号的 Energy 源项以保证总能守恒 | #L43385-#L43391 |
| Progress Variable（预混燃烧） | kg/m³·s | 式8.70 的 $\rho S_c$ 项 | #L43393-#L43395 |
| no、hcn、nh3（NOx 模型） | kg/m³·s | 式9.1–9.3 的 $S_{NO}$、$S_{HCN}$、$S_{NH3}$ 项 | #L43397-#L43399 |
| Bin-i-fraction（Population Balance：Discrete 与 Inhomogeneous Discrete） | kg/m³·s | bin 标号 i 从 0 到 N−1（N 为 Multiphase Model 的 Population Balance Model 标签所定 bin 数，原文上限 OCR 缺） | #L43401-#L43403 |
| User-defined scalar-n（每个 UDS 输运方程） | 按该标量合适 SI 单位 | 可对已定义的每个 UDS 输运方程设源项（Setting Up UDS Equations p.1739） | #L43405-#L43407 |

## 例外与未定项

- 湍流 k-ε、SA、k-ω、RSM 的几处单位原文 OCR 缺分母（如 kg/m-、kg/m-s-），本表按上下节同族单位补：k 与雷诺应力 kg/(m·s³)、ε kg/(m·s⁴)、ω kg/(m³·s²)、SA $\tilde\nu$ 源 kg/(m·s)（#L43345-#L43367，OCR 待核）。
- Mean Mixture Fraction Variance 的单位原文与平均值同印 kg/m³-s；原文照录，未擅改（#L43377）。
- 本表仅列 §7.2.7.2 明确列出的源项；“New Input Parameter...”也可用于定义新源参数（#L43285）。
- 各方程公式编号（式1.1、4.39、5.57、8.4 等）为原文所引 Fluent Theory Guide 的编号，非本书公式号。

## 相关

- [[Fluent单元区源项设置流程]]
- [[Fluent单元区质量源与能量源配套关系]]
- [[Fluent多孔介质能量源项不按孔隙率折算]]
- [[Ansys Fluent User's Guide]]
