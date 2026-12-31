---
type: concept
title: Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据
question: 高超声速流动的 Mach 口径、热化学非平衡判据是什么，为什么 Fluent 高焓高超声速首选密度基求解器？
description: 依据 §17.1：工程上常把 Mach>5 称高超声速但无统一起点；强激波后振动/电子内能激发，高温气体解离并可能电离；流动特征时间与松弛或化学反应时间同量级时为局部热化学非平衡；高焓高超声速因三大守恒方程强耦合首选 DBNS。
aliases: [Hypersonic Flow, 高超声速, Thermo-Chemical Non-Equilibrium, 热化学非平衡, DBNS]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.1 Introduction to Hypersonic Flows
  lines: "#L68001-#L68008"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent求解模式与分析能力范围]]", "[[Fluent高速数值HSN-启用流程与自适应专家模式]]", "[[Fluent高超声速空气解离-Damkohler数与温度区间]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据

## 定义与判据

- **Mach 口径**：超声速流动高于 Mach 5 通常称为高超声速（hypersonic），但文献对高超声速区起点的划分并不统一，没有明确界限（§17.1 #L68003）。
- **高温气体效应**：高超声速绕流出现很强激波，激波后温度大幅升高；温度足以激活与振动、电子激发相关的内能模式。Mach 数（及总焓）更高时，气体解离并最终电离，发生解离、复合、交换、电离等化学反应（#L68003）。
- **局部热化学非平衡判据**：当流动特征时间尺度与完成内能模式松弛或完成化学反应所需时间尺度大致同量级时，流动可处于局部热化学非平衡（locally thermo-chemical non-equilibrium）（#L68003）。
- 高超声速问题还可能同时涉及辐射、无线电黑障、低密度效应、壁面催化与壁面烧蚀，需要多学科处理（#L68003）。

## 求解器选择

PBNS（压力基）与 DBNS（密度基）都可用于从亚声速到超声速的宽流动范围；但 DBNS 因连续、动量、能量方程之间强耦合，尤其适合高焓高超声速流动模拟，并内置帮助稳健性与预测精度的数值方法与模型（§17.1 #L68005）。

## 适用范围与边界

- 本页只给高超声速现象与 DBNS 选型定位；高速数值 HSN、非平衡化学、双温模型等具体设置见相应页面。
- DBNS 的“尤其适合”不等于 PBNS 被禁止用于高超声速；手册明示两者均可覆盖到超声速范围，选择依据是高焓强耦合程度。

## 相关

- [[Fluent高速数值HSN-启用流程与自适应专家模式]]
- [[Fluent高超声速空气解离-Damkohler数与温度区间]]
- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[Ansys Fluent User's Guide]]
