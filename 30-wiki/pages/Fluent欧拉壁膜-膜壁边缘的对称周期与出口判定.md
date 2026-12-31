---
type: concept
title: Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定
question: Fluent 欧拉壁膜模型中，与 symmetry 或 periodic 流动边界相连的膜壁边缘如何处理，与任何指定膜壁、对称或周期边界都不相连的膜壁边缘又按什么边界处理？
description: 用户指南 §29.5：只有 Eulerian Film Wall 为膜壁；膜壁边缘连 symmetry/periodic 流动边界则按对称/周期处理；不连其他膜壁、对称或周期边界的边缘按液膜出口处理。
aliases: [film wall edge, film flow outlet, symmetry periodic film, 膜壁边缘, 液膜出口]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §29.5
    lines: "#L94368-#L94591"
related:
  - "[[Fluent欧拉壁膜-限制与不兼容功能速查]]"
  - "[[Fluent欧拉壁膜-膜壁边界与初始条件速查]]"
  - "[[Fluent欧拉壁膜-相变模型与接触角参数速查]]"
  - "[[Fluent欧拉壁膜-VOF转捩方向与阈值判据]]"
  - "[[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent欧拉壁膜-膜壁边缘的对称周期与出口判定

> 覆盖：《Ansys Fluent User's Guide》§29.5（#L94368-#L94591）

## 定义

膜壁（film wall）是在 Wall 对话框 Wall Film 标签中勾选 **Eulerian Film Wall** 后由 Fluent 指定的壁面；壁膜方程只在指定膜壁上求解（《Ansys Fluent User's Guide》§29.5，#L94370）。膜壁边缘的边界属性取决于它与什么相邻（#L94372）。

## 膜壁边缘判定表

| 膜壁边缘相邻对象 | 对液膜的边界处理 | 出处 |
|---|---|---|
| symmetry 流动边界或 periodic 流动边界 | 对液膜也分别按 **symmetry** 或 **periodic** 处理 | §29.5，#L94372 |
| 其他已指定的膜壁（designated film walls）、symmetry 边界、periodic 流动边界之外——即不与这些对象相连 | 按 **film flow outlets（液膜出口）** 处理，液膜液体在此离开指定膜壁 | §29.5，#L94372 |
| 其他指定膜壁 | 该膜壁边缘与膜壁相接（不按外露出口处理） | §29.5，#L94372 的排除条件 |

## 判据要点

- 判断边缘性质先看是否连接 symmetry/periodic 流动边界：连接则继承对称/周期；再看不连接其他膜壁/对称/周期的那类边缘 → 自动成为液膜出口（#L94372）。
- 液膜出口意味着液体从指定膜壁流出，而不是被壁面捕捉或自动延续；因此布置膜壁时，应把确实希望液膜流出的边缘留给“无相连边界”的情况（#L94372）。
- 该规则只适用于 EWF 的膜壁边缘；不是所有接触线/边缘都是出口（与其他指定膜壁相邻时不在 outlet 条件内）。

## 适用范围与边界

- 只有被指定为 film wall 的壁面求解壁膜方程；未指定的壁面不属于膜壁（#L94370）。
- 原文只列出这三类判定关系，未给出膜出口的质量/能量通量公式；这些量可在 Flux Reports 中报告（见 [[Fluent欧拉壁膜-能量通量报告仅计外边界传热]]）。
- 挡板零厚度壁交界与孤立膜壁不得共边的限制另见 §29.1（见 [[Fluent欧拉壁膜-限制与不兼容功能速查]]）。

## 相关

- [[Fluent欧拉壁膜-限制与不兼容功能速查]]：挡板交界与孤立膜壁共边限制。
- [[Fluent欧拉壁膜-膜壁边界与初始条件速查]]：Wall Film 标签的边界/初始/源项输入。
- [[Fluent欧拉壁膜-相变模型与接触角参数速查]]：膜壁相变与接触角。
- [[Fluent欧拉壁膜-VOF转捩方向与阈值判据]]：与膜厚相关的转捩。
- [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]：VOF 多相背景。
- [[Ansys Fluent User's Guide]]：出处原书。
