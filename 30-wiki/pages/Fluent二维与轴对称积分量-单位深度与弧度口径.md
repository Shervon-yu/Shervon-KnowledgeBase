---
type: concept
title: Fluent二维与轴对称积分量-单位深度与弧度口径
question: Fluent 对二维算例和轴对称算例的积分量分别按什么几何参考量计算？
description: §41.1、§41.13：二维积分量按单位深度 1 m 计，只能在 Reference Values 手动把 Depth 改为实际深度，且默认 1 m 不随长度单位显示而变；DPM 与流体质量流输入恒按 1 m 深度缩放；轴对称积分量按弧度角计。
aliases: [Fluent二维积分深度口径, Reference Depth, Reference Values Depth, 轴对称积分量]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.1 Reporting Conventions
  lines: "#L116736-#L116749"
- book: Ansys Fluent User's Guide
  section: §41.13.1 Setting Reference Values
  lines: "#L118202-#L118206"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentDPM与流体质量流输入-按1米深度缩放口径]]", "[[Fluent参考值-各参考量对应的后处理量速查]]", "[[Fluent参考值-边界自动取值不设定参考长度与面积]]", "[[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent二维与轴对称积分量-单位深度与弧度口径

## 单点断言

Fluent 中**二维算例的积分量一律按单位深度（1 m）计算**；要让它对应真实几何深度，唯一办法是在 **Reference Values** 任务页手动修改 **Depth**（§41.1 #L116736-#L116742，§41.13.1 #L118202-#L118206）。**轴对称算例的积分量按弧度角计**（§41.1 #L116742）。

## 依据与界面口径

| 项目 | 手册口径 | 出处 |
|---|---|---|
| 二维积分量默认深度 | 1 m；所有二维积分量按此单位深度求得 | §41.1 #L116736-#L116740 |
| 修改实际深度 | 仅在 Reference Values 任务页把 Depth 改成与二维网格实际深度一致 | §41.1 #L116740 |
| 长度单位变化的影响 | 默认参考深度 1 m 是固定的；在 Set Units 里改变长度单位显示不改变该默认值 | §41.13.1 #L118204 |
| Depth 的量纲与适用量 | Reference Depth 有长度量纲；参与计算报告的通量/力，以及 Surface Integrals、Volume Integrals 的 Area、Flow Rate、Mass Flow Rate、Volume 等面积/体积相关量 | §41.13.1 #L118202-#L118204 |
| 轴对称积分量 | 按弧度角（per radian angle）计 | §41.1 #L116742 |

- Depth 只在 Reference Values 任务页的 **Reference Depth** 输入框中设置；其单位独立于 Length，可在 Set Units 单独改长度显示单位，但不会自动把 1 m 的参考深度换成别的数值（§41.13.1 #L118204）。
- 二维算例若用三维几何深度建网格，却忘记把 Depth 从 1 m 改成实际厚度，所有二维积分量都会按 1 m 口径缩放；这不是求解器算错，而是后处理几何口径未对齐（§41.1 #L116738-#L116742）。
- 轴对称算例的积分量不要套用二维深度口径；手册明确按弧度角计（§41.1 #L116742）。

## 适用边界

- **本页只管几何参考口径**（二维深度、轴对称弧度）。DPM 与流体质量流输入的 1 m 缩放另见 [[FluentDPM与流体质量流输入-按1米深度缩放口径]]（§41.1 #L116744-#L116746）。
- Reference Values 的其他参考量（Area、Density、Velocity、Length、Pressure 等）如何映射到后处理量，见 [[Fluent参考值-各参考量对应的后处理量速查]]；Compute From 不自动设定参考长度与面积，见 [[Fluent参考值-边界自动取值不设定参考长度与面积]]。
- 积分报告入口与选项见 [[Fluent面积分-质量加权与面积加权均匀性指数的适用口径]] 与 [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]。

## 相关

- [[FluentDPM与流体质量流输入-按1米深度缩放口径]]
- [[Fluent通量报告-总热与显热口径及化学反应热源]]
- [[FluentDDPM通量报告-界内质量热率与读入数据后的更新条件]]
