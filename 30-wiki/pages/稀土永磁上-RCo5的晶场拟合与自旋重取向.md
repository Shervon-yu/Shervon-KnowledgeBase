---
type: entity
title: 稀土永磁上-RCo5的晶场拟合与自旋重取向
question: 如何用YCo5定出Co次晶格各向异性后，通过交换晶场模型拟合RCo5的晶场参数A_k^q并解释PrCo5、NdCo5等的自旋重取向与一级磁化异动？
description: RCo5中R-R作用忽略；以YCo5单晶定出Co次晶格K1^Co、K2^Co与磁化各向异性p，再对角化含Racah晶场的R离子哈密顿量拟合单晶磁化曲线，得A20多为负值；Pr、Nd、Tb、Dy、Ho由此呈圆锥/平面/易轴随温度转变的自旋重取向，PrCo5在4.2K与150kOe下发生Type II FOMP。
aliases: [RCo5, SmCo5, PrCo5, YCo5, 一级磁化异动, FOMP, 自旋重取向]
domain: 稀土永磁材料
status: draft
confidence: high
sources:
  - book: 稀土永磁材料（上）_胡伯平、饶晓雷、王亦忠_第1版_2017
    section: 第4章 4.4.1 RCo5
    lines: "#L4900-#L5040"
related: ["[[稀土永磁材料（上）-总览]]", "[[稀土永磁上-R2Co17的Co平面各向异性]]", "[[稀土永磁上-两类次晶格的磁晶各向异性]]", "[[稀土永磁上-交换与晶场模型的拟合流程]]"]
updated: 2026-12-30
---

# 稀土永磁上-RCo5的晶场拟合与自旋重取向

- 4.4 节的总思路：用交换和晶场模型，结合单晶不同温度下沿不同晶轴的磁化曲线、自旋重取向（Spin Reorientation Transition）与一级磁化异动（First-Order Magnetization Process，FOMP）讨论 R-T 化合物的晶场作用与磁晶各向异性（#L4902）。
- RCo₅ 属 CaCu₅ 结构，空间群 P6/mmm，R 晶位点对称性 D₆h；R-R 作用比 R-Co 弱很多而忽略（#L4906、#L4944）。

## 用 YCo₅ 单晶确定 Co 次晶格参数

- YCo₅ 单晶在 4.2K、150K、300K 沿 c 轴与垂直 c 轴方向的磁化曲线（开路测量、未做退磁因子修正）给出 Co 次晶格的 $M_{\mathrm{Co}}^{\mathrm{S}}$、$K_{1}^{\mathrm{Co}}$、$K_{2}^{\mathrm{Co}}$（#L4910-#L4916）。
- Co 次晶格的交换场与磁化强度均是各向异性的（#L4916-#L4920）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $B_{\mathrm{RCo}}^{\mathrm{ex}}(\theta_{\mathrm{Co}})=B_{\mathrm{RCo}}^{\mathrm{ex}}(1-p'\sin^{2}\theta_{\mathrm{Co}}),\quad M_{\mathrm{Co}}(\theta_{\mathrm{Co}})=M_{\mathrm{Co}}^{\mathrm{S}}(1-p\sin^{2}\theta_{\mathrm{Co}})$ | （4-103） |
| **文字式** | $\text{Co位交换场}=\text{各向同性交换场}\times(1-\text{交换场各向异性常数}\times\sin^{2}\theta),\quad\text{Co磁化强度}=\text{饱和磁化强度}\times(1-\text{磁化各向异性常数}\times\sin^{2}\theta)$ |  |

- $p=(M_{\mathrm{Co}}^{\parallel}-M_{\mathrm{Co}}^{\perp})/M_{\mathrm{Co}}^{\mathrm{S}}$，$\theta_{\mathrm{Co}}$ 为 $M_{\mathrm{Co}}$ 与 c 轴夹角（#L4920）。
- 数值（#L4920）：0K 附近 $M_{\mathrm{Co}}^{\mathrm{S}}(0)=8.3\,\mu_{\mathrm{B}}/\mathrm{f.u.}$（$\mu_{0}M_{\mathrm{Co}}^{\mathrm{S}}=1.16\ \mathrm{T}$），$\mu_{\mathrm{Co}}=1.66\,\mu_{\mathrm{B}}$，$p=0.037$，$p'=0.025$；300K 时 $M_{\mathrm{Co}}^{\mathrm{S}}=8.0\,\mu_{\mathrm{B}}/\mathrm{f.u.}$（1.12T），$\mu_{\mathrm{Co}}=1.60\,\mu_{\mathrm{B}}$，$p=0.040$，$p'=0.020$。$p$、$p'$、$M_{\mathrm{Co}}^{\mathrm{S}}$ 随温度变化都较小。
- 用 Sucksmith-Thompson 法分离 $K_{1}^{\mathrm{Co}}$、$K_{2}^{\mathrm{Co}}$（式4-104，#L4922-#L4926）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{H}{M_{\mathrm{Co}}^{\mathrm{mes}}}=\dfrac{2K_{1}^{\mathrm{Co}}}{(M_{\mathrm{Co}}^{\mathrm{S}})^{2}}+N_{\mathrm{d}}+\dfrac{4K_{1}^{\mathrm{Co}}}{(M_{\mathrm{Co}}^{\mathrm{S}})^{4}}\left(\dfrac{K_{2}^{\mathrm{Co}}}{K_{1}^{\mathrm{Co}}}+2p\right)(M_{\mathrm{Co}}^{\mathrm{mes}})^{2}$ | （4-104） |
| **文字式** | $\dfrac{\text{外场}}{\text{沿场磁化强度测量值}}=\dfrac{2\times\text{一级各向异性常数}}{\text{饱和磁化强度}^{2}}+\text{退磁因子}+\dfrac{4\times\text{一级各向异性常数}}{\text{饱和磁化强度}^{4}}\times\left(\dfrac{\text{二级各向异性常数}}{\text{一级各向异性常数}}+2\times\text{磁化各向异性常数}\right)\times(\text{沿场磁化强度测量值})^{2}$ |  |

- 由 $H/M_{\mathrm{Co}}^{\mathrm{mes}}$ 对 $(M_{\mathrm{Co}}^{\mathrm{mes}})^{2}$ 直线的截距得 $K_{1}^{\mathrm{Co}}$、斜率得 $K_{2}^{\mathrm{Co}}$（#L4926）。
- 0~300K 内 $K_{1}^{\mathrm{Co}}>0$、$K_{2}^{\mathrm{Co}}<0$；$|K_{1}|$ 随 T 升高减小，$|K_{2}|$ 随 T 升高增大；4.2K 时 $K_{1}^{\mathrm{Co}}=7.38\ \mathrm{MJ/m^{3}}$、$K_{2}^{\mathrm{Co}}=-0.155\ \mathrm{MJ/m^{3}}$、$|K_{2}|/|K_{1}|=2\%$；300K 时该比值为 7%，较高温度下 $K_{2}^{\mathrm{Co}}$ 不可忽略（#L4930）。

## RCo₅ 的交换晶场模型

- Co 次晶格能量（#L4936-#L4938）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $E^{\mathrm{Co}}=K_{1}^{\mathrm{Co}}\sin^{2}\theta-2n_{\mathrm{CoR}}\mu_{\mathrm{B}}S\cdot M_{\mathrm{Co}}+\mu_{0}H\cdot M_{\mathrm{Co}}$ | （4-105） |
| **文字式** | $\text{Co次晶格能量}=\text{Co一级各向异性能}-\text{Co-R交换能}+\text{外场与Co磁化强度作用能}$ |  |

- R 离子哈密顿量 $H^{\mathrm{R}}=H_{\mathrm{cf}}+\lambda L\cdot S+2\mu_{\mathrm{B}}S\cdot B_{\mathrm{RCo}}^{\mathrm{ex}}+\mu_{\mathrm{B}}(L+2S)\cdot B_{0}$（式4-106），$B_{\mathrm{RCo}}^{\mathrm{ex}}=-n_{\mathrm{RCo}}M_{\mathrm{Co}}$；晶场用 Racah 张量算子（式4-107，#L4946-#L4950）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_{\mathrm{cf}}=\sum_{k=2,4,6}N_{k}^{0}A_{k}^{0}\langle r^{k}\rangle U_{0}^{k}+N_{6}^{6}A_{6}^{6}\langle r^{6}\rangle(U_{6}^{6}+U_{-6}^{6})$ | （4-107） |
| **文字式** | $\text{晶场哈密顿量}=\sum_{\text{阶数}}\text{归一化因子}\times\text{晶场系数}\times\text{半径阶数次幂平均}\times\text{零分量张量算子}+\text{归一化因子}\times\text{晶场系数}\times\text{半径六次方平均}\times\text{正负六分量张量算子}$ |  |

- 总能量 $E_{\mathrm{total}}=E^{\mathrm{Co}}+F^{\mathrm{R}}-E^{\mathrm{ex}}=K_{1}^{\mathrm{Co}}\sin^{2}\theta-\mu_{0}H\cdot M_{\mathrm{Co}}-k_{\mathrm{B}}T\ln Z_{\mathrm{R}}$（式4-108）；$Z_{\mathrm{R}}=\sum_{n}\exp[-E_{n}^{\mathrm{R}}/(kT)]$，对 $\langle JM|H^{\mathrm{R}}|JM\rangle$ 矩阵对角化求 $E_{n}$ 与 $|\Gamma_{n}\rangle=\sum_{J}\sum_{M}|JM\rangle C_{JM}^{n}$（式4-109、4-110，#L4952-#L4968）。
- 对角化时重稀土只取单一基态 J 多重态；Pr³⁺、Nd³⁺ 取基态与第一激发态 J 多重态，自旋轨道耦合参数 $\lambda(\mathrm{Pr}^{3+})=610\ \mathrm{K}$、$\lambda(\mathrm{Nd}^{3+})=536\ \mathrm{K}$；Sm³⁺ 取基态与两个最低激发态，$\lambda(\mathrm{Sm}^{3+})=410\ \mathrm{K}$（#L4970）。
- 磁化强度 $M(T)=M_{\mathrm{Co}}(T)+M_{\mathrm{R}}(T)$，其中 $M_{\mathrm{R}}=\sum_{n}\langle\Gamma_{n}|M_{\mathrm{R}}|\Gamma_{n}\rangle$ 按玻尔兹曼因子加权，$M_{\mathrm{R}}=2N_{\mathrm{R}}\mu_{\mathrm{B}}(L+2S)$（式4-111、4-112，#L4972-#L4976）。
- 拟合：用 Y₂Co₅ 与 RCo₅ 的 $T_{\mathrm{c}}$ 不同，均以 $T/T_{\mathrm{c}}$ 定标；引入 $\{A_{k}^{q}\}$ 与 $B_{\mathrm{RCo}}^{\mathrm{ex}}$，直接采用 Co 次晶格磁性实验值，求解式(4-68)、式(4-106)、式(4-111)并与 M-H、M-T 曲线拟合，同时满足 $E_{\mathrm{total}}$ 极小（#L4978；原文该句把 Co 次晶格的 $M_{\mathrm{Fe}}$、$K_{1}^{\mathrm{Fe}}$ 误写为 Fe，OCR 待核）。

## 拟合结果：晶场系数与交换场

表4-13（#L5002-#L5015）：

| R³⁺ | 2μ_B B_RCo^ex /K | A₂⁰ /K·a₀⁻² | A₄⁰ /K·a₀⁻⁴ | A₆⁰ /K·a₀⁻⁶ | A₆⁶ /K·a₀⁻⁶ | M_Co /μ_B·(f.u.)⁻¹ | K₁^Co /K·(f.u.)⁻¹ |
|:---|---:|---:|---:|---:|---:|---:|---:|
| Pr | 1300 | 10 | −3 | 0.82 | −29.7 | 7.7 | 45 |
| Nd | 750 | −458 | 0 | 0.48 | 5.94 | 7.7 | 45 |
| Sm | 440 | −169 | −3 | 0 | 0 | 8.33 | 45 |
| Gd | 290 | 0 | 0 | 0 | 0 | 8.55 | 45 |
| Tb | 265 | −207 | −18 | 0 | 0 | 8.75 | 44 |
| Dy | 235 | −271 | 4 | 0 | 0 | 8.92 | 42 |
| Ho | 220 | −413 | −24 | −0.35 | 0 | 9.24 | 37 |
| Er | 210 | −246 | −10 | 0 | 0 | 9.86 | 30 |

- 交换场 $2\mu_{\mathrm{B}}B_{\mathrm{RCo}}^{\mathrm{ex}}$ 从 PrCo₅ 的 1300K 降至 ErCo₅ 的 210K，变化趋势与其他 R-T 化合物中 $n_{\mathrm{RT}}$ 一致；PrCo₅ 的 $|A_{2}^{0}|$ 很小而偏离较大（#L4986）。
- 除 Pr（$A_{2}^{0}>0$）与 Gd（$A_{2}^{0}=0$）外，其余 $A_{2}^{0}$ 均为负，与 Nd₂Fe₁₄B 结构化合物中 $A_{2}^{0}$ 均为正相反（#L5015）。
- 由此室温下 Pr（αJ<0，A₂⁰>0，低温除外）及 Sm、Er（αJ>0，A₂⁰<0）的 RCo₅ 为单轴各向异性；其他 αJ<0 的 RCo₅（Nd、Tb、Dy、Ho 及 Pr 的低温区）呈复杂磁结构，自发磁化方向在临界温度 $T_{\mathrm{sr}}$ 发生转变，即自旋重取向（#L5015）。
- SmCo₅：Sm³⁺ 磁矩计算值 0.35μ_B（4.2K）、0.05μ_B（300K），接近实验值 0.38μ_B、0.04μ_B（游离 Sm³⁺ 基态 J=5/2 磁矩为 0.84μ_B）；拟合得 $2\mu_{\mathrm{B}}B_{\mathrm{RCo}}^{\mathrm{ex}}=440\ \mathrm{K}$、$A_{2}^{0}=-169\ \mathrm{K}/a_{0}^{2}$，与 Buschow（440K、−92.1）、Sankar（480K、−431）、Givord（350K、−205）的交换场接近而晶场系数有差别（#L4996-#L5000）。

## 自旋重取向与 PrCo₅ 的 FOMP

- 用表4-13参数拟合 RCo₅（Pr、Nd、Tb、Dy、Ho）的 θc(T)，计算值与实验值符合（表4-14，#L5015-#L5029）：

| R | T_sr1 cal /K | T_sr2 cal /K | T_sr1 exp /K | T_sr2 exp /K |
|:---|---:|---:|---:|---:|
| Pr | 106 | — | 100~120 | — |
| Nd | 282 | 237 | 280~295 | 235~241 |
| Tb | 412 | 394 | 409~412 | 396~400 |
| Dy | 361 | 310 | 355~370 | 300~325 |
| Ho | 183 | — | 170~190 | — |

- 磁结构（#L5015、#L5029）：
  - PrCo₅：室温单轴；T<T_sr1=106K 为易锥面；4.2K 时计算 θc=23.8°。实验曲线估算 4.2K 时自发磁化偏离 c 轴 θc=21°~25°，垂直 c 轴的平面内各向异性较小（沿 a、b 轴磁化曲线差异小）。
  - NdCo₅：T<237K 为易面（θc=90°）；T>282K 为易轴（θc=0°）；两者之间为易锥面。
  - TbCo₅：T<394K 为易面；T>412K 为易轴；两者之间为易锥面。
  - DyCo₅：T<310K 为易面；T>361K 为易轴；两者之间为易锥面。
  - HoCo₅：计算 T_sr1=183K（表中无第二个转变温度）。
- PrCo₅ 的一级磁化异动（FOMP）：4.2K 时外加磁场沿 a 轴达到 150 kOe，发生 FOMP，Ms 从靠近 c 轴方向（θc=21°~25°）跳到靠近 a 轴方向（与 a 轴夹角 21°~25°）（#L4994）。
  - 物理机制：总能量（式4-108）在易锥面与 a 轴之间存在位垒；沿 a 轴外场增大到临界场 $\mu_{0}H_{\mathrm{cr}}$ 时发生位垒穿透，Ms 方向跳跃。若跳至 $\mu_{0}H$ 方向（饱和磁化）为第一类（Type I FOMP）；若跳后不平行于 $\mu_{0}H$（非饱和磁化）为第二类（Type II FOMP）。PrCo₅ 属 Type II FOMP（#L4994）。
