---
type: concept
title: FluentDPM与流体质量流输入-按1米深度缩放口径
question: Fluent 中 DPM 与流体质量流输入在二维算例里按 1 m 深度缩放还是随 Reference Depth 变化？
description: §41.1：DPM 与 fluid massflow 输入始终按 1 m 深度缩放；当 Reference Depth 设为 0.5 m 时，Fluent 把体积分所得质量流减半后作为该输入使用，而不是把参考深度口径传给输入。
aliases: [DPM质量流按1米深度, mass flow input 1 m depth, Reference Depth DPM, 二维颗粒质量流缩放]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.1 Reporting Conventions
  lines: "#L116744-#L116746"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent二维与轴对称积分量-单位深度与弧度口径]]", "[[FluentDPM报告定义-报告类型与适用条件速查]]", "[[FluentDPM-蒸发质量扩展汇总报告启用流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM与流体质量流输入-按1米深度缩放口径

## 单点断言

Fluent 的 **DPM（离散相模型）与流体质量流输入恒定按 1 m 深度缩放**，不采用 Reference Depth 的读数；改变参考深度只会改变 Fluent 对输入的换算系数（§41.1 #L116746）。

## 手册依据

- 手册在 §41.1 的注意事项中把 DPM 与 fluid massflow 输入单列出来：这两类输入总是按 **1 m depth** 缩放（§41.1 #L116746）。
- 手册给的换算例子：若 **Reference Depth = 0.5 m**，而输入的质量流是对某个体积分流量求得的，则 Fluent 会把这个**体积分质量流减半**后使用（§41.1 #L116746）。
- 对比：二维报告积分量本身用 Reference Depth 对应的实际深度口径（默认 1 m），而 DPM 与质量流输入始终用 1 m 深度口径（§41.1 #L116736-#L116746）。两者不是同一个口径，不能互相替代。

## 实际设置含义

| 场景 | Reference Depth | 输入/报告口径 |
|---|---|---|
| 二维报告积分量（Area、Flow Rate、Mass Flow Rate、Volume 等） | 默认 1 m，可手动改为实际深度 | 按所设 Depth 计算 |
| DPM 质量流输入、流体质量流输入 | 任意值 | 始终按 1 m 深度缩放 |
| Reference Depth = 0.5 m 时输入体积分质量流 | 0.5 m | 输入值先除以 2（减半）再进入求解 |

- 因此二维模型若用 0.5 m 深度，并希望颗粒或质量流输入对应真实全厚度流量，应把输入值直接按“整个实际厚度”的量给出还是按手册的换算关系折算，必须先按上表判断 Fluent 施加的 1 m 缩放，不能误以为修改 Reference Depth 就同步改了输入口径（§41.1 #L116746）。
- 本口径属于后处理/输入约定，不改变 DPM 物理模型本身；DPM 报告类型见 [[FluentDPM报告定义-报告类型与适用条件速查]]。

## 相关

- [[Fluent二维与轴对称积分量-单位深度与弧度口径]]
- [[FluentDPM报告定义-报告类型与适用条件速查]]
- [[FluentDPM逃逸质量-逐注射报告须在首次注入前启用TUI]]
- [[FluentDPM-蒸发质量扩展汇总报告启用流程]]
