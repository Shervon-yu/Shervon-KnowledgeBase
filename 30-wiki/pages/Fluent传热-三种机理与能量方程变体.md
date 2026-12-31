---
type: concept
title: Fluent传热-三种机理与能量方程变体
question: Fluent 中的传热包含哪三种机理，能量方程如何随所设传热方式变化？
description: 依据 §16.1，传热分导热、对流、辐射三种机理；Fluent 按所设传热方式求解相应的能量方程变体，并支持周期重复几何的传热预测以降低计算量。
aliases: [Fluent传热机理, conduction convection radiation, 能量方程变体, heat transfer mechanisms]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.1 Introduction
    lines: "#L63979-#L63982"
related:
  - "[[Fluent导热与对流传热求解设置流程]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
  - "[[Fluent周期传热-稳态周期温度场设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent传热-三种机理与能量方程变体

## 单点断言

传热可按 **导热（conduction）、对流（convection）、辐射（radiation）** 三种主要机理发生；Ansys Fluent 依据用户指定的传热方式**求解能量方程的一个变体**（§16.1，`#L63981`）。

## 依据

- 原文：“Heat transfer can occur by three main mechanisms: conduction, convection, and radiation.” 以及 “Ansys Fluent will solve a variation of the energy equation that takes into account the heat transfer methods you have specified.”（`#L63981`）
- 只涉及导热和/或对流的物理模型最简单；浮力驱动流/自然对流与辐射流更复杂（`#L63981`）。
- Fluent 还能预测周期重复几何中的传热，在某些情形下大幅降低计算量（`#L63981`；详见 [[Fluent周期传热-稳态周期温度场设置流程]]）。

## 边界

- 本页只交代机理分类与建模层次关系；求解步骤见 [[Fluent导热与对流传热求解设置流程]]，辐射模型见 [[Fluent辐射模型-启用入口与六种可选模型]]。
- “求解能量方程变体”是原文对模型行为的概括，各变体的离散与线化形式应以 Theory Guide 为准，本页不展开。

## 相关

- [[Fluent导热与对流传热求解设置流程]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
- [[Fluent周期传热-稳态周期温度场设置流程]]
