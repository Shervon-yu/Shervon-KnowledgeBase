---
type: entity
title: 稀土永磁上-间隙R-T化合物的晶场调控
question: 间隙N原子如何把原本平面各向异性的Sm2Fe17、Sm3(Fe,Ti)29变成强单轴永磁相？其Sm³⁺晶场系数A20为何如此关键？
description: N、C间隙原子使Sm2Fe17Ny、Sm3(Fe,Ti)29Ny转强单轴；Sm2Fe17N3−δ取A20=−160K/a0²、n_SmFe=300μ0，室温Ha=14T；NdFe11TiN取A20=170K/a0²得Ha=7.2T（实验8T）；Sm3(Fe,Ti)29Ny推得y=4时A20(2a)=−184、A20(4e)=−187K/a0²，预示y>2单轴、Ha=11.4T。
aliases: [间隙R-T化合物, Sm2Fe17N3-δ, NdFe11TiNy, Sm3(Fe,Ti)29Ny, 氮化物]
domain: 稀土永磁材料
status: draft
confidence: high
sources:
  - book: 稀土永磁材料（上）_胡伯平、饶晓雷、王亦忠_第1版_2017
    section: 第4章 4.4.6 间隙 R-T 化合物
    lines: "#L5516-#L5578"
related: ["[[稀土永磁材料（上）-总览]]", "[[稀土永磁上-RFe11Ti的晶场参数与面内各向异性]]", "[[稀土永磁上-两类次晶格的磁晶各向异性]]"]
updated: 2026-12-30
---

# 稀土永磁上-间隙R-T化合物的晶场调控

## 间隙原子的作用总览

- R-T 金属间化合物晶体结构中存在间隙位置；N、C 原子进入后形成间隙 R-T 化合物，对磁性产生重大影响（详见 4.5 节，#L5516-#L5522）。
- 室温对照（#L5522）：
  - 吸氮/碳前：Sm₂Fe₁₇、Sm₃(Fe,Ti)₂₉ 为平面各向异性，NdFe₁₁Ti 为弱单轴各向异性；
  - 形成 Sm₂Fe₁₇N_y、Sm₂Fe₁₇C_y、NdFe₁₁TiN_y、NdFe₁₁TiC_y、Sm₃(Fe,Ti)₂₉N₃、Sm₃(Fe,Ti)₂₉C_y 后，表现为很强的单轴各向异性。
- 本节只介绍间隙氮化物的晶场相互作用与磁晶各向异性（#L5522）。

## Sm₂Fe₁₇N₃₋δ

- R₂Fe₁₇ 吸氮后 R 次晶格各向异性变化非常大（#L5526）：
  - 4.2K：仅 R₂Fe₁₇N₃₋δ（R=Sm、Er、Tm）为单轴各向异性；
  - 室温：所有 R₂Fe₁₇N₃₋δ 为平面各向异性，唯有 Sm₂Fe₁₇N₃₋δ 例外，且其各向异性场很强：4.2K 时 $\mu_{0}H_{\mathrm{a}}=23\ \mathrm{T}$，室温 $\mu_{0}H_{\mathrm{a}}=14\ \mathrm{T}$。
- 结构为 Th₂Zn₁₇ 菱形结构，空间群 R3̄m，R 占六角点对称 3m 的 6c 晶位；只保留对角项的晶场哈密顿量（式4-128，#L5528-#L5530）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_{\mathrm{cf}}=\sum_{k=2,4,6}N_{k}^{0}A_{k}^{0}\langle r^{k}\rangle U_{0}^{k}$ | （4-128） |
| **文字式** | $\text{晶场哈密顿量}=\sum_{\text{阶数}}\text{归一化因子}\times\text{晶场系数}\times\text{半径阶数次幂平均}\times\text{零分量张量算子}$ |  |

- 其余交换晶场模型方程同 R₂Co₁₇ 的处理（#L5532）。
- Li Hongshuo 与 J.M.Cadogan[122]（#L5534）：
  - Sm³⁺ 取基态 J=5/2 与第一激发态 J=7/2，能级差 1438K，自旋轨道耦合参数 λ=411.1K；
  - 由 Sm₂Fe₁₇N₃₋δ、Y₂Fe₁₇N₃₋δ 的磁化曲线与穆斯堡尔超精细场获得 Fe 次晶格的 $M_{\mathrm{Fe}}^{\mathrm{S}}(T)$、$K_{1}^{\mathrm{Fe}}(T)$；
  - 4.2K 时 Y₂Fe₁₇N₃₋δ 为易平面，$K_{1}^{\mathrm{Fe}}=-25.7\ \mathrm{K/f.u.}$（原文此处体积数值 OCR 有损，仅可辨 −1.3 MJ/m³ 形式）、$M_{\mathrm{Fe}}^{\mathrm{S}}=35.0\,\mu_{\mathrm{B}}/\mathrm{f.u.}$（$\mu_{0}M_{\mathrm{Fe}}^{\mathrm{S}}=1.49\ \mathrm{T}$），$\mu_{\mathrm{Fe}}=2.06\,\mu_{\mathrm{B}}$；
  - 由居里温度得 $n_{\mathrm{SmFe}}=300\mu_{0}$，据此拟合 Sm₂Fe₁₇N₃₋δ 的 $\mu_{0}H_{\mathrm{a}}(T)$（图4-67）。
- 赵铁松等[124]用不同实验数据：晶场哈密顿量只取 $A_{20}$、$A_{40}$ 项，Sm³⁺ 考虑 J=5/2、7/2、9/2 三重态，λ=410K（晶场系数定义不同需换算，#L5536）。

表4-21 Sm₂Fe₁₇N₃₋δ 中 Sm³⁺ 的晶场系数、交换场系数与交换场能（#L5548-#L5555）：

| 来源 | A₂⁰ /(K·a₀⁻²) | A₄⁰ /(K·a₀⁻⁴) | A₆⁰ /(K·a₀⁻⁶) | n_SmFe/μ₀ | 2μ_B B_SmFe^ex /K |
|:---|---:|---:|---:|---:|---:|
| [122] | −160 | 8.0 | −3.0 | 300 | 591 |
| [124] | −187 | 11.0 | — | (305) | 600 |

- 两组计算很接近，尽管所用实验数据不完全相同（#L5538）。
- $A_{2}^{0}=-160\ \mathrm{K}/a_{0}^{2}$ 与 SmCo₅ 的 $A_{2}^{0}=-169\ \mathrm{K}/a_{0}^{2}$ 很接近，是 Sm₂Co₁₇ 的 −113 K/a₀² 的 1.4 倍，是 SmFe₁₁Ti 的 −132 K/a₀² 的 1.2 倍（#L5538）。

## Nd(Fe₁₁Ti)N_y

- 结构为 ThMn₁₂ 四方结构 I4/mmm，R 只有一个 2a 晶位（4/mmm）；因实验数据有限，晶场哈密顿量只保留二级对角项（式4-129，#L5559-#L5561）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $H_{\mathrm{cf}}=\alpha_{\mathrm{J}}A_{20}\langle r^{2}\rangle O_{20}$ | （4-129） |
| **文字式** | $\text{晶场哈密顿量}=\text{二阶Stevens系数}\times\text{二阶二十晶场系数}\times\text{半径平方平均}\times\text{二阶二十算子}$ |  |

- Y(Fe₁₁Ti)N₂ 的实验数据给出 Fe 次晶格参数（#L5563）：$T=1.5\ \mathrm{K}$ 时 $K_{1}^{\mathrm{Fe}}=20\ \mathrm{K/f.u.}$，$M_{\mathrm{Fe}}^{\mathrm{S}}=21.75\,\mu_{\mathrm{B}}/\mathrm{f.u.}$，$\mu_{\mathrm{Fe}}=1.98\,\mu_{\mathrm{B}}$。
- 取 $n_{\mathrm{NdFe}}=455\mu_{0}$（略高于 Nd(Fe₁₁Ti) 的 351μ₀）、$A_{20}=170\ \mathrm{K}/a_{0}^{2}$，算出 Nd(Fe₁₁Ti)N₃ 室温 $\mu_{0}H_{\mathrm{a}}^{\mathrm{cal}}=7.2\ \mathrm{T}$，与实验值 $\mu_{0}H_{\mathrm{a}}^{\mathrm{exp}}=8\ \mathrm{T}$ 非常接近（#L5563）。
- Nd(Fe₁₁Ti)N_y 的 $A_{20}$ 绝对值与 Sm₂Fe₁₇N₃₋δ 的 $A_{20}$ 绝对值很接近（#L5563）。

## Sm₃(Fe,Ti)₂₉N_y

- Li Hongshuo 与 J.M.Cadogan 用类似 Nd(Fe₁₁Ti)N 的模型分析 Sm₃(Fe,Ti)₂₉N₃，只算出二级晶场系数 $A_{20}$（#L5567-#L5571）。
- 结构为 Nd₃(Fe,Ti)₂₉N_y 型，空间群 P2₁/c，R 占 2a（对称性 2/m）与 4e（对称性 m）两晶位（#L5571）。
- 先用 Y₃(Fe,Ti)₂₉ 数据得 Fe 次晶格 $M_{\mathrm{Fe}}^{\mathrm{S}}$、$K_{1}^{\mathrm{Fe}}(T)$；再计算 Nd₃(Fe,Ti)₂₉、Sm₃(Fe,Ti)₂₉ 的磁化曲线并与第二类一级磁化异动（Type II FOMP）临界场实验值对比，得 $\{A_{kq}\}$（$A_{20}(2a)=16$，$A_{20}(4e)=-25\ \mathrm{K}/a_{0}^{2}$）与 $n_{\mathrm{RFe}}=285\mu_{0}$（#L5573）。
- 每个 N 原子对 $A_{20}$ 的贡献：$\Delta A_{20}=-54\ \mathrm{K}/a_{0}^{2}$（取自 Sm₂Fe₁₇N₃₋δ）、$\Delta A_{20}=-100\ \mathrm{K}/a_{0}^{2}$（取自 NdFe₁₁TiN_x）（#L5573）。
- 晶位环境对应：Nd₃(Fe,Ti)₂₉ 中 2a 对应 ThMn₁₂ 中 2a，4e 对应 Th₂Zn₁₇ 中 6c；于是（式4-130，#L5575）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $A_{20}(2a)=16+(1/2)y(-100)\ \mathrm{K}/a_{0}^{2}$；$A_{20}(4e)=-25+(3/4)y(-54)\ \mathrm{K}/a_{0}^{2}$ | （4-130） |
| **文字式** | $\text{二a晶位二阶晶场系数}=16+\text{每氮贡献一半}\times\text{氮含量}\times(-100)$；$\text{四e晶位二阶晶场系数}=-25+\text{每氮贡献四分之三}\times\text{氮含量}\times(-54)$ |  |

- 对 Sm₃(Fe,Ti)₂₉N_y：$y=4$（完全氮化）时 $A_{20}(2a)=-184$、$A_{20}(4e)=-187\ \mathrm{K}/a_{0}^{2}$；式(4-130) 还表明 $y>2$ 时化合物具有单轴各向异性（#L5577）。
- 预测 Sm₃(Fe,Ti)₂₉N₄ 的室温各向异性场为 11.4T，与实验值 10.7T、13T 很接近（#L5577）。
