---
type: concept
title: Fluent多孔介质表观速度与物理速度公式差异
question: Fluent 多孔介质的表观速度与物理速度公式差在哪，改用物理速度后阻力系数和入口流量要不要重算？
description: 默认表观速度 v_superficial=γ·v_physical，输运方程微分项不含孔隙率且区内速度与区外连续，不能预测多孔区速度增大；物理速度方案在全部输运项含 γ 并解真实速度（单相式7.17–7.19，多相式7.20–7.22）。两阻力系数仍按表观速度导出并由 Fluent 自动换算，入口质量流量也按表观速度算，因此同流量同系数下两方案压降相同；用户自定义源项不计孔隙率。
aliases: [superficial vs physical velocity, 多孔物理速度, porous physical velocity]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.7
    lines: "#L41981-#L42077"
related: ["[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[Fluent多孔介质能量方程与有效导热系数]]", "[[Fluent多孔跃迁边界压降公式与使用要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质表观速度与物理速度公式差异

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.7（#L41981-#L42077），节属 §7.2（#L41501-#L43408）

## 定义

默认 Fluent 按体积流量计算表观（superficial）速度（《Ansys Fluent User's Guide》§7.2.3.7 #L41983）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\vec{v}_{superficial}=\gamma\vec{v}_{physical}$ | （7.16） |
| **文字式** | $\text{表观速度矢量}_{\text{【m/s】}}=\text{孔隙率}\times\text{物理速度矢量}_{\text{【m/s】}}$ |  |

$\gamma$ 为介质孔隙率，定义为流体占据体积与总体积之比（#L41987）。可在 Cell Zone Conditions task page 的 Porous Formulation 改用 Physical Velocity；默认是 Superficial Velocity（#L41991）。

## 判据/计算

### 表观速度方案的局限（#L41989）

表观速度在多孔区内与区外相同，且输运方程微分项不含孔隙率；因此不能反映流过多孔区时速度应有的增大，在速度值与速度梯度重要时结果不准。需更高精度时须在全流场解真实（物理）速度，并把孔隙率纳入输运方程所有项（#L41989）。

### 单相物理速度方程（式7.17–7.19）

一般标量 $\phi$ 的控制方程（各向同性多孔介质）（#L41995-#L41997）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial\left(\gamma\rho\phi\right)}{\partial t}+\nabla\cdot\left(\gamma\rho\vec{v}\phi\right)=\nabla\cdot\left(\gamma\Gamma\nabla\phi\right)+S_{\phi}$ | （7.17） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\text{孔隙率}\times\text{密度}_{\text{【kg/m³】}}\times\text{标量}\phi\right)+\nabla\cdot\left(\text{孔隙率}\times\text{密度}_{\text{【kg/m³】}}\times\text{速度矢量}_{\text{【m/s】}}\times\text{标量}\phi\right)=\nabla\cdot\left(\text{孔隙率}\times\text{扩散系数}_{\text{【kg/(m·s)】}}\nabla\text{标量}\phi\right)+\text{源项}_{\phi}$ |  |

质量守恒（#L42001）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial\left(\gamma\rho\right)}{\partial t}+\nabla\cdot\left(\gamma\rho\vec{v}\right)=0$ | （7.18） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\text{孔隙率}\times\text{密度}_{\text{【kg/m³】}}\right)+\nabla\cdot\left(\text{孔隙率}\times\text{密度}_{\text{【kg/m³】}}\times\text{速度矢量}_{\text{【m/s】}}\right)=0$ |  |

动量守恒（#L42003）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial\left(\gamma\rho\vec{v}\right)}{\partial t}+\nabla\cdot\left(\gamma\rho\vec{v}\vec{v}\right)=-\gamma\nabla p+\nabla\cdot\left(\gamma\vec{\tau}\right)+\gamma\vec{B}_{f}-\left(\dfrac{\gamma^{2}\mu}{K}\vec{v}+\dfrac{\gamma^{3}C_{2}}{2}\rho\left|\vec{v}\right|\vec{v}\right)$ | （7.19） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\text{孔隙率}\times\text{密度}_{\text{【kg/m³】}}\times\text{速度矢量}_{\text{【m/s】}}\right)+\nabla\cdot\left(\text{孔隙率}\times\text{密度}_{\text{【kg/m³】}}\times\text{速度矢量}_{\text{【m/s】}}\times\text{速度矢量}_{\text{【m/s】}}\right)=-\text{孔隙率}\times\nabla\text{压力}_{\text{【Pa】}}+\nabla\cdot\left(\text{孔隙率}\times\text{应力张量}_{\text{【Pa】}}\right)+\text{孔隙率}\times\text{体积力}_{\text{【N/m³】}}-\left(\dfrac{\text{孔隙率}^{2}\times\text{动力黏度}_{\text{【Pa·s】}}}{\text{渗透率}_{\text{【m²】}}}\times\text{速度矢量}_{\text{【m/s】}}+\dfrac{\text{孔隙率}^{3}\times\text{惯性阻力系数}_{\text{【1/m】}}}{2}\times\text{密度}_{\text{【kg/m³】}}\times\left|\text{速度矢量}_{\text{【m/s】}}\right|\times\text{速度矢量}_{\text{【m/s】}}\right)$ |  |

末项为孔壁施加于流体的粘性与惯性阻力（#L42005）。

### 物理速度下阻力系数与流量的三点规则

| 规则 | 内容 | 出处 |
|:---|:---|:---|
| 阻力系数仍按表观速度导出 | Fluent 假定输入的阻力系数基于以表观速度建立的经验关联，会自动换算成与物理速度方案相容的形式 | #L42009-#L42013 |
| 入口质量流量按表观速度算 | 同入口质量流量、同阻力系数时，物理速度与表观速度两方案应得到相同的多孔区压降 | #L42017 |
| 用户自定义源项不计孔隙率 | 若需计入孔隙率效应，须自行写进源项定义；适用于 Fluent 所有用户自定义源项 | #L42021、#L42033 |

### 多相物理速度方程（式7.20–7.22）

各向同性多孔介质第 $q$ 相标量 $\phi_q$ 方程（#L42025-#L42027）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial\left(\gamma\alpha_{q}\rho_{q}\phi_{q}\right)}{\partial t}+\nabla\cdot\left(\gamma\alpha_{q}\rho_{q}\vec{v}_{q}\phi_{q}\right)=\nabla\cdot\left(\gamma\Gamma_{q}\nabla\phi_{q}\right)+S_{\phi,q}$ | （7.20） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\text{孔隙率}\times\text{相体积分数}_{q}\times\text{相密度}_{q,\text{【kg/m³】}}\times\text{相标量}\phi_{q}\right)+\nabla\cdot\left(\text{孔隙率}\times\text{相体积分数}_{q}\times\text{相密度}_{q,\text{【kg/m³】}}\times\text{相速度矢量}_{q,\text{【m/s】}}\times\text{相标量}\phi_{q}\right)=\nabla\cdot\left(\text{孔隙率}\times\text{相扩散系数}_{q}\times\nabla\text{相标量}\phi_{q}\right)+\text{相源项}_{\phi,q}$ |  |

该通式适用于 Eulerian 多相模型中其他输运方程（粒相动量与能量、湍流、species 输运）（#L42035）。连续性方程（#L42043）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial}{\partial t}\left(\gamma\alpha_{q}\rho_{q}\right)+\nabla\cdot\left(\gamma\alpha_{q}\rho_{q}\vec{v}_{q}\right)=\gamma\sum_{p\neq q}^{n}\left(\dot{m}_{pq}-\dot{m}_{qp}\right)+S_{q}$ | （7.21） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\text{孔隙率}\times\text{相体积分数}_{q}\times\text{相密度}_{q,\text{【kg/m³】}}\right)+\nabla\cdot\left(\text{孔隙率}\times\text{相体积分数}_{q}\times\text{相密度}_{q,\text{【kg/m³】}}\times\text{相速度矢量}_{q,\text{【m/s】}}\right)=\text{孔隙率}\times\sum_{p\neq q}^{n}\left(\text{相间传质率}_{pq,\text{【kg/(m³·s)】}}-\text{相间传质率}_{qp,\text{【kg/(m³·s)】}}\right)+\text{相源项}_{q,\text{【kg/(m³·s)】}}$ |  |

动量方程（#L42047）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\partial}{\partial t}\left(\gamma\alpha_{q}\rho_{q}\vec{v}_{q}\right)+\nabla\cdot\left(\gamma\alpha_{q}\rho_{q}\vec{v}_{q}\vec{v}_{q}\right)=-\gamma\alpha_{q}\nabla\left(p-p_{c}\right)+\nabla\cdot\left(\gamma\overline{\vec{\tau}}_{q}\right)+\gamma\alpha_{q}\rho_{q}\vec{B}_{f}-\left(\alpha_{q}^{2}\gamma^{2}\dfrac{\mu_{q}\vec{v}_{q}}{KK_{r,q}}+\alpha_{q}^{3}\gamma^{3}\dfrac{C_{2}\rho_{q}\left|\vec{v}_{q}\right|\vec{v}_{q}}{2}\right)+\gamma\sum_{p=1}^{n}\left(\vec{F}_{pq}^{D}+\vec{F}_{pq}^{TD}+\dot{m}_{pq}\vec{v}_{pq}-\dot{m}_{qp}\vec{v}_{qp}\right)+\gamma\left(\vec{F}_{q}+\vec{F}_{q}^{L}+\vec{F}_{q}^{vm}\right)$ | （7.22） |
| **文字式** | $\dfrac{\partial}{\partial\text{时间}_{\text{【s】}}}\left(\text{孔隙率}\times\text{相体积分数}_{q}\times\text{相密度}_{q,\text{【kg/m³】}}\times\text{相速度矢量}_{q,\text{【m/s】}}\right)+\nabla\cdot\left(\text{孔隙率}\times\text{相体积分数}_{q}\times\text{相密度}_{q,\text{【kg/m³】}}\times\text{相速度矢量}_{q,\text{【m/s】}}\times\text{相速度矢量}_{q,\text{【m/s】}}\right)=-\text{孔隙率}\times\text{相体积分数}_{q}\times\nabla\left(\text{压力}_{\text{【Pa】}}-\text{毛细压力}_{\text{【Pa】}}\right)+\nabla\cdot\left(\text{孔隙率}\times\text{相剪切应力张量}_{q,\text{【Pa】}}\right)+\text{孔隙率}\times\text{相体积分数}_{q}\times\text{相密度}_{q,\text{【kg/m³】}}\times\text{体积力}_{\text{【N/m³】}}-\left(\text{相体积分数}_{q}^{2}\times\text{孔隙率}^{2}\times\dfrac{\text{相动力黏度}_{q,\text{【Pa·s】}}\times\text{相速度矢量}_{q,\text{【m/s】}}}{\text{绝对渗透率}_{\text{【m²】}}\times\text{相对渗透率}_{q}}+\text{相体积分数}_{q}^{3}\times\text{孔隙率}^{3}\times\dfrac{\text{惯性阻力系数}_{\text{【1/m】}}\times\text{相密度}_{q,\text{【kg/m³】}}\times\left|\text{相速度矢量}_{q,\text{【m/s】}}\right|\times\text{相速度矢量}_{q,\text{【m/s】}}}{2}\right)+\text{孔隙率}\times\sum_{p=1}^{n}\left(\text{相间阻力}_{pq}^{D,\text{【N/m³】}}+\text{相间湍流弥散力}_{pq}^{TD,\text{【N/m³】}}+\text{相间传质}_{pq,\text{【kg/(m³·s)】}}\times\text{相对速度}_{pq,\text{【m/s】}}-\text{相间传质}_{qp,\text{【kg/(m³·s)】}}\times\text{相对速度}_{qp,\text{【m/s】}}\right)+\text{孔隙率}\times\left(\text{外部体积力}_{q,\text{【N/m³】}}+\text{升力}_{q,\text{【N/m³】}}+\text{虚质量力}_{q,\text{【N/m³】}}\right)$ |  |

部分符号：$p_c$ 为湿相毛细压力，$\overline{\vec{\tau}}_q$ 相剪切应力，$\dot{m}_{pq}$、$\dot{m}_{qp}$ 为 p↔q 相间传质，$K$ 绝对渗透率，$K_{r,q}$ 相对渗透率；括号内两项为 porous sink（非多孔区为 0）；$F^D$ 为非多孔区阻力，$F^{TD}$ 为湍流弥散力，$F_q$、$F_q^L$、$F_q^{vm}$ 为外部体积力、升力与虚质量力；未启用毛细压力模型时 $K_{r,q}=1$（#L42049）。能量方程见 §7.2.3.7.2.3（#L42055，未编号式），其中含 $Q_{pq}$ 相间传热与 $\dot{m}h$ 项（#L42057-#L42077）。

## 适用范围与边界

- porosity 可随空间与时间变化；$\alpha_q$ 为相体积分数，$\vec{v}_q$ 相速度，$S_{\phi,q}$ 源项，$\Gamma_q$ 扩散系数（#L42029）。
- 多相中所有相共享同一孔隙率（§7.2.3.1 #L41783）。
- 物理速度方案在多孔阻力小于或可比于跨多孔界面动压变化时可能给出非物理流场与差收敛，将 porous interface zone 改为 porous jump 是有效对策（§7.2.3.1 #L41801）。

## 相关

- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[Fluent多孔介质能量方程与有效导热系数]]
- [[Fluent多孔跃迁边界压降公式与使用要点]]
- [[Ansys Fluent User's Guide]]
