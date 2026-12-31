---
type: concept
title: Fluent能量方程欠松弛-默认值与耦合取值
question: 压力基求解器中能量方程的欠松弛因子默认是多少，能量场与流场耦合时该怎么取？
description: 依据 §16.2.2.1–16.2.2.2，能量方程欠松弛因子默认 1.0（无论温度式还是焓式）；能量场通过变物性或浮力影响流场时建议取 0.8–1.0，完全解耦时可保持 1.0；焓式求解另有温度欠松弛默认 1.0。
aliases: [能量方程欠松弛因子, energy under-relaxation, URF energy, 温度欠松弛]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.2.1 Under-Relaxation of the Energy Equation
    lines: "#L64101-#L64117"
related:
  - "[[Fluent导热与对流传热求解设置流程]]"
  - "[[Fluent黏性加热-求解器默认与启用条件]]"
  - "[[Fluent传热分步求解-解耦与耦合策略选择]]"
  - "[[Fluent组分扩散能量源-求解器差异与关闭条件]]"
supersedes: []
updated: 2026-12-31
---

# Fluent能量方程欠松弛-默认值与耦合取值

## 单点断言

压力基求解器下，能量方程欠松弛因子**默认 1.0**（不论以温度式还是焓式求解）；当能量场通过**变物性或浮力**影响流场时应降到 **0.8–1.0**，当流场与温度场**解耦**（无变物性、无浮力）时通常可保持 1.0（§16.2.2.1，`#L64111`）。

## 依据

- 原文：“Ansys Fluent uses a default under-relaxation factor of 1.0 for the energy equation, regardless of the form in which it is solved (temperature or enthalpy).”（`#L64111`）
- 入口：`Solution → Controls`（`#L64103-#L64105`）。

## 焓式求解时的温度欠松弛

- 当采用**非绝热非预混燃烧模型**（以焓式解能量方程）时，Fluent 还会对温度做二次欠松弛：温度只按（已欠松弛的）焓变化的某一分数更新；温度和温度欠松弛默认也都为 1.0，可在 `Solution Controls` 任务页修改（§16.2.2.2，`#L64107-#L64117`）。
- 该二层欠松弛的用途：希望**焓场快速变化而温度响应（及其对物性的反馈）滞后**时有利（`#L64115`）。

## 边界

- 本页针对压力基求解器的能量/温度欠松弛；密度基同时求解流动与能量，不适用“先解流动再解能量”的分步策略（见 [[Fluent传热分步求解-解耦与耦合策略选择]]）。

## 相关

- [[Fluent导热与对流传热求解设置流程]]
- [[Fluent黏性加热-求解器默认与启用条件]]
- [[Fluent传热分步求解-解耦与耦合策略选择]]
- [[Fluent组分扩散能量源-求解器差异与关闭条件]]
