---
type: concept
title: FluentMC模型-解质量指标与收敛监控
question: Monte Carlo 辐射解的质量用什么归一化标准差指标判断，阈值是多少，为什么不能只看残差？
description: 依据 §16.3.9.5，MC 用泊松统计的归一化标准差（标准差/均值）评估：壁面辐照通量最大值处若出现孤立小区域 >30% 提示采样不足，提高 Target Histories 可改善但增成本；辐射强度归一化标准差在可靠解中期望 <30%；因随机性残差难判收敛，建议建温度探针（Surface Report Definition）监控稳定性。
aliases: [Normalized Std Deviation, Wall Irradiation Flux 归一化标准差, Radiation Intensity 归一化标准差, MC 收敛判断, 蒙特卡洛辐射质量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.9.5 MC Solution Parameters
    lines: "#L65694-#L65710"
related:
  - "[[FluentMC模型-目标历史数默认值与超算原因]]"
  - "[[FluentMC模型-每体积簇目标单元数粗化]]"
  - "[[Fluent辐射解策略-各模型参数默认值速查]]"
supersedes: []
updated: 2026-12-31
---

# FluentMC模型-解质量指标与收敛监控

## 单点结论

MC 辐射解的质量用两个**归一化标准差**指标判断：`Wall Irradiation Flux.Normalized Std Deviation` 若在边界上出现孤立小区域 **>30%**，说明该区域面元采样不足（可提高 `Target Number of Histories`，代价是计算量）；`Radiation Intensity.Normalized Std Deviation` 在可靠的辐射场解中**期望小于 30%**（§16.3.9.5，`#L65702-#L65704`）。

## 依据：指标怎么算

- MC 求解器按 Poisson 统计估计标准差误差：把用户指定历史数分成若干组，每组内追踪采样历史在域内的发射、吸收、反射等相互作用，计算结束时每组给出关心的量（如辐照通量、吸收辐射）的值；由各组求均值和标准差，**归一化标准差 = 标准差 ÷ 均值**（`#L65700`）。
- `Wall Irradiation Flux.Normalized Std Deviation`：边界上某单元面处辐照通量的**最大**归一化标准差（`#L65702`）。
- `Radiation Intensity.Normalized Std Deviation`：单元内辐射强度的**最大**归一化标准差（`#L65704`）。
- 两个指标在 postprocessing 中可用（`#L65698`）。

## 收敛监控建议

- 因 MC 的随机性，尤其标准差较大时，只凭残差很难判断收敛；建议创建**温度探针**（例如 Surface Report Definition）并监控它在求解过程中的稳定性（`#L65706-#L65710`）。

## 边界

- 指标是最大局部值；原文只说"出现小孤立区域 >30%"与"单元内期望 <30%"，未定义全域平均阈值，本页不补推。

## 相关

- [[FluentMC模型-目标历史数默认值与超算原因]]
- [[FluentMC模型-每体积簇目标单元数粗化]]
- [[Fluent辐射解策略-各模型参数默认值速查]]
