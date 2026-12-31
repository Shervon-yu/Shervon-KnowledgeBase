---
type: howto
title: Fluent太阳辐射-SolarIrradiation半透明壁设置流程
question: 使用 Solar Irradiation（DO 或 MC 的太阳辐照边界源）时，半透明壁 Radiation 标签怎样勾选 Use Beam Direction 与 Use Irradiation，光束方向符号和多波段如何处理？
description: 依据 §16.3.11.5.5，除半透明壁外其余边界按 DO/MC 常规设置；指定半透明壁为太阳辐照源：Wall → Radiation 标签选 BC Type=semi-transparent；勾 Use Beam Direction from Solar Load Model Settings 以采用 Radiation 对话框的太阳光束方向（注意 DO/MC 光束方向与太阳方向向量符。
aliases: [Solar Irradiation boundary setup, Use Beam Direction from Solar Load Model Settings, Use Irradiation from Solar Load Model Settings, 半透明壁太阳辐照设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.11.5.5 Solar Irradiation
    lines: "#L66396-#L66426"
related:
  - "[[Fluent太阳辐射-模型启用与太阳计算器设置流程]]"
  - "[[Fluent太阳辐射-光线追踪与太阳辐照选择]]"
  - "[[Fluent太阳辐射-Solar Irradiation选项输入与符号规则]]"
supersedes: []
updated: 2026-12-31
---

# Fluent太阳辐射-SolarIrradiation半透明壁设置流程

## 前提

- 已在 Radiation Model 对话框先启用 DO 或 MC，再选 Solar Irradiation，并填好太阳参数（`#L66204`、`#L66216`）。
- 采用 Solar Irradiation 时，除半透明壁外**所有边界按 DO 或 MC 常规设置**；只有指定的半透明壁作为太阳辐照源（`#L66398`）。

## 步骤

1. 打开作为太阳辐照源的半透明壁的 Wall 边界对话框 → `Radiation` 标签（图 16.56，`#L66400-#L66406`）。
2. `BC Type` 选 `semi-transparent`（`#L66408`）。
3. 在 Solar BC Options 下勾 `Use Beam Direction from Solar Load Model Settings`，使光束方向取自 Radiation 对话框的 Solar Load Model 设置（`#L66410`）。
   - **符号规则**：DO/MC 所需的光束方向与太阳负荷模型中的 sun direction vector **符号相反**——DO/MC 的 beam direction 是外部辐射（来自太阳）的传播方向，而太阳负荷模型的太阳向量指向太阳（`#L66414-#L66418`）。
4. 勾 `Use Irradiation from Solar Load Model Settings`，使 Radiation Model 对话框中的 Solar Load 设置为直接与漫射辐照赋值（`#L66420`）。
   - 多波段 DO/MC：直接与漫射辐照按**黑体发射权重因子**逐波段计算并施加（`#L66422`）；
   - 启用该选项时，beam width 自动设为**太阳所张角度**的默认值（此处原文度数数值缺失；§16.3.11.3 说明该选项启用时 DO 的 beam width 自动取太阳默认张角）（`#L66424`、`#L66070`）。
5. 点 OK。

## 边界

- Solar Irradiation 不把太阳作为能量方程热源，而是把辐照通量直接作为半透明壁边界条件，域内辐射传热由辐射模型求解（`#L66056`）。

## 相关

- [[Fluent太阳辐射-模型启用与太阳计算器设置流程]]
- [[Fluent太阳辐射-光线追踪与太阳辐照选择]]
- [[Fluent太阳辐射-Solar Irradiation选项输入与符号规则]]
