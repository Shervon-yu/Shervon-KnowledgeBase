---
type: entity
title: 稀土永磁上-R2Fe14B的晶场拟合与自旋重取向
question: 交换与晶场模型如何解释Nd2Fe14B低温下的面内各向异性、135K附近的自旋重取向以及16T以上的第一类一级磁化异动？
description: 以Y2Fe14B单晶定出Fe次晶格K1^Fe与M_Fe，Nd2Fe14B用含B20、B22、B40、B44、B60、B64项的晶场哈密顿量拟合4.2–275K单晶磁化曲线，得n_NdFe=307μ0与两套晶位参数；计算复现Tsr=138K（实验135K）、4.2K时θc=28.5°（实验30°），并解释[100]方向>16T的Type I FOMP与面内各向异性随温度消失。
aliases: [Nd2Fe14B, Y2Fe14B, R2Fe14B晶场拟合, Nd2Fe14B自旋重取向]
domain: 稀土永磁材料
status: draft
confidence: high
sources:
  - book: 稀土永磁材料（上）_胡伯平、饶晓雷、王亦忠_第1版_2017
    section: 第4章 4.4.3 R2Fe14B
    lines: "#L5129-#L5296"
related: ["[[稀土永磁材料（上）-总览]]", "[[稀土永磁上-R2Co14B的Co平面各向异性]]", "[[稀土永磁上-两类次晶格的磁晶各向异性]]", "[[稀土永磁上-交换与晶场模型的拟合流程]]"]
updated: 2026-12-30
---

# 稀土永磁上-R2Fe14B的晶场拟合与自旋重取向

## 用 Y₂Fe₁₄B 单晶确定 Fe 次晶格

- Y₂Fe₁₄B 单晶在 4.2K 和 300K 沿 [001]（c 轴）、[100]（a 轴）、[110] 的磁化曲线（开路、未作退磁修正）：300K 的 $H_{\mathrm{a}}$ 大于 4.2K；[100] 与 [110] 曲线重合，表明 Fe 次晶格在垂直 c 轴的平面内无各向异性（#L5131-#L5137）。
- 由磁化曲线得 $M_{\mathrm{Fe}}^{\mathrm{S}}$ 与 $K_{1}^{\mathrm{Fe}}=\mu M_{\mathrm{Fe}}^{\mathrm{S}}H_{\mathrm{a}}^{\mathrm{Fe}}/2$（原文系数照录，#L5131）：
  - 4.2K：$M_{\mathrm{Fe}}^{\mathrm{S}}=29.5\,\mu_{\mathrm{B}}/\mathrm{f.u.}$（$\mu_{0}M_{\mathrm{Fe}}^{\mathrm{S}}=1.49\ \mathrm{T}$），$\mu_{\mathrm{Fe}}=2.10\,\mu_{\mathrm{B}}$，$K_{1}^{\mathrm{Fe}}=15.8\ \mathrm{K/f.u.}=0.71\ \mathrm{MJ/m^{3}}$；
  - 300K：$M_{\mathrm{Fe}}^{\mathrm{S}}=26.0\,\mu_{\mathrm{B}}/\mathrm{f.u.}$（1.31T），$\mu_{\mathrm{Fe}}=1.86\,\mu_{\mathrm{B}}$，$K_{1}^{\mathrm{Fe}}=24.5\ \mathrm{K/f.u.}=1.1\ \mathrm{MJ/m^{3}}$。
- R-R 作用比 R-Fe 弱很多，忽略（#L5143）。

## R₂Fe₁₄B 的模型方程

- Fe 次晶格能量（式4-115，#L5145-#L5149）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $E^{\mathrm{Fe}}(T)=K_{1}^{\mathrm{Fe}}(T)\sin^{2}\theta-[\gamma n_{\mathrm{FeR}}M_{\mathrm{R}}(T)+\mu_{0}H]\cdot M_{\mathrm{Fe}}(T)$ | （4-115） |
| **文字式** | $\text{Fe次晶格能量}=\text{Fe一级各向异性能}-[\text{耦合系数}\times\text{Fe-R交换场系数}\times\text{R磁化强度}+\text{外场}]\cdot\text{Fe磁化强度}$ |  |

  其中 $\gamma=2(g_{\mathrm{J}}-1)/g_{\mathrm{J}}$。
- Nd₂Fe₁₄B 结构 Nd³⁺ 晶场哈密顿量（式4-116）：$B_{20}O_{20}+B_{22}^{\mathrm{s}}O_{22}^{\mathrm{s}}+B_{40}O_{40}+B_{44}^{\mathrm{c}}O_{44}^{\mathrm{c}}+B_{60}O_{60}+B_{64}^{\mathrm{c}}O_{64}^{\mathrm{c}}$；计算略去不重要的 $B_{42}^{\mathrm{s}}O_{42}^{\mathrm{s}}$、$B_{66}^{\mathrm{s}}O_{66}^{\mathrm{s}}$、$B_{62}^{\mathrm{s}}O_{62}^{\mathrm{s}}$，并用约束 $B_{n0}(z=0)=B_{n0}(z=1/2)$、$B_{n4}^{\mathrm{c}}(z=0)=B_{n4}^{\mathrm{c}}(z=1/2)$、$B_{22}^{\mathrm{s}}(z=0)=B_{22}^{\mathrm{s}}(z=1/2)$（#L5151-#L5155）。
- Nd 离子哈密顿量 $H^{\mathrm{R}}(i)=H_{\mathrm{cf}}(i)-(B_{\mathrm{RFe}}^{\mathrm{ex}}+B_{0})\cdot\mu_{\mathrm{Nd}}$（式4-117），$B_{\mathrm{RFe}}^{\mathrm{ex}}=-\gamma n_{\mathrm{RFe}}M_{\mathrm{Fe}}$（#L5157-#L5161）。
- 总能量 $E_{\mathrm{total}}=E^{\mathrm{Fe}}+\sum_{i}F^{\mathrm{R}}(i)-E^{\mathrm{ex}}=K_{1}^{\mathrm{Fe}}(T)\sin^{2}\theta-\mu_{0}H\cdot M_{\mathrm{Fe}}(T)+\sum_{i}F^{\mathrm{R}}(i)$（式4-118），$F^{\mathrm{R}}(i)=-k_{\mathrm{B}}T\ln Z_{\mathrm{R}}(i)$（式4-119）；Nd³⁺ 只需取 $J=9/2$ 基态，配分函数对 n=1~10 求和（式4-120），把 10×10 的 $\langle JM|H^{\mathrm{R}}(i)|JM\rangle$ 矩阵对角化得 $E_{n}$ 与 $|\Gamma_{n}\rangle$（式4-121），磁化强度按式(4-122)作热平均（#L5163-#L5179）。
- 拟合流程：引入 $\{B_{kq}^{\alpha}\}$ 与 $n_{\mathrm{NdFe}}$，直接采用 $M_{\mathrm{Fe}}(T)$、$K_{1}^{\mathrm{Fe}}(T)$ 实验值，解式(4-115)、(4-117)、(4-122)，与实测 M(T) 比较，同时满足 $E_{\mathrm{total}}$ 极小；Y₂Fe₁₄B 与 Nd₂Fe₁₄B 居里温度不同，按 $T/T_{\mathrm{c}}$ 定标（#L5181-#L5185）。

## Nd₂Fe₁₄B 单晶拟合结果

- 实测：4.2K、100K、150K、275K，外场至 19T，沿 [001]、[100]、[110]；4.2K、100K、150K 时 [100] 与 [110] 磁化曲线有差异 → 垂直 (001) 的面内存在各向异性；275K 时这种各向异性消失（#L5187）。
- 拟合得 $n_{\mathrm{NdFe}}=307\mu_{0}$；低温段拟合较好，275K 时计算所用参数比低温相应值低 15%（#L5187）。
- 计算用 $B_{kq}^{\alpha}=\theta_{k}A_{kq}^{\alpha}\langle r^{k}\rangle$，$\theta_{2}=\alpha_{\mathrm{J}}=-0.6428\times10^{-2}$，$\theta_{4}=\beta_{\mathrm{J}}=-2.911\times10^{-4}$，$\theta_{6}=\gamma_{\mathrm{J}}=-37.99\times10^{-6}$；$\langle r^{2}\rangle=1.114a_{0}^{2}$，$\langle r^{4}\rangle=2.910a_{0}^{4}$，$\langle r^{6}\rangle=15.03a_{0}^{6}$（#L5187）。

表4-16 Nd₂Fe₁₄B 中 Nd³⁺ 晶场参数 $B_{kq}^{\alpha}$（K）与晶场系数 $A_{kq}^{\alpha}$（K·(a₀ᵏ)⁻¹）（#L5189-#L5197）：

| 量/晶位 | q=20 | 22 | 40 | 44 | 60 | 64 |
|:---|---:|---:|---:|---:|---:|---:|
| B（K），4f | −2.2 | ±1.4 | 12.3×10⁻³ | −36.7×10⁻³ | 12.5×10⁻⁴ | 189.4×10⁻⁴ |
| B（K），4g | −2.2 | ±4.3 | 10.7×10⁻³ | 34.4×10⁻³ | 12.5×10⁻⁴ | 72.2×10⁻⁴ |
| A（K·(a₀ᵏ)⁻¹），4f | 304 | ±200 | −14.5 | 43 | −2.2 | −33 |
| A（K·(a₀ᵏ)⁻¹），4g | 308 | ±600 | −12.6 | −41 | −2.2 | −13 |

- 自旋重取向：实验 $T\le T_{\mathrm{sr}}=135\ \mathrm{K}$ 时自发磁化偏离 c 轴；4.2K 时 $\theta_{\mathrm{c}}=30^{\circ}$；模型计算 $T_{\mathrm{sr}}=138\ \mathrm{K}$、4.2K 时 $\theta_{\mathrm{c}}=28.5^{\circ}$，与实验接近（#L5199）。
- 一级磁化异动：低温下沿 [100] 外场超过临界场 $\mu_{0}H>16\ \mathrm{T}$ 时，Ms 由难磁化方向 [100] 跳到易磁化方向 [001]，属于 Type I FOMP（#L5201）。
- 4.2K 磁结构：晶胞内同一平面中 4f、4g 两晶位的 4 个 Nd³⁺（Nd₁①、Nd₁②、Nd₂①、Nd₂②）磁矩不共线，但位于 [001]-[110] 平面（即 (110) 平面）内；Nd³⁺ 磁矩与 Fe 磁矩夹角不大（原文此处 OCR 截断，仅可辨“3°”，#L5203）。
- 由单晶 [001]、[100]、[110] 的 M(H,T) 可推出 $\{K_{i}\}$ 随温度变化（图4-45），$K_{i}$ 与晶场参数关系见式(4-96)，$K_{1}=K_{1}^{\mathrm{Fe}}+K_{1}^{\mathrm{Nd}}$：低温下 $K_{2}(K_{2}')$ 与 $K_{3}(K_{3}')$ 起非常重要的作用；275K 时各向异性主要来自 $K_{1}$ 的贡献和 $K_{2}$ 的少量贡献（#L5205）。

## 其他 R₂Fe₁₄B 的规律

- 交换晶场模型同样拟合 Pr₂Fe₁₄B、Tb₂Fe₁₄B、Dy₂Fe₁₄B、Ho₂Fe₁₄B、Er₂Fe₁₄B、Tm₂Fe₁₄B 单晶（#L5219-#L5229）：
  - Pr₂Fe₁₄B：易 c 轴，仅低于 100K 时沿 [100] 出现 Type I FOMP，不发生自旋重取向；
  - Tb₂Fe₁₄B、Dy₂Fe₁₄B：强易 c 轴各向异性，垂直 c 轴的平面内无各向异性，无自旋重取向与 FOMP；
  - Ho₂Fe₁₄B：易 c 轴，面内有各向异性；$T<T_{\mathrm{sr}}(\mathrm{Ho})=57\ \mathrm{K}$ 发生自旋重取向，4.2K 时 Ho³⁺ 磁矩偏离 c 轴 $\theta_{\mathrm{c}}(\mathrm{Ho})=23^{\circ}$；
  - Er₂Fe₁₄B、Tm₂Fe₁₄B：存在自旋重取向，转变温度 $T_{\mathrm{sr}}(\mathrm{Er})=325\ \mathrm{K}$、$T_{\mathrm{sr}}(\mathrm{Tm})=315\ \mathrm{K}$；高于 $T_{\mathrm{sr}}$ 为易 c 轴，低于 $T_{\mathrm{sr}}$ 时 R³⁺ 磁矩在 [100] 与 [110] 形成的平面内、位于两晶轴之间。
- 表4-17 给出 R=Pr、Nd、Tb、Dy、Ho、Er、Tm（及 Yb）两晶位的 $A_{kq}^{\alpha}$ 与 $n_{\mathrm{RFe}}$（#L5269-#L5281）；拟合所得 $n_{\mathrm{RFe}}$ 略大于由居里温度获得的值，但从 Pr 到 Tm 的变化趋势与其他金属间化合物相同（#L5239）。
- 两个稀土晶位 4f、4g 的二级晶场系数平均值 $\langle A_{20}\rangle$：Pr₂Fe₁₄B 与 Yb₂Fe₁₄B 的 $\langle A_{20}\rangle$ 比其他 5 个化合物的 $\bar{A}_{20}$ 平均值低 40% 以上，可能是 Pr、Yb 的 4f 电子磁性不稳定所致（#L5239）。
- 磁性相图（图4-51，#L5289）：Fe 次晶格（R=Y、La、Gd、Lu）始终单轴各向异性。室温下 R 次晶格主要二级项起作用：R=Ce、Pr、Nd、Tb、Dy、Ho（αJ<0）化合物为单轴；R=Sm、Er、Tm（αJ>0）为平面；室温下 Yb（αJ>0）反而单轴，说明 $|K_{1}^{\mathrm{Yb}}|<K_{1}^{\mathrm{Fe}}$；低温下 Yb（T≤115K）呈平面，Nd（T≤135K）与 Ho（T≤57K）发生自旋重取向，Nd₂Fe₁₄B 变为锥面易磁化、Ho₂Fe₁₄B 为易平面。
- R₂Fe₁₄B 的面内各向异性不能简单由四阶 Stevens 系数 β_J 决定（与 RFe₁₁Ti 不同），因 $A_{64}$ 相关晶场项在低温下对各向异性贡献很大（#L5289-#L5295）：
  - 低温下 Nd₂Fe₁₄B（βJ<0）、Ho₂Fe₁₄B（βJ<0）、Er₂Fe₁₄B（βJ>0）、Tm₂Fe₁₄B（βJ>0）的 Ms 位于 (110) 平面内；
  - Pr₂Fe₁₄B（βJ<0）、Tb₂Fe₁₄B（βJ>0）、Dy₂Fe₁₄B（βJ<0）的 Ms 在 (001) 平面内几乎没有各向异性。
