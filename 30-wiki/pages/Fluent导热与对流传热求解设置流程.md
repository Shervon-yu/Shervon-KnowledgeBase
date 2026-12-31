---
type: howto
title: Fluent导热与对流传热求解设置流程
question: 在 Fluent 中建立导热/对流传热问题的标准设置步骤是什么？
description: 依据 §16.2.1，传热设置五步：开启能量方程、按需开启黏性加热、设进出口与壁面热边界、用 Conduction Manager 配置壁面导热、定义热容与导热系数；进口默认 300 K、壁面默认零热流。
aliases: [Fluent传热设置流程, Solving Heat Transfer Problems, 导热对流传热设置, 开启能量方程]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2 Modeling Conductive and Convective Heat Transfer
    lines: "#L63983-#L64733"
related:
  - "[[Fluent黏性加热-求解器默认与启用条件]]"
  - "[[Fluent传导管理器-壳体导热设置流程]]"
  - "[[Fluent壁面热条件-类型与输入项出现条件速查]]"
  - "[[Fluent传热-三种机理与能量方程变体]]"
supersedes: []
updated: 2026-12-31
---

# Fluent导热与对流传热求解设置流程

## 前提

模型为压力基或密度基都可在流体和/或固体域中包含传热；需启用相关物理模型、提供热边界条件、输入随温度变化的热物性（`#L63985-#L63987`）。本节只列传热模型自身必要的步骤，其他模型与边界照常定义（`#L64005`）。

## 步骤

1. **开启能量方程**：在模型树 `Setup/Models` 下右键 `Energy`，点击 `On`（`#L64007`；图 16.1）。
2. **（可选，仅压力基求解器）开启黏性加热**：`Setup → Models → Viscous Edit...`，在 Viscous Model 对话框启用 `Viscous Heating`。压力基默认忽略能量方程中的黏性加热项，密度基始终包含；剪切应力大（如润滑）和/或高速可压缩流应考虑开启（`#L64015-#L64019`）。非稳态算例应在计算开始时确定该选项，不建议计算中途更改（`#L64021-#L64023`）。
3. **设置热边界条件**：`Setup → Boundary Conditions`。流动进出口设温度；壁面可用以下任一种热条件（`#L64033-#L64043`）：
   - 指定热流（specified heat flux）
   - 指定温度（specified temperature）
   - 对流换热（convective heat transfer）
   - 外部辐射（external radiation）
   - 外部辐射与外部对流换热组合（combined external radiation and external convective heat transfer）

   进出口默认热边界为指定温度 **300 K**，壁面默认条件为**零热流（绝热）**（`#L64045`）。
4. **配置壁面导热（如涉及）**：对“薄壁”一维导热或壳壁三维导热，在 `Physics → Model Specific → Conduction Manager...` 中选择壁面并点击 `Settings...` 设定各壁面的导热参数（`#L64051-#L64063`；图 16.2）。详细步骤见 [[Fluent传导管理器-壳体导热设置流程]]。
5. **定义传热材料属性**：`Setup → Materials`。必须定义**热容（heat capacity）与导热系数（thermal conductivity）**，多项物性可写成温度函数（`#L64065-#L64069`）。

## 判据与注意

- 若应用包含**被固体区或壁面隔开的两个流体区**（如逆流换热器，图 16.3），两个流体都**不应使用 outflow 边界条件**；可为各 zone 选不同流体材料获得不同物性，但组分计算全计算域只能选一个 **mixture** 材料（§16.2.1.2，`#L64087-#L64091`）。
- 开启能量方程后建议用 Flux Reports 做**热平衡校核**以确认收敛（§16.2.3.3，`#L64415-#L64419`）。
- 图 16.1 说明：模型树 `Energy` 右键菜单中的 `On` 即启用入口；图 16.2 说明：Conduction Manager 列出壁面并以 `Settings...` 进入各壁面的导热设置。

## 相关

- [[Fluent黏性加热-求解器默认与启用条件]]
- [[Fluent传导管理器-壳体导热设置流程]]
- [[Fluent壁面热条件-类型与输入项出现条件速查]]
- [[Fluent传热-三种机理与能量方程变体]]
