---
type: concept
title: FluentUDS方程-单相通量与多相混合口径
question: Fluent 用户自定义标量（UDS）的单相输运方程有哪几种通量形式，多相流中逐相标量与混合标量的方程与混合量如何定义？
description: 依据 Fluent 2024 R2 §9.1，单相 UDS 按通量计算方式取式 9.1–9.4；多相流分逐相标量（式 9.5–9.6）与混合标量（式 9.7–9.12），混合密度、速度、扩散系数与源项按体积分数加权求和；固区 UDS 不计随动参考系下的对流项。
aliases: [UDS输运方程, 用户自定义标量方程, User-Defined Scalar Transport Equations, UDS多相]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §9.1
    lines: "#L53407-#L53658"
related: ["[[FluentUDS设置流程-单相与多相差异]]", "[[FluentUDS对流项选项-全局适用规则]]", "[[Fluent多相流模型设置流程与体积分数格式]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentUDS方程-单相通量与多相混合口径

## 单点断言

单相 UDS 输运方程为 $\partial(\rho\phi_k)/\partial t+\partial/\partial x_i(\rho u_i\phi_k-\Gamma_k\partial\phi_k/\partial x_i)=S_{\phi_k}$（式 9.1）；稳态时按对流项计算方式分别取无对流（式 9.2）、质量流量对流（式 9.3）或用户自定义通量（式 9.4）。多相流中，逐相标量只在所属相内求解（式 9.5–9.6），相间共享的标量按混合量求解（式 9.7），混合密度、速度、扩散系数与源项由体积分数加权求和（式 9.8–9.12）。

## 单相流（§9.1.2.1）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial \rho\phi_k}{\partial t}+\dfrac{\partial}{\partial x_i}\left(\rho u_i\phi_k-\Gamma_k\dfrac{\partial\phi_k}{\partial x_i}\right)=S_{\phi_k}$， $k=1,\cdots,N$ | （9-1） |
| **文字式** | $\dfrac{\partial\text{密度}\times\text{标量}_k}{\partial\text{时间}}+\dfrac{\partial}{\partial\text{坐标}_i}\left(\text{密度}\times\text{速度}_i\times\text{标量}_k-\text{扩散系数}_k\dfrac{\partial\text{标量}_k}{\partial\text{坐标}_i}\right)=\text{源项}_{\phi_k}$ |  |

式(9-1) 对应原文式 9.1（`#L53433-#L53435`）。$\Gamma_k$ 与 $S_{\phi_k}$ 由用户为每个标量方程提供；各向异性扩散时 $\Gamma_k$ 为张量，扩散项为 $\nabla\cdot(\boldsymbol{\Gamma}_k\cdot\nabla\phi_k)$，各向同性时可写为 $\Gamma_k I$（`#L53437-#L53439`）。

稳态按对流项取以下三式之一（`#L53441-#L53455`）：

- 不算对流项：$-\partial/\partial x_i(\Gamma_k\,\partial\phi_k/\partial x_i)=S_{\phi_k}$（式 9.2）。
- 用质量流量计算对流项：$\partial/\partial x_i(\rho u_i\phi_k-\Gamma_k\,\partial\phi_k/\partial x_i)=S_{\phi_k}$（式 9.3）。
- 自定义通量 UDF：$F=\int_S \rho\vec{u}\cdot d\vec{S}$（式 9.4）。

**注意**：固体区中的 UDS 不考虑带运动参考系（moving reference frames）时的对流项（`#L53459-#L53461`）。

## 多相流（§9.1.2.2）

逐相标量 $\phi_l^k$ 在相 $l$ 所占体积内求解（`#L53465-#L53471`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial \alpha_l\rho_l\phi_l^k}{\partial t}+\nabla\cdot\left(\alpha_l\rho_l\vec{u}_l\phi_l^k-\alpha_l\Gamma_l^k\nabla\phi_l^k\right)=S_l^k$ | （9-2） |
| **文字式** | $\dfrac{\partial\text{体积分数}_l\times\text{密度}_l\times\text{标量}_l^k}{\partial\text{时间}}+\nabla\cdot\left(\text{体积分数}_l\times\text{密度}_l\times\text{速度}_l\times\text{标量}_l^k-\text{体积分数}_l\times\text{扩散系数}_l^k\nabla\text{标量}_l^k\right)=\text{源项}_l^k$ |  |

式(9-2) 对应原文式 9.5；相 $l$ 质量通量 $F_l=\int_S \alpha_l\rho_l\vec{u}_l\cdot d\vec{S}$（式 9.6，`#L53473-#L53475`）。若标量是各相共享的物理场，则作为混合标量 $\phi^k$ 求解（式 9.7，`#L53477-#L53479`）：

- $\rho_m=\sum_l\alpha_l\rho_l$（式 9.8）；$\rho_m\vec{u}_m=\sum_l\alpha_l\rho_l\vec{u}_l$（式 9.9）；$F_m=\int_S\rho_m\vec{u}_m\cdot d\vec{S}$（式 9.10）；$\Gamma_m^k=\sum_l\alpha_l\Gamma_l^k$（式 9.11）；$S_m^k=\sum_lS_l^k$（式 9.12）（`#L53481-#L53491`）。
- 计算混合扩散系数须为各相材料分别指定各自的扩散系数（`#L53493`）。
- 若启用 user-defined mass flux 选项，式 9.6 与式 9.10 的质量通量须在对应标量输运方程中替换（`#L53495`）。

## 适用范围与边界

适用：Fluent 可对任意用户自定义标量按与组分质量分数相同的方式求解输运方程；每个标量须给定扩散系数与源项；单相与多相的根本差别是每个 UDS 必须关联到对应相域或混合域（`#L53419`、`#L53509`）。

## 相关

- 设置步骤与收敛措施见 [[FluentUDS设置流程-单相与多相差异]]。
- UDS 对话框对流项选项见 [[FluentUDS对流项选项-全局适用规则]]。
