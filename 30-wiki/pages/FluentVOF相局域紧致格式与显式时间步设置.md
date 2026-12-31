---
type: concept
title: FluentVOF相局域紧致格式与显式时间步设置
question: Fluent 的 Phase Localized Compressive 格式何时需要，slope limiter 如何取值及有哪些限制？
description: Phase Localized Compressive 的用途、启用步骤、slope limiter 0/1/2 的取值表（表 26.11）与混合区规则、DEFINE_PROPERTY 自定义及过渡区限制。
aliases: ["Phase Localized Compressive", "slope limiter", "相局域紧致格式"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.3.10.2
    lines: "#L87668-#L87753"
related: ["[[FluentVOF显式子时间步与每迭代求解设置流程]]", "[[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVOF相局域紧致格式与显式时间步设置

> 覆盖：《Ansys Fluent User's Guide》（#L87668-#L87753）。页型：P-04 查表页。

## 查询对象与口径
查询键为 slope limiter 取值、启用入口与混合规则。

## 键值表


### 定义

Phase Localized Compressive Scheme 通过单独控制每一对相界面的 slope limiter，同时实现"弥散相的界面保持弥散、连续相界面保持锐利"（《Ansys Fluent User's Guide》§26.3.10.2 `#L87668`、`#L87680`）。显式 VOF 每个时间步分若干子时间步求解体积分数，子时间步由自由液面附近 Courant 数控制（§26.3.11 `#L87741-#L87753`）。

### 为什么需要相局域紧致（`#L87668-#L87680`）

常用界面格式要么对弥散界面较好、要么对锐利界面较好，不能同时满足两类需求；例如泥浆中的气泡、蒸发/冷凝罐、气体射流穿透液层等流动，既需要保持弥散相弥散，又需要保持连续相锐利（`#L87672-#L87676`）。Modified HRIC 与 Compressive 格式单独使用各有弊端（`#L87678`）；针对"弥散相呈弥散行为、连续相呈锐利行为"的情形提供本格式，本质是把 compressive 格式中的 slope limiter 按相界面对分别控制（`#L87680`）。

### 启用步骤（`#L87688-#L87700`）

1. 打开 Discretization 标签。该选项只对 VOF、Mixture 以及启用 Multi-Fluid VOF 的 Eulerian 可用，且须先在 Interface Modeling Options 对话框允许 Phase Localized Discretization。
2. 启用 Phase Localized Compressive Scheme。
3. 启用后 Solution Methods 中 Volume Fraction 会自动选为 Compressive 格式。
4. 对每一对相指定 slope limiter：0、1、2 或其间任意值。

**slope limiter 取值（Table 26.11，`#L87706-#L87713`）**：

| limiter | 含义（原文） | 说明 |
|:--|:--|:--|
| 0 | first order upwind | 最低压缩 |
| 1 | second order，受体积分数全局 min/max 限制 | 有界二阶 |
| 2 | compressive | 最强压缩 |
| 0–1 | first/second order 混合 | 介于两者 |
| 1–2 | second order/compressive 混合 | 介于两者 |

**取值规则（`#L87715-#L87727`）**：limiter 最小 0、最大 2；0 压缩最小、2 压缩最大。共享同一弥散相的界面不要取 2，推荐 0–1；连续相与连续相界面可取 0–2 任意值；连续相与弥散相之间的界面也可取 0–2 任意值。可用 `DEFINE_PROPERTY` UDF 实现随界面位置变化的离散。锐利界面过渡到弥散界面无问题；弥散界面过渡到锐利界面时，应在过渡区让 limiter 逐渐变化（`#L87729-#L87733`）。

### 适用范围与边界

- 相局域紧致格式仅支持 VOF、Mixture 与带 Multi-Fluid VOF 的 Eulerian，且须先在 Interface Modeling Options 允许（`#L87690`）。
- 显式格式才设 Volume Fraction Cutoff，见 [[Fluent多相流模型设置流程与体积分数格式]]。
- 稳态伪瞬态与 Coupled Level Set + VOF 见 [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]。

## 相关
- [[FluentVOF显式子时间步与每迭代求解设置流程]]
- [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]
- [[Ansys Fluent User's Guide]]
