---
type: concept
title: Fluent真实气体模型选型-立方EOS与NIST及UDRGM
question: 何时不能用理想气体而需真实气体模型，立方状态方程、NIST 与 UDRGM 三者各能覆盖哪些相区、混合与反应，如何选择？
description: 依据 §8.16–§8.16.2，给出理想气体失效判据、立方 EOS（气/液/超临界、非两相、可反应）、NIST（液/气/超临界、无多组分反应）、UDRGM（全区间可定制）的选型与 RGP 表定位。
aliases: [真实气体, Real Gas, 状态方程选型, 近临界, 超临界流体]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.16
    lines: "#L51778-#L53390"
related: ["[[Fluent立方状态方程真实气体-四种EOS与限制]]", "[[FluentNIST真实气体-限制启用与查表流程]]", "[[FluentUDRGM-限制与函数库编写编译加载流程]]", "[[FluentRGP表-导入启用与饱和性质引用]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent真实气体模型选型-立方EOS与NIST及UDRGM

## 何时需要真实气体（§8.16.1–§8.16.2，`#L51778-#L51857`）

- 理想气体近似适用：$P/P_c\ll 1$，或 $T/T_c>2$ 且 $P/P_c<1$；低压液相区可用不可压常密度。
- 近临界、超临界、高压低温（如制冷剂压缩机）须用真实气体：纯物质 PT 图汽化曲线止于临界点 (Pc,Tc)，超过后液气不可区分称超临界流体；PV 图饱和穹顶内为两相、饱和线与 spinodal（旋节线，∂P/∂V|T=0）之间为亚稳态。
- 真实气体选项：**立方状态方程（Cubic EOS）**、**NIST Real Gas**、**UDRGM**；均支持单组分或混合；另 **RGP 表文件**可把外部物性引入模拟。立方 EOS 与 UDRGM 还可解反应流。

## 三者对照

| 模型 | 可覆盖相区 | 两相/多相 | 反应/物种 | 点选入口与方法要点 |
|---|---|---|---|---|
| 立方 EOS（§8.16.3） | 气、液、超临界；**不支持相穹顶下两相区**，超临界压力+亚临界温度可液/气/超临界共存 | 不判饱和条件、不模化两相；Eulerian 多相可用；DPM 兼容（远离临界 T<0.9Tc） | 可用 species transport（finite rate/eddy dissipation，不可 Dimension Reduction）或 non-premixed/partially-premixed（需 Compressibility Effects）；不可 premixed/inert/composition PDF | Density 下拉选 `real-gas-*`（RK/SRK/PR/ARK） |
| NIST（§8.16.4） | 过热汽、超临界、液体；**不支持亚临界汽液两相** | 多组分 NIST 不可与任何多相模型；单组分可用于单组分多相 | 混合物不允许化学反应；仅 massless/inert 颗粒 | Density 选 `real-gas-nist` / `real-gas-nist-mixture` |
| UDRGM（§8.16.5） | 全部区间（须自写合适函数） | 可用于多相、体积反应 | 有限速率/涡耗散、体积反应；不可 premixed/partially premixed/composition PDF；不支持壁面表面反应 | 自写 C 库加载，Density 显示 `real-gas-fluid` / `real-gas-mixture` |

（`#L51860-#L51917`、`#L52402-#L52427`、`#L52971-#L53058`）

## 共同限制

三者均只允许 **pressure-inlet、mass-flow-inlet、pressure-outlet** 作为进出流边界；密度基求解器下均不兼容非反射边界条件（需 NRBC 时改用压力基）（`#L51878-#L51882`、`#L52410-#L52412`、`#L53027-#L53029`）。

## 边界提示

- 高超声速/极高温空气另见 Gupta curve fits（§8.4.4、§8.5.4）；混合物压缩体积加权密度见 [[Fluent组分相关密度与混合律-RGP物种压缩体积加权]]。
- 子页：[[Fluent立方状态方程真实气体-四种EOS与限制]]、[[FluentNIST真实气体-限制启用与查表流程]]、[[FluentUDRGM-限制与函数库编写编译加载流程]]、[[FluentRGP表-导入启用与饱和性质引用]]。
- 出处：[[Ansys Fluent User's Guide]] §8.16。
