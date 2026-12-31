---
type: concept
title: FluentDO能量耦合-光学厚度阈值与作用
question: 什么情况下应开启 DO/Energy Coupling，它如何加速收敛，适用于灰模型还是非灰模型？
description: 依据 §16.3.5.3，光学厚度大于 10 的应用可启用 DO/Energy Coupling：在每个单元内把能量方程与强度方程联立同时求解，从而加速有限体积辐射传热格式的收敛；灰辐射与非灰辐射模型均可使用。
aliases: [DO/Energy Coupling, DO 能量耦合, 光学厚度大于10, DO 与能量方程耦合]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.5.3 Enabling DO/Energy Coupling
    lines: "#L65242-#L65248"
related:
  - "[[FluentDO模型-角度离散与像素化设置]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
  - "[[Fluent辐射解策略-各模型参数默认值速查]]"
supersedes: []
updated: 2026-12-31
---

# FluentDO能量耦合-光学厚度阈值与作用

## 单点结论

光学厚度**大于 10** 的应用可在 Radiation Model 对话框勾选 `DO/Energy Coupling`：Fluent 在每个单元内**联立能量方程与辐射强度方程并同时求解**，以加速有限体积辐射传热格式的收敛；该选项对**灰辐射与非灰辐射模型均可使用**（§16.3.5.3，`#L65244`）。

## 依据

- 原文只给出光学厚度 >10 的适用门槛；机制为逐单元耦合求解 energy 与 intensity 两套方程（`#L65244`）。
- 对话框状态见原文图 16.25（`#L65246-#L65248`）。

## 边界

- 未启用时为 DO 与能量方程分离求解的默认模式；普通问题默认 DO 欠松弛 1.0 足够，光学厚度大时也可能收敛缓慢或振荡，可用欠松弛缓解（见 [[Fluent辐射解策略-各模型参数默认值速查]]）。
- 本页光学厚度为辐射传输的无量纲量，按原文只给阈值，不另行推导。

## 相关

- [[FluentDO模型-角度离散与像素化设置]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
- [[Fluent辐射解策略-各模型参数默认值速查]]
