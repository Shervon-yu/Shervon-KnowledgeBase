---
type: concept
title: FluentDDPM通量报告-界内质量热率与读入数据后的更新条件
question: Fluent 的 DDPM In-domain Mass Rate 与 Heat Rate 报告统计哪些颗粒，读入已保存数据或混合已指定/未指定注射时为何可能不更新或需重算？
description: §41.4.5：DDPM In-domain 质量率与热率报告在计算域内被释放或消失的颗粒，只归属于被指定的离散相；读入已保存数据后需至少再执行一次 DPM 迭代（稳态）或一个时间步（瞬态）才更新这些值；若同时存在已指定与未指定注射，为得到正确 DPM 源项应重新计算；这类报告只做后处理、不改变求解结果。
aliases: [DDPM In-domain Mass Rate, DDPM In-domain Heat Rate, 界内质量率, DDPM通量报告, DDPM In-domain]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.4.5 Flux Reporting with the DDPM
  lines: "#L117752-#L117806"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentDPM与流体质量流输入-按1米深度缩放口径]]", "[[FluentDPM报告定义-报告类型与适用条件速查]]", "[[Fluent通量报告-总热与显热口径及化学反应热源]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDDPM通量报告-界内质量热率与读入数据后的更新条件

## 单点断言

**DDPM In-domain Mass Rate** 与 **DDPM In-domain Heat Rate** 只统计在计算域内部被释放或消失的颗粒的质量/热量贡献；读入已保存数据后，必须至少再进行 **1 次 DPM 迭代（稳态）或 1 个时间步（瞬态）**才会更新这些报告值；这些报告仅用于后处理，不会改变求解结果（§41.4.5 #L117752-#L117806）。

## 报告项与归属规则

| 项目 | 手册口径 | 出处 |
|---|---|---|
| DDPM In-domain Mass Rate | 报告在计算域**内部**被释放或消失的颗粒质量率（对应 DDPM 域内颗粒产生/消失的源项） | §41.4.5 #L117754-#L117766 |
| DDPM In-domain Heat Rate | 报告这些域内释放/消失颗粒对应的热量率 | §41.4.5 #L117754-#L117766 |
| 归属的相 | 只归属于所显示的**指定离散相**；没有被指定到 DDPM 的颗粒注射仍归入常规 DPM mass/enthalpy source | §41.4.5 #L117754-#L117770 |
| 总体质量平衡 | DDPM 的 mixture 平衡 = 边界通量 + 标准 DPM Mass Source + DDPM In-domain Mass Rate | §41.4.5 #L117778-#L117790 |

## 读入已有数据后的更新规则

1. **必须再推进一次求解步**：读入已保存的算例数据后，要看到正确的 DDPM In-domain 报告值，稳态需再执行 **1 次 DPM iteration**，瞬态需再走 **1 个 time step**，否则报告值可能来自读入前而不更新（§41.4.5 #L117800-#L117804）。
2. **混合已指定与未指定注射**：如果模型中同时有被指定到 DDPM 的注射和未指定的注射，为使 DPM 源项（以及 DDPM In-domain 报告）正确，手册建议重新运行/重算，而不是仅靠读入数据或刷新报告（§41.4.5 #L117800-#L117804）。
3. **仅后处理**：DDPM In-domain Mass Rate/Heat Rate 作为通量报告项的输出只影响后处理显示，不影响流动与传热求解结果（§41.4.5 #L117806）。

## 与相关报告的关系

- 二维深度口径与轴对称积分量见 [[Fluent二维与轴对称积分量-单位深度与弧度口径]]；DPM 质量流输入始终按 1 m 深度缩放，不能把 Reference Depth 误当 DDPM 输入口径（§41.1 #L116746）。
- 常规 DPM 的质量源、焓源、辐射源与壁膜热的报告口径见 §41.4.3；反应流总热/显热口径见 [[Fluent通量报告-总热与显热口径及化学反应热源]]。
- 常规 DPM Report Definition 类型（Escaped Mass 等）见 [[FluentDPM报告定义-报告类型与适用条件速查]]。

## 相关

- [[FluentDPM与流体质量流输入-按1米深度缩放口径]]
- [[Fluent通量报告-总热与显热口径及化学反应热源]]
- [[FluentDPM报告定义-报告类型与适用条件速查]]
- [[Fluent二维与轴对称积分量-单位深度与弧度口径]]
