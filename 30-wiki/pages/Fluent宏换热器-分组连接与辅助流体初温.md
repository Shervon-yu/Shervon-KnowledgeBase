---
type: concept
title: Fluent宏换热器-分组连接与辅助流体初温
question: 换热器组如何与上游组串联（组数、自连、创建后能否改连接），补充辅助流的正负号限制与物性假设是什么，辅助流体入口温度初值如何沿串联组传播与覆盖？
description: 依据 §16.5.3.3.2 与 §16.5.3.3.5–16.5.3.3.6，任一组最多一个上游组和一个下游组且不能与自身相连；上游组只能在创建该组时选择，之后 Replace 不改变连接，要改须删除连接的组重建。补充辅助流仅允许在组级、不允许单区；负辅助流绝对值须小于该组主辅助流入口流率；加入流假定与主入口辅助流同物性；须给流量、温度、干度。
aliases: [upstream heat exchanger group, supplementary auxiliary fluid stream, initializing auxiliary fluid temperature]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.5.3.3.2 Selecting the Upstream Heat Exchanger Group
    lines: "#L67531-#L67541"
  - book: Ansys Fluent User's Guide
    section: §16.5.3.3.5 Specifying Supplementary Auxiliary Fluid Streams
    lines: "#L67551-#L67557"
  - book: Ansys Fluent User's Guide
    section: §16.5.3.3.6 Initializing the Auxiliary Fluid Temperature
    lines: "#L67559-#L67563"
related:
  - "[[Fluent宏换热器-分组模型设置流程]]"
  - "[[Fluent宏换热器-限制条件]]"
  - "[[Fluent宏换热器-辅助流体物性与工况输入]]"
supersedes: []
updated: 2026-12-31
---

# Fluent宏换热器-分组连接与辅助流体初温

## 1. 上游组连接（`#L67533-#L67541`）

- 要把当前组与另一组**串联**，在 Model Data 标签的 Connectivity → Upstream 下拉选上游换热器组（`#L67533`）。
- 任一组最多有 **1 个上游组和 1 个下游组**；组不能连到自身（`#L67533`）。
- **连接只能在创建该组时指定**；之后即使修改并点 Replace，连接仍保留。要更改上游连接，必须**删除该连接的组并重建**（`#L67537-#L67541`）。

## 2. 补充辅助流（`#L67553-#L67557`）

- 补充辅助流的加入或移出可在**任意换热器组**使用；**不允许用于单个 zone**（`#L67553`）。
- 需指定补充辅助流的质量流量、温度与干度，以及不同主/辅流率下的传热数据（`#L67553`）。
- 假设：负辅助流（移出）的绝对值必须**小于**该换热器组的主辅助流入口流率（`#L67555`）；加入的流假定与主入口辅助流具有相同物性（`#L67557`）。

## 3. 辅助流体入口温度初始化（`#L67561-#L67563`）

- 当组连接到上游组时，Fluent 自动令本组入口辅助温度初猜 $T_{in,auxiliary}$ 等于上游组的 $T_{in,auxiliary}$；因此相连串联中首组的入口辅助温度边界条件自动传播为每个后续组的初猜（`#L67561`）。
- 可在 Initial Temperature 字段填值覆盖任意已连接组的 $T_{in,auxiliary}$ 以改善收敛；一旦覆盖，新值自动继续传播到更下游各组（`#L67561`）。
- 每当首组入口温度边界条件被修改，Fluent 相应更新每个下游组（`#L67561`）。
- 非均匀初温做法：先连接各组，再按流向顺序为每组设 $T_{in,auxiliary}$（`#L67563`）。
- 组内所有换热器必须使用固定入口辅助温度选项；组内各换热器的 $T_{in,auxiliary}$ 必须相同，不能通过 Ungrouped 对话框局部覆盖（`#L67567`）。

## 相关

- [[Fluent宏换热器-分组模型设置流程]]
- [[Fluent宏换热器-限制条件]]
- [[Fluent宏换热器-辅助流体物性与工况输入]]
