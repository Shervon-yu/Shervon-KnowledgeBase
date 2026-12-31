---
type: concept
title: FluentLegacy混合平面-启用前提与不兼容模型
question: Fluent 的 Legacy Mixing Plane 模型在什么前提下才可用，与哪些湍流、组分、燃烧、多相或离散相情形不兼容？
description: §14.3.4：Legacy Mixing Plane 基于剖面边界交换，仅当 Turbo Model 下取消 Enable 时可用；LES、组分输运与燃烧、VOF 均不可用，DPM 仅可做非耦合计算且颗粒会离开混合平面定义域。
aliases: [Legacy Mixing Plane, Legacy 混合平面, 旧混合平面模型, 剖面边界交换]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.3（整节）
    lines: "#L58468-#L58959"
  - book: Ansys Fluent User's Guide
    section: §14.3.4 Legacy Mixing Plane Model 及限制
    lines: "#L58786-#L58806"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentGTI节距变化模型-PS-NPS-MP适用范围]]", "[[Fluent单参考系MRF设置]]", "[[Fluent求解模式与分析能力范围]]"]
supersedes: []
updated: 2026-12-31
---

# FluentLegacy混合平面-启用前提与不兼容模型

## 核心断言

Fluent 的 **Legacy Mixing Plane** 是基于 profile boundary exchange 的旧混合平面模型；它只在 **Turbo Model 下的 Enable 被取消** 时才可用，且不兼容 LES、组分输运与燃烧、VOF 以及耦合离散相计算（§14.3.4 #L58786-#L58806）。

## 启用前提

- Legacy 模型通过 text command 访问（原文该处未印出完整命令名，#L58788）；手册建议优先使用 GTI 中更新的 implicit mixing plane 模型（#L58790）。
- 仅当 `Turbo Model` 中未勾选 `Enable` 时 legacy mixing plane model 才可用（#L58792-#L58794）。

## 明确不兼容的模型

| 模型/设置 | 兼容性 | 说明 |
|---|---|---|
| LES 湍流模型 | 不可用 | #L58800 |
| 组分输运与燃烧模型 | 不可用 | #L58802 |
| VOF 多相模型 | 不可用 | #L58804 |
| 离散相 DPM（coupled flows） | 不可用 | 可做 non-coupled 计算，但需注意颗粒会离开 mixing plane 的定义域（particles leave the domain of the mixing plane） |

## 适用范围与边界

- 以上是 §14.3.4 的 Legacy 模型限制，不应套用于 GTI 的 Mixing Plane 界面：GTI MP 支持所有 Species models 与 UDS（见 [[FluentGTI节距变化模型-PS-NPS-MP适用范围]]）。
- Legacy 的启用、运动指定、界面几何、平均方法、固定压力水平、旋流与总焓守恒等设置见 §14.3.4.2（#L58826-#L58958）；其中固定压力水平仅适用于压力基不可压流（#L58920-#L58922）。
- 新版 GTI 的 MP 仅压力基耦合或密度基隐式，且瞬态仅限 Frame Motion；不要与本页 Legacy 的限制混同。

## 相关

- [[FluentGTI节距变化模型-PS-NPS-MP适用范围]]
- [[Fluent单参考系MRF设置]]
- [[Fluent求解模式与分析能力范围]]
- [[Ansys Fluent User's Guide]]
