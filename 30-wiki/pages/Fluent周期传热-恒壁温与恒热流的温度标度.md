---
type: concept
title: Fluent周期传热-恒壁温与恒热流的温度标度
question: 恒壁温与恒热流两种周期传热工况下，Fluent 用什么温度标度或温度增长率 σ 使周期边界条件闭合？
description: 依据 §16.4.2，恒壁温时按 θ=(T(r)−T_wall)/(T_bulk,inlet−T_wall) 标度，入口体平均温度 T_bulk,inlet=∫T|ρv·dA|/∫|ρv·dA|（对整个入口周期边界积分），是标度温度 θ 满足周期条件而非实际 T；
aliases: [periodic temperature theta, periodic bulk temperature ratio, sigma periodic temperature gradient, 周期传热理论]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.4.2.1 Definition of the Periodic Temperature for Constant-Temperature Wall Conditions
    lines: "#L66646-#L66656"
  - book: Ansys Fluent User's Guide
    section: §16.4.2.2 Definition of the Periodic Temperature Change σ for Specified Heat Flux Conditions
    lines: "#L66660-#L66670"
related:
  - "[[Fluent周期传热-约束条件]]"
  - "[[Fluent周期传热-恒壁温收敛监控体平均温度比]]"
  - "[[Fluent周期传热-稳态周期温度场设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent周期传热-恒壁温与恒热流的温度标度

## 1. 恒壁温：标度温度 θ

流体沿周期域流动时温度趋近壁温，实际温度场 $T(\vec r)$ 并非周期；但按下式标度后的 $\theta$ 满足周期条件（`#L66648-#L66656`，式 16.17、16.18）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\theta=\dfrac{T(\vec r)-T_{wall}}{T_{bulk,inlet}-T_{wall}}$ | （16.17） |
| **文字式** | $\text{标度温度}=\dfrac{\text{实际局部温度}-\text{壁面温度}}{\text{入口体平均温度}-\text{壁面温度}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $T_{bulk,inlet}=\dfrac{\displaystyle\int_A T\left|\rho\vec v\cdot d\vec A\right|}{\displaystyle\int_A\left|\rho\vec v\cdot d\vec A\right|}$ | （16.18） |
| **文字式** | $\text{入口体平均温度}=\dfrac{\displaystyle\int_{\text{入口周期边界}}\text{温度}\times\left|\text{密度}\times\text{速度向量}\cdot d\text{面积向量}\right|}{\displaystyle\int_{\text{入口周期边界}}\left|\text{密度}\times\text{速度向量}\cdot d\text{面积向量}\right|}$ |  |

- 积分在入口周期边界 $A$ 上进行（`#L66656`）；满足周期条件的是标度温度 $\theta$，不是实际温度 $T$（`#L66656`）。
- 求解时入口体平均温度由 Periodic Conditions 对话框的 Upstream Bulk Temperature 指定（`#L66718`）；定壁温条件下它不能等于壁温，否则得到全域恒温的平凡解（`#L66724`）。

## 2. 恒热流：温度增长梯度 σ

恒热流时未标度温度场类比周期流动中的压力场（`#L66662`，式 16.19、16.20）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{T(\vec r+\vec L)-T(\vec r)}{L}=\dfrac{T(\vec r+2\vec L)-T(\vec r+\vec L)}{L}=\sigma$ | （16.19） |
| **文字式** | $\dfrac{\text{下一周期同位置温度}-\text{本周期同位置温度}}{\text{周期长度}}=\dfrac{\text{再下一周期同位置温度}-\text{下一周期同位置温度}}{\text{周期长度}}=\text{温度梯度}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\sigma=\dfrac{Q}{\dot m c_p L}=\dfrac{T_{bulk,exit}-T_{bulk,inlet}}{L}$ | （16.20） |
| **文字式** | $\text{温度梯度}=\dfrac{\text{域内总热量加入}}{\text{质量流量}\times\text{定压比热}\times\text{周期长度}}=\dfrac{\text{出口体平均温度}-\text{入口体平均温度}}{\text{周期长度}}$ |  |

其中 $\vec L$ 为域周期长度向量，$Q$ 为域内总热量加入，$\dot m$ 为指定或计算所得质量流量（`#L66666-#L66670`）。

## 相关

- [[Fluent周期传热-约束条件]]
- [[Fluent周期传热-恒壁温收敛监控体平均温度比]]
- [[Fluent周期传热-稳态周期温度场设置流程]]
