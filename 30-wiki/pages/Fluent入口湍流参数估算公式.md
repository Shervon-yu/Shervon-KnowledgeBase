---
type: concept
title: Fluent入口湍流参数估算公式
question: Fluent 入口边界上用湍流强度、长度尺度、水力直径、湍流粘度比换算 k、ε、ω、修正湍流粘度与雷诺应力的公式和默认值是什么？
description: 入口湍流量的换算公式：I=0.16Re_DH^(-1/8)，ℓ=0.07L/Cμ^(3/4)，k=1.5(u_avg·I)²，ν̃=Cμ√1.5·u_avg·I·ℓ，ε=k^(3/2)/ℓ 或 ε=ρCμk²/μ·(μt/μ)^(-1)，ω=√k/(Cμℓ) 或 ω=ρk/μ·(μt/μ)^(-1)，衰减湍流 ε≈Δk·U∞/L∞；默认 I=5%、μt/μ=10。
aliases: [入口湍流参数, inflow turbulence, turbulence intensity, 湍流强度换算]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4.2.1
    lines: "#L43697-#L43880"
related: ["[[Fluent流动入口出口边界条件选型]]", "[[Fluent单元区与边界条件设置流程]]", "[[Fluent湍流模型选择要点]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent入口湍流参数估算公式

> 覆盖：《Ansys Fluent User's Guide》§7.4（#L43575-#L47427）中的 §7.4.2.1（#L43697-#L43880）

## 定义

入口/出口/远场边界需要给定输运的湍流量；Fluent 允许直接给 $k$、$\varepsilon$、$\omega$ 或改用湍流强度 $I$、长度尺度 $\ell$、水力直径 $D_H$、湍流粘度比 $\mu_t/\mu$ 等更易取值的量换算（《Ansys Fluent User's Guide》§7.4.2.1 #L43699；§7.4.2.1.2 #L43727；§7.4.2.1.6 #L43779）。

## 判据/计算

### 湍流强度与长度尺度

|  |  |  |
|:---|:---:|---:|
| **符号式** | $I\equiv\dfrac{u'}{U_{avg}}=0.16\left(Re_{D_H}\right)^{-1/8}$ | （7-72） |
| **文字式** | $\text{湍流强度}\equiv\dfrac{\text{速度脉动均方根}_{\text{【m/s】}}}{\text{平均流速}_{\text{【m/s】}}}=0.16\times\left(\text{按水力直径定义的雷诺数}\right)^{-1/8}$ |  |

式7.72 为充分发展管流核心区经验关联（Blasius 管流式20-4、20-5，并取核心脉动 $u'=0.8u_\tau$）（#L43735-#L43737）。$Re=50000$ 时得 $I=4\%$；默认 5%（中等）；≤1% 视为低、>10% 视为高（#L43733、#L43741、#L43743）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\ell=\dfrac{0.07L}{C_{\mu}^{3/4}}$ | （7-73） |
| **文字式** | $\text{湍流长度尺度}_{\text{【m】}}=\dfrac{0.07\times\text{管道相关尺寸}_{\text{【m】}}}{\text{经验常数}_{\mu}^{3/4}}$ |  |

$0.07$ 来自充分发展圆管混合长最大值；非圆截面用当量直径；若湍流由穿孔板等障碍产生，长度尺度按障碍特征尺寸而非管径（#L43751-#L43755）。有湍流边界层的入口：$\ell=0.4\delta_{99}$（#L43765）。

### 由 $I$、$\ell$、$\mu_t/\mu$ 换算各湍流量

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\widetilde{\nu}=C_{\mu}\sqrt{\dfrac{3}{2}}\,u_{avg}I\ell$ | （7-74） |
| **文字式** | $\text{修正湍流粘度}_{\text{【m²/s】}}=\text{经验常数}_{\mu}\times\sqrt{\dfrac{3}{2}}\times\text{平均流速}_{\text{【m/s】}}\times\text{湍流强度}\times\text{湍流长度尺度}_{\text{【m】}}$ |  |

式7.74 用于 Spalart-Allmaras 模型（假设无粘性阻尼，$\widetilde\nu=\nu_t$）；$C_\mu=0.09$（#L43785-#L43787）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $k=\dfrac{3}{2}\left(u_{avg}I\right)^{2}$ | （7-75） |
| **文字式** | $\text{湍动能}_{\text{【m²/s²】}}=\dfrac{3}{2}\times\left(\text{平均流速}_{\text{【m/s】}}\times\text{湍流强度}\right)^{2}$ |  |

用 Intensity and Hydraulic Diameter、Intensity and Length Scale 或 Intensity and Viscosity Ratio 三种方法时均用式7.75（#L43795-#L43801）。$u_{avg}$ 的参考系取决于 General 页面选的 Velocity Formulation：入口给的入口速度先换算为该速度形式再代入；若边界不要求给速度（如压力入口），$u_{avg}$ 取当前局部解的速度大小（#L43805）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\varepsilon=\dfrac{k^{3/2}}{\ell}$ | （7-76） |
| **文字式** | $\text{湍流耗散率}_{\text{【m²/s³】}}=\dfrac{\text{湍动能}_{\text{【m²/s²】}}^{3/2}}{\text{湍流长度尺度}_{\text{【m】}}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\varepsilon=\rho C_{\mu}\dfrac{k^{2}}{\mu}\left(\dfrac{\mu_{t}}{\mu}\right)^{-1}$ | （7-77） |
| **文字式** | $\text{湍流耗散率}_{\text{【m²/s³】}}=\text{密度}_{\text{【kg/m³】}}\times\text{经验常数}_{\mu}\times\dfrac{\text{湍动能}_{\text{【m²/s²】}}^{2}}{\text{动力粘度}_{\text{【Pa·s】}}}\times\left(\text{湍流粘度比}\right)^{-1}$ |  |

式7.76 用于 Intensity and Hydraulic Diameter 或 Intensity and Length Scale；式7.77 用于 Intensity and Viscosity Ratio；$C_\mu$ 为湍流模型中的经验常数（#L43811-#L43825）。

风洞（模型位于测试段、上游有整流网）的衰减湍流（#L43829-#L43841）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\varepsilon\approx\dfrac{\Delta k\,U_{\infty}}{L_{\infty}}$ | （7-78） |
| **文字式** | $\text{湍流耗散率}_{\text{【m²/s³】}}\approx\dfrac{\text{湍动能衰减量}_{\text{【m²/s²】}}\times\text{自由流速度}_{\text{【m/s】}}}{\text{流场流向长度}_{\text{【m】}}}$ |  |

$\Delta k$ 为希望流过域后的 $k$ 衰减量（如入口 $k$ 值的 10%）；式7.78 不需要 Fluent 内部使用，而是据此得到常值 $\varepsilon$ 后选 K and Epsilon 直接输入，并用式7.77 检查 $\mu_t/\mu$ 不过大（#L43833-#L43841）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\omega=\dfrac{k^{1/2}}{C_{\mu}\ell}$ | （7-79） |
| **文字式** | $\text{比耗散率}_{\text{【1/s】}}=\dfrac{\text{湍动能}_{\text{【m²/s²】}}^{1/2}}{\text{经验常数}_{\mu}\times\text{湍流长度尺度}_{\text{【m】}}}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\omega=\rho\dfrac{k}{\mu}\left(\dfrac{\mu_{t}}{\mu}\right)^{-1}$ | （7-80） |
| **文字式** | $\text{比耗散率}_{\text{【1/s】}}=\text{密度}_{\text{【kg/m³】}}\times\dfrac{\text{湍动能}_{\text{【m²/s²】}}}{\text{动力粘度}_{\text{【Pa·s】}}}\times\left(\text{湍流粘度比}\right)^{-1}$ |  |

式7.79 用于 Intensity and Hydraulic Diameter / Length Scale；式7.80 用于 Intensity and Viscosity Ratio（#L43847-#L43859）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\overline{u'_{i}u'_{j}}=0\quad(i\neq j)$；$\overline{u'_{\alpha}u'_{\alpha}}=\dfrac{2}{3}k$（$\alpha$ 不求和） | （7-81）（7-82） |
| **文字式** | $\text{雷诺切应力}_{\text{【m²/s²】}}=0$；$\text{某方向正应力}_{\text{【m²/s²】}}=\dfrac{2}{3}\times\text{湍动能}_{\text{【m²/s²】}}$ |  |

RSM 未显式给雷诺应力、而选 K 或 Turbulence Intensity 时按各向同性式7.81–7.82 近似（#L43863-#L43873）。

### 默认值与取值指引

| 键 | 值/规则 | 出处 |
|:---|:---|:---|
| 默认湍流强度 | 5%（中等） | #L43743、#L43775 |
| 默认湍流粘度比 | 10 | #L43773、#L43775 |
| 湍流粘度比典型范围 | 外流自由流 $1<\mu_t/\mu<10$；内流可到 100 | #L43773 |
| 默认指定方法 | Spalart-Allmaras → Turbulent Viscosity Ratio；k-ε、k-ω、RSM → Intensity and Viscosity Ratio | #L43727 |
| 充分发展内流 | 选 Intensity and Hydraulic Diameter，Hydraulic Diameter 填 $D_H$ | #L43761 |
| 转折叶片/穿孔板下游 | 选 Intensity and Length Scale，长度尺度填流动开口特征尺寸 | #L43763 |
| 湍流边界层入口 | 选 Intensity and Length Scale，$\ell=0.4\delta_{99}$ | #L43765 |
| 解析边界层或充分发展湍流入口 | 由实验数据或经验公式建 profile 文件（或 UDF），按模型选对应剖面变量 | #L43703-#L43719 |
| 湍流强度经验判据 | ≤1% 低；>10% 高；$Re=50000$ 管流由式7.72 得 4% | #L43733、#L43741 |

> OCR 待核：式7.72–7.82 的个别希腊字母在 OCR 中缺失（如 $\ell$、$\alpha$、部分下标），符号按式后英文说明与相邻公式复原（#L43731-#L43873）。

## 适用范围与边界

- 均匀常值适用于射流/剪切层主导的流动：剪切层内产生的湍流高于入口带入的，结果对入口值相对不敏感；但入口值不得不物理地大，否则污染解或阻碍收敛（外流自由流有效粘度过大会淹没边界层）（§7.4.2.1.2 #L43723-#L43725）。
- SAS/DES/SDES/SBES/LES 等 Scale Resolving Simulations 可在速度/压力入口额外指定非定常 Fluctuating Velocity（需选算法及参数；部分 LES 模型不要求湍流参数，但选了脉动速度算法时仍须给）（§7.4.2.1.15 #L43877-#L43879）。
- 水面以上为风洞试验的衰减湍流估算式7.78 仅给常值 $\varepsilon$ 的工程估计，并非 Fluent 内部公式（#L43841）。

## 相关

- [[Fluent流动入口出口边界条件选型]]
- [[Fluent湍流模型选择要点]]
- [[Fluent湍流模型选择要点]]
- [[Ansys Fluent User's Guide]]
