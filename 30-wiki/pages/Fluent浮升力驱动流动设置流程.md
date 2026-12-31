---
type: concept
title: Fluent浮升力驱动流动设置流程
question: 在 Fluent 里做浮升力驱动（自然/混合对流）模拟，从开启能量方程到求解方法要按什么顺序设置？
description: 浮升力驱动流动设置四步：开启能量方程；Operating Conditions 中启用 Gravity 并填重力加速度、按是否用 Boussinesq 设置操作密度或操作温度与热膨胀系数；压力入口/出口给重定义压力 p'；压力基求解器压力推荐 PRESTO! 并加密近壁网格。
aliases: [浮升力设置, 自然对流设置步骤, buoyancy setup]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.3.1.4
    lines: "#L43445-#L43515"
related: ["[[FluentBoussinesq近似公式与适用限制]]", "[[Fluent操作密度与修正压力定义]]", "[[Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态]]", "[[Fluent流动入口出口边界条件选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent浮升力驱动流动设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.3（#L43409-#L43574）中的 §7.3.1.4（#L43445-#L43515）

## 定义

本流程说明在混合对流或自然对流模拟中加入浮升力的步骤（《Ansys Fluent User's Guide》§7.3.1.4 #L43447）。

## 判据/计算

| 步骤 | 操作 | 要点/判据 | 出处 |
|:---:|:---|:---|:---|
| 1 | Setup → Models → Energy → On | 开启能量方程以激活传热计算 | （§7.3.1.4 #L43449-#L43451） |
| 2 | Setup → Cell Zone Conditions → Operating Conditions... | 在 Gravity 下勾 Gravity，填 X、Y、3D 的 Z 向 Gravitational Acceleration（默认 0）；用 incompressible ideal gas 时检查 Operating Pressure 为适当非零值 | （§7.3.1.4 #L43453-#L43467） |
| 2a | 非 Boussinesq：定义操作密度 | 单相：勾 Specified Operating Density 并输入 Operating Density；可压缩理想/真实气体浮力取 0；多相默认 minimum-phase-averaged，如需自填选 userinput 并输值 | （§7.3.1.4 #L43471-#L43483） |
| 2b | 非 Boussinesq：材料密度 | Setup → Materials 中把流体密度定义为温度的函数 | （§7.3.1.4 #L43485-#L43487） |
| 2c | Boussinesq：操作温度 | Operating Conditions 中输入 Operating Temperature $T_0$ | （§7.3.1.4 #L43491） |
| 2d | Boussinesq：材料 | Create/Edit Materials 的 Density 选 boussinesq 并输常数；同处输入 Thermal Expansion Coefficient $\beta$ | （§7.3.1.4 #L43493-#L43495） |
| 3 | Setup → Boundary Conditions | 压力入口/出口指定的是重定义压力 $p'$（式7.68）；无外加强压梯度时进、出口输相同压力 $p'$ | （§7.3.1.4 #L43503） |
| 4 | Solution → Methods | 压力基求解器时 Pressure 推荐 PRESTO!；必要时近壁加密网格以解析边界层 | （§7.3.1.4 #L43505-#L43511） |

多流体材料时每种材料可独立选择是否使用 Boussinesq；若部分用部分不用，则上面两类参数都要设置（§7.3.1.4 #L43497）。

## 适用范围与边界

- 压力基求解器推荐 PRESTO!；近壁区需足够网格解析边界层（#L43509-#L43511）。
- 高瑞利数流动另有专门求解策略，见 [[Fluent高瑞利数流动求解策略与时间步估算]]。
- 传热问题通用设置另见 Solving Heat Transfer Problems（p.2164）（#L43515）。

## 相关

- [[FluentBoussinesq近似公式与适用限制]]
- [[Fluent操作密度与修正压力定义]]
- [[Fluent封闭域自然对流的求解方式选型-瞬态与Boussinesq稳态]]
- [[Fluent流动入口出口边界条件选型]]
- [[Ansys Fluent User's Guide]]
