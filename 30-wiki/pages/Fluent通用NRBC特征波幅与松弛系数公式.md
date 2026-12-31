---
type: concept
title: Fluent通用NRBC特征波幅与松弛系数公式
question: General NRBC 的特征波幅 Li、特征速度 λi 与辅助量 di 怎么定义，压力出口/压力入口/质量通量/速度入口的入射波幅如何用松弛因子与边界值算，sigma 与 sigma2 默认多少？
description: General NRBC 局部正交系解重构 Euler 方程，由 di（式7.198）与波幅 Li（式7.199）组成，λ1=U1−c、λ2–4=U1、λ5=U1+c；入射切向波 L3=L4=0，压力/熵波用 Poinsot 线性松弛：出口 L1=K(P−P_exit)，K=σ1(1−M_max²)c/h（σ1=0.15）或 σ2C（σ2=5.0）；入口、质量通量及速度入口另有 L1、L2 式。
aliases: [General NRBC公式, Fluent LRM, 通用非反射边界理论]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.2.3
    lines: "#L47974-#L48066"
related: ["[[Fluent通用NRBC设置流程]]", "[[Fluent声学边界无反射模型选型]]", "[[FluentTurboNRBC特征波与Fourier修正公式]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent通用NRBC特征波幅与松弛系数公式

> 覆盖：《Ansys Fluent User's Guide》§7.7.2.3（#L47974-#L48066）。页型：P-01 单点断言页。

## 单点断言

通用 NRBC 先把 Euler 方程重构到 $X_1$ 垂直边界的局部正交系 $(X_1,X_2,X_3)$，以式7.198 的 $d_i$ 与式7.199 的波幅 $L_i$ 描述沿法向传播的波（式7.197）；出射波幅由内部外推的流场导数按式7.199 计算，入射波中切向速度波 $L_3=L_4=0$，压力与熵波幅用 Poinsot 线性松弛法（LRM）取与“局部边界原始变量 − 施加边界值”之差成比例，比例系数 $K$ 随边界类型与目标（无穷远松弛或指定平均压力）取式7.201–7.206（《Ansys Fluent User's Guide》#L47976-#L48066）。

## 依据

### 重构方程与特征量

|  |  |  |
|:---|:---:|---:|
| **符号式** | $d_1=\dfrac{1}{c^{2}}\left[L_2+\dfrac{1}{2}\left(L_5+L_1\right)\right],\quad d_2=\dfrac{1}{2}\left(L_5+L_1\right),\quad d_3=\dfrac{1}{2\rho c}\left(L_5-L_1\right)$ | （7.198） |
| **文字式** | $\text{连续辅助量}=\dfrac{1}{\text{声速}^{2}}\left[\text{熵波幅}+\dfrac{1}{2}\left(\text{压力波幅}+\text{压力波幅}\right)\right],\quad\text{能量辅助量}=\dfrac{1}{2}\left(\text{压力波幅}+\text{压力波幅}\right),\quad\text{法向速度辅助量}=\dfrac{1}{2\times\text{密度}\times\text{声速}}\left(\text{压力波幅}-\text{压力波幅}\right)$ |  |
| **符号式** | $d_4=L_3,\qquad d_5=L_4$ | （7.198） |
| **文字式** | $\text{第二切向辅助量}=\text{第二切向波幅},\qquad\text{第三切向辅助量}=\text{第三切向波幅}$ |  |

- 重构方程组式7.197 含连续、三个动量（m_i=ρU_i）与能量方程；在 NRBC 边界与内部控制方程一起用类似时间推进算法求解，得原始变量 (P,u,v,w,T)；每面须定义局部正交系与全局笛卡尔系 (X,Y,Z) 的变换以得全局速度 (u,v,w)（#L47976-#L47992）。原文能量方程中 d 的下标排印为 γ−1 分母与 $d_2$、$d_3$–$d_5$ 对应关系因 OCR 可能错位（原文式7.197 排版为 $\frac{1}{2}|V|^2 d_1+\frac{d_2}{(\gamma-1)}+m_1d_3+m_2d_4+m_3d_5$，OCR 待核）（#L47986）。
- 符号：P 压力、ρ 密度、U1 法向速度、U2/U3 切向速度、c 声速、γ 比热比、E 总能（#L47978-#L47988）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $L_1=\lambda_1\left(\dfrac{\partial P}{\partial x_1}-\rho c\dfrac{\partial U_1}{\partial x_1}\right),\quad L_2=\lambda_2\left(c^{2}\dfrac{\partial\rho}{\partial x_1}-\dfrac{\partial P}{\partial x_1}\right)$ | （7.199） |
| **文字式** | $\text{第一波幅}=\text{第一特征速度}\times\left(\dfrac{\partial\text{压力}}{\partial\text{法向坐标}}-\text{密度}\times\text{声速}\times\dfrac{\partial\text{法向速度}}{\partial\text{法向坐标}}\right),\quad\text{熵波幅}=\text{熵特征速度}\times\left(\text{声速}^{2}\dfrac{\partial\text{密度}}{\partial\text{法向坐标}}-\dfrac{\partial\text{压力}}{\partial\text{法向坐标}}\right)$ |  |
| **符号式** | $L_3=\lambda_3\dfrac{\partial U_2}{\partial x_1},\quad L_4=\lambda_4\dfrac{\partial U_3}{\partial x_1},\quad L_5=\lambda_5\left(\dfrac{\partial P}{\partial x_1}+\rho c\dfrac{\partial U_1}{\partial x_1}\right)$ | （7.199） |
| **文字式** | $\text{第二切向波幅}=\text{第二切向特征速度}\times\dfrac{\partial\text{第二切向速度}}{\partial\text{法向坐标}},\quad\text{第三切向波幅}=\text{第三切向特征速度}\times\dfrac{\partial\text{第三切向速度}}{\partial\text{法向坐标}},\quad\text{第五波幅}=\text{第五特征速度}\times\left(\dfrac{\partial\text{压力}}{\partial\text{法向坐标}}+\text{密度}\times\text{声速}\times\dfrac{\partial\text{法向速度}}{\partial\text{法向坐标}}\right)$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\lambda_1=U_1-c,\qquad\lambda_2=\lambda_3=\lambda_4=U_1,\qquad\lambda_5=U_1+c$ | （7.200） |
| **文字式** | $\text{第一特征速度}=\text{法向速度}-\text{声速},\qquad\text{熵与两切向特征速度}=\text{法向速度},\qquad\text{第五特征速度}=\text{法向速度}+\text{声速}$ |  |

- 亚声速流出：4 波离开域（λ2,λ3,λ4,λ5>0）、1 波入域（λ1<0）；亚声速流入：4 波入域（λ1–λ4<0）、1 波离域（λ5>0）（#L48018）。
- 出射波幅由式7.199 用内部外推的 $\partial P/\partial x_1,\partial\rho/\partial x_1,\partial U_1/\partial x_1,\partial U_2/\partial x_1,\partial U_3/\partial x_1$ 算得（#L48020）。

### 入射波幅（LRM）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $L_1=K(P-P_{exit})$ | （7.201） |
| **文字式** | $\text{第一波幅}=\text{松弛系数}\times(\text{边界面局部压力}-\text{施加的出口压力})$ |  |
| **符号式** | $K=\sigma_1\left(1-M_{max}^{2}\right)\dfrac{c}{h}$ | （7.202） |
| **文字式** | $\text{松弛系数}=\text{欠松弛因子}\times\left(1-\text{域内最大马赫数}^{2}\right)\times\dfrac{\text{声速}}{\text{域尺寸}}$ |  |
| **符号式** | $K=\sigma_2\,C$ | （7.203） |
| **文字式** | $\text{松弛系数}=\text{第二松弛因子}\times\text{比例常数}$ |  |

- 压力出口：P_exit 为施加出口压力、P 为边界局部压力；平均压力可向无穷远压力松弛（P_exit=P∞，用式7.202，σ1 默认 0.15），或强迫等于指定边界平均压力（用式7.203，σ2 默认 5.0）；密度基只提供总压选项且无其他选项；压力基 backflow 可选静压（P∞=对话框压力）或总压（P∞=由对话框总值算得的总压）；重要：期望平均压力选项仅密度基可用（#L48026-#L48046）。
- 式7.202 中原文符号说明声速 c、域尺寸 h、域内最大马赫数 M_max、欠松弛因子 σ1（默认 0.15）；式7.203 的 C 在原文只称“比例常数”，未给定义（#L48038-#L48042）。
- 压力入口（式7.204）：$L_1=K(P-P_{ext})$，$L_2=K[c^2(\rho-\rho_{ext})-(P-P_{ext})]$；P_ext、ρ_ext 由指定总压与总温算得（原文此处下标排印为 exit，OCR 待核）（#L48048-#L48052）。
- 质量通量边界（式7.205）与速度入口（式7.206）同形：$L_1=-K\rho c(U_1-U_{1,exit})$，$L_2=Kc^2(\rho-\rho_{exit})$；质量通量边界由指定质量通量与总温算施加出口速度/密度，速度入口由指定边界速度 $U_{1,exit}$ 与边界温度+外推压力算施加密度（#L48054-#L48066）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $L_1=-K\rho c\left(U_1-U_{1,exit}\right),\qquad L_2=Kc^{2}\left(\rho-\rho_{exit}\right)$ | （7.205）（7.206） |
| **文字式** | $\text{第一波幅}=-\text{松弛系数}\times\text{密度}\times\text{声速}\times(\text{法向速度}-\text{施加法向速度}),\qquad\text{熵波幅}=\text{松弛系数}\times\text{声速}^{2}\times(\text{密度}-\text{施加密度})$ |  |

## 适用范围与边界

- 正则化符号：$U_{exit}$、$\rho_{exit}$、$P_{ext}$ 的下标为原文记号；式7.204–7.206 中“exit/ext”按原文照录（其语义为施加值）（#L48050-#L48064，OCR 待核）。
- 式7.197 的完整方程组（五式）与式7.198 的 d1–d5 一一对应；本页仅列 d1–d5 与波幅定义，方程正文不再逐项重排。
- 设置界面、适用求解器与选项见 [[Fluent通用NRBC设置流程]]。

## 相关

- [[Fluent通用NRBC设置流程]]
- [[Fluent声学边界无反射模型选型]]
- [[FluentTurboNRBC特征波与Fourier修正公式]]
- [[Ansys Fluent User's Guide]]
