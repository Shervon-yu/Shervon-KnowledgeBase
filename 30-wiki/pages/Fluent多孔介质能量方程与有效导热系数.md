---
type: concept
title: Fluent多孔介质能量方程与有效导热系数
question: Fluent 多孔介质的平衡与非平衡热模型各解什么方程，有效导热系数 k_eff 怎么算，非平衡模型的源项是什么？
description: 多孔区只修正能量方程的导热通量与瞬态项：平衡模型用有效导热系数 k_eff=γk_f+(1−γ)k_s 并在瞬态项计入固体热惯性；非平衡模型用与多孔流体区空间重合的 solid zone（dual cell），流固各解一条能量方程，通过 h_fs·A_fs·(T_s−T_f) 与反向项耦合传热。
aliases: [多孔介质能量方程, 多孔有效导热系数, nonequilibrium thermal porous]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.4
    lines: "#L41901-#L41965"
related: ["[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[Fluent多孔介质表观速度与物理速度公式差异]]", "[[Fluent多孔跃迁边界压降公式与使用要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质能量方程与有效导热系数

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.4（#L41901-#L41965），节属 §7.2（#L41501-#L43408）

## 定义

Fluent 在多孔区求解标准能量输运方程（Theory Guide 式5.1），仅对导热通量与瞬态项作修正（《Ansys Fluent User's Guide》§7.2.3.4 #L41903）。分平衡热模型与非平衡热模型（dual cell 方法）（#L41905、#L41929）。

## 判据/计算

### 平衡热模型（式7.12–7.13）

假定多孔介质与流体热平衡：导热通量用有效导热系数，瞬态项计入固体区域的热惯性（#L41907）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial}{\partial t}\left(\gamma\rho_{f}E_{f}+\left(1-\gamma\right)\rho_{s}E_{s}\right)+\nabla\cdot\left(\vec{v}\left(\rho_{f}E_{f}+p\right)\right)=S_{f}^{h}+\nabla\cdot\left[k_{eff}\nabla T-\left(\sum_{i}h_{i}J_{i}\right)+\left(\vec{\tau}\cdot\vec{v}\right)\right]$ | （7.12） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\text{孔隙率}\times\text{流体密度}_{\text{【kg/m³】}}\times\text{流体总能量}_{\text{【J/kg】}}+\left(1-\text{孔隙率}\right)\times\text{固体密度}_{\text{【kg/m³】}}\times\text{固体总能量}_{\text{【J/kg】}}\right)+\nabla\cdot\left(\text{速度矢量}_{\text{【m/s】}}\times\left(\text{流体密度}_{\text{【kg/m³】}}\times\text{流体总能量}_{\text{【J/kg】}}+\text{压力}_{\text{【Pa】}}\right)\right)=\text{流体焓源项}_{\text{【W/m³】}}+\nabla\cdot\left[\text{有效导热系数}_{\text{【W/(m·K)】}}\nabla\text{温度}_{\text{【K】}}-\left(\sum_{i}\text{焓}_{i,\text{【J/kg】}}\times\text{扩散通量}_{i,\text{【kg/(m²·s)】}}\right)+\left(\text{剪切应力张量}_{\text{【Pa】}}\cdot\text{速度矢量}_{\text{【m/s】}}\right)\right]$ |  |

符号：$E_f$ 流体总能量、$E_s$ 固体介质总能量、$\rho_f$ 流体密度、$\rho_s$ 固体介质密度、$\gamma$ 孔隙率（OCR 原文作“proximity of the medium”，疑 OCR 错误，按上下文应为 porosity，标「OCR 待核」）、$k_{eff}$ 介质有效导热系数、$S_f^h$ 流体焓源项（#L41915）。有效导热系数取流体与固体导热率的体积平均（#L41917-#L41919）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $k_{eff}=\gamma k_{f}+\left(1-\gamma\right)k_{s}$ | （7.13） |
| **文字式** | $\text{有效导热系数}_{\text{【W/(m·K)】}}=\text{孔隙率}\times\text{流体相导热系数}_{\text{【W/(m·K)】}}+\left(1-\text{孔隙率}\right)\times\text{固体介质导热系数}_{\text{【W/(m·K)】}}$ |  |

$k_f$ 为流体相导热系数（含湍流贡献 $k_t$），$k_s$ 为固体介质导热系数；$k_f$、$k_s$ 可用 UDF 计算（#L41923-#L41925）。各向异性有效导热系数也可用 UDF 指定：此时流体各向同性贡献 $\gamma k_f$ 加到固体各向异性导热矩阵的对角元素上（#L41927）。

### 非平衡热模型（式7.14–7.15）

定义与多孔 fluid zone 空间重合的 solid zone，该 solid zone 只在传热上与流体交互；流、固能量守恒方程分别求解（#L41931）。

流体区（#L41933）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial}{\partial t}\left(\gamma\rho_{f}E_{f}\right)+\nabla\cdot\left(\vec{v}\left(\rho_{f}E_{f}+p\right)\right)=\nabla\cdot\left(\gamma k_{f}\nabla T_{f}-\left(\sum_{i}h_{i}J_{i}\right)+\left(\vec{\tau}\cdot\vec{v}\right)\right)+S_{f}^{h}+h_{fs}A_{fs}\left(T_{s}-T_{f}\right)$ | （7.14） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\text{孔隙率}\times\text{流体密度}_{\text{【kg/m³】}}\times\text{流体总能量}_{\text{【J/kg】}}\right)+\nabla\cdot\left(\text{速度矢量}_{\text{【m/s】}}\times\left(\text{流体密度}_{\text{【kg/m³】}}\times\text{流体总能量}_{\text{【J/kg】}}+\text{压力}_{\text{【Pa】}}\right)\right)=\nabla\cdot\left(\text{孔隙率}\times\text{流体相导热系数}_{\text{【W/(m·K)】}}\nabla\text{流体温度}_{\text{【K】}}-\left(\sum_{i}\text{焓}_{i,\text{【J/kg】}}\times\text{扩散通量}_{i,\text{【kg/(m²·s)】}}\right)+\left(\text{剪切应力张量}_{\text{【Pa】}}\cdot\text{速度矢量}_{\text{【m/s】}}\right)\right)+\text{流体焓源项}_{\text{【W/m³】}}+\text{界面传热系数}_{\text{【W/(m²·K)】}}\times\text{界面面积密度}_{\text{【1/m】}}\times\left(\text{固体温度}_{\text{【K】}}-\text{流体温度}_{\text{【K】}}\right)$ |  |

固体区（#L41937）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial}{\partial t}\left(\left(1-\gamma\right)\rho_{s}E_{s}\right)=\nabla\cdot\left(\left(1-\gamma\right)k_{s}\nabla T_{s}\right)+S_{s}^{h}+h_{fs}A_{fs}\left(T_{f}-T_{s}\right)$ | （7.15） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\left(1-\text{孔隙率}\right)\times\text{固体密度}_{\text{【kg/m³】}}\times\text{固体总能量}_{\text{【J/kg】}}\right)=\nabla\cdot\left(\left(1-\text{孔隙率}\right)\times\text{固体介质导热系数}_{\text{【W/(m·K)】}}\nabla\text{固体温度}_{\text{【K】}}\right)+\text{固体焓源项}_{\text{【W/m³】}}+\text{界面传热系数}_{\text{【W/(m²·K)】}}\times\text{界面面积密度}_{\text{【1/m】}}\times\left(\text{流体温度}_{\text{【K】}}-\text{固体温度}_{\text{【K】}}\right)$ |  |

符号：$h_{fs}$ 为流/固界面传热系数，$A_{fs}$ 为界面面积密度 = 流固界面面积 / 多孔 zone 体积，$T_f$、$T_s$ 为流体、固体温度，$S_f^h$、$S_s^h$ 为流体、固体焓源项（#L41951-#L41961）。非平衡热模型源项分别由 $h_{fs}A_{fs}(T_f-T_s)$ 与 $h_{fs}A_{fs}(T_s-T_f)$ 表示（#L41965）。

## 适用范围与边界

- 非平衡模型的 solid zone 与 porous fluid zone 空间重合，仅通过传热耦合（#L41931）。
- solid motion 不支持与采用非平衡热模型的多孔 fluid zone 重合的 solid zone；Non-Premixed Combustion 与采用非平衡热模型的多孔 fluid zone 不兼容（§7.2.3.1 #L41803-#L41807）。
- 默认（平衡）模型假定多孔介质与流体热平衡；非平衡用 dual cell 方案分别解（#L41907、#L41931）。

## 相关

- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[Fluent多孔介质表观速度与物理速度公式差异]]
- [[Fluent多孔跃迁边界压降公式与使用要点]]
- [[Ansys Fluent User's Guide]]
