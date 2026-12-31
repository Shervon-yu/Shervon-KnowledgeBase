---
type: concept
title: FluentDPM-随机轨道追踪-DRW与NumberofTries规则
question: Fluent DPM 的随机轨道追踪中 Number of Tries 怎样决定轨迹计算次数与统计代表性，非稳态追踪时它被设为何值，多条随机轨迹的动量与质量如何分配？
description: 依据 Fluent 2024 R2 用户指南 §24.3.20.1，说明在 Turbulent Dispersion 页启用 Discrete Random Walk Model 并给 Number of Tries：输入 2 做两次、3 做三次轨迹计算，每次含新的湍流随机表示；tries 足够时得到统计展宽；非稳态颗粒追踪时 Number of Tries 设为 1；
aliases: [Stochastic Tracking, Number of Tries, Discrete Random Walk Model, Random Eddy Lifetime, turbulent dispersion]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L80727-#L80764"
related: ["[[FluentDPM随机轨道追踪-CL默认与RSM推荐值]]", "[[FluentDPM-两向湍流耦合-适用模型与颗粒阻尼判据]]", "[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-空间与时间交错-默认值与StaggeringFactor语义]]", "[[FluentDPM-多注射共同属性-Modify勾选与Apply规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-随机轨道追踪-DRW与NumberofTries规则

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 启用

对湍流流动，若用随机轨道技术模拟颗粒湍流扩散，须在 Set Injection Properties 的 Turbulent Dispersion 页启用 **Discrete Random Walk Model** 并指定 **Number of Tries**；随机轨道追踪用 DRW 模型将湍流速度脉动计入颗粒轨迹（§24.3.20.1，`#L80731-#L80737`）。

## Number of Tries 的语义

- 启用湍流扩散模型即在颗粒力平衡中计入 Turbulent velocity fluctuations（Theory Guide 式 12.22）；**若输入超过 1，轨迹会被计算多次**：输入 2 做两次轨迹计算，输入 3 做三次，依此类推；每次轨迹计算都包含对轨迹方程中湍流贡献的**新随机表示**（`#L80741`）。
- 请求足够多的 tries 时，所算轨迹包含颗粒流因湍流而展宽的统计表示（`#L80743`）。
- **非稳态颗粒追踪**：若使用随机轨道追踪，**Number of Tries 被设为 1**（`#L80743`）。
- **Random Eddy Lifetime** 可启用涡特征寿命随机化（式 12.33）（`#L80745`）。
- **Time Scale Constant $C_L$**（式 12.24）一般无需改默认 0.15；若用 Reynolds Stress 湍流模型（RSM），推荐 0.3（`#L80745-#L80749`）。详见已有专页 [[FluentDPM随机轨道追踪-CL默认与RSM推荐值]]。

## 单点断言：多轨迹的动量与质量分配

进行多次随机轨迹计算时，为该注射定义的**动量与质量被平均分配给多条颗粒/液滴轨迹**，从而在相间动量、热量与质量传递计算中被分散；因此在耦合计算中计入湍流扩散会对颗粒对连续相的作用产生显著影响（`#L80753`）。

## 相关

- [[FluentDPM随机轨道追踪-CL默认与RSM推荐值]]：$C_L$ 与 RSM 推荐值（§52.2 参考页）。
- [[FluentDPM-两向湍流耦合-适用模型与颗粒阻尼判据]]：颗粒对湍流的反作用。
- [[FluentDPM-适用边界-体积分数与Knudsen数限制]]：DPM 基本适用边界。
