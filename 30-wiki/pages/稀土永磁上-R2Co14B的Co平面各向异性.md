---
type: entity
title: 稀土永磁上-R2Co14B的Co平面各向异性
question: 同为R2T14B结构，为何T=Co的La2Co14B、Gd2Co14B全程为平面各向异性，而T=Fe的R2Fe14B中Fe次晶格却为单轴？Nd2Co14B又为何在37K以下和545K以上偏离单轴？
description: R2Co14B中Co次晶格为平面各向异性而Fe次晶格为单轴；Nd2Co14B拟合得n_NdCo=302μ0、A20≈348–368K/a0²，37K以下偏离c轴、37–545K单轴、545K以上平面，20.4T沿[100]发生Type I FOMP；Pr2Co14B、Tb2Co14B分别在660K、795K由单轴转平面。
aliases: [R2Co14B, Nd2Co14B, Pr2Co14B, La2Co14B]
domain: 稀土永磁材料
status: draft
confidence: high
sources:
  - book: 稀土永磁材料（上）_胡伯平、饶晓雷、王亦忠_第1版_2017
    section: 第4章 4.4.4 R2Co14B
    lines: "#L5297-#L5342"
related: ["[[稀土永磁材料（上）-总览]]", "[[稀土永磁上-R2Fe14B的晶场拟合与自旋重取向]]", "[[稀土永磁上-RCo5的晶场拟合与自旋重取向]]"]
updated: 2026-12-30
---

# 稀土永磁上-R2Co14B的Co平面各向异性

## Co 次晶格与 Fe 次晶格的方向相反

- 用交换与晶场模型分析 R₂Co₁₄B；图4-52 为 Nd₂Co₁₄B、La₂Co₁₄B、Gd₂Co₁₄B 饱和磁化强度随温度，图4-53 为三者 K₁ 随温度的实验曲线（#L5299-#L5313）。
- 实验：Nd₂Co₁₄B 为单轴各向异性（37K<T<545K）；La₂Co₁₄B 与 Gd₂Co₁₄B 为平面各向异性（#L5303）。
- 结论：在 R₂T₁₄B 结构化合物中，T=Co 次晶格为平面各向异性，T=Fe 次晶格为单轴各向异性（#L5303）。

## Nd₂Co₁₄B 的拟合与实验特征

- 分析 Nd₂Co₁₄B 的考虑与假设（#L5315）：
  - 用交换作用模型拟合自发磁化强度随温度曲线，得 $n_{\mathrm{NdCo}}=302\mu_{0}$；
  - 温度升至 $T=545\ \mathrm{K}$ 时发生从 c 轴到平面的自旋重取向；
  - 4.2K 时发生 $T_{\mathrm{sr}}=37\ \mathrm{K}$ 的自旋重取向，4.2K 时自发磁化强度与 c 轴夹角 $\theta_{\mathrm{c}}=12^{\circ}$。
- 李宏硕等[77]由 4.2K Nd₂Co₁₄B 单晶磁化曲线拟合得（#L5315）：
  - $B_{20}=-2.5\ \mathrm{K}$，$A_{20}=348\ \mathrm{K}/a_{0}^{2}$，绝对值略大于 Nd₂Fe₁₄B 的 $B_{20}=-2.2\ \mathrm{K}$（$A_{20}=306\ \mathrm{K}/a_{0}^{2}$）；
  - $B_{40}=0.25\,B_{40}(\mathrm{Nd_{2}Fe_{14}B})=2.9\times10^{-3}\ \mathrm{K}$（原文 OCR 显示“−0.25”，符号待核），$A_{40}=3.5\ \mathrm{K}/a_{0}^{4}$；
  - $B_{60}=0.80\,B_{60}(\mathrm{Nd_{2}Fe_{14}B})=1.0\times10^{-3}\ \mathrm{K}$，$A_{60}=-1.8\ \mathrm{K}/a_{0}^{6}$；
  - 假设 $B_{kq}^{\alpha}/B_{k0}^{\alpha}(\mathrm{Nd_{2}Co_{14}B})=B_{kq}^{\alpha}/B_{k0}^{\alpha}(\mathrm{Nd_{2}Fe_{14}B})$。
- 闫羽、赵铁松、金汉民[78]用类似模型分析 Pr₂Co₁₄B、Nd₂Co₁₄B 单晶，结果与李宏硕接近（两文晶场系数定义不同，需换算，#L5315-#L5319）：
  - Pr₂Co₁₄B：$A_{20}=367\ \mathrm{K}/a_{0}^{2}$，$A_{40}=15.6\ \mathrm{K}/a_{0}^{4}$，$A_{60}=-1.8\ \mathrm{K}/a_{0}^{6}$；
  - Nd₂Co₁₄B：$A_{20}=368\ \mathrm{K}/a_{0}^{2}$，$A_{40}=15.5\ \mathrm{K}/a_{0}^{4}$，$A_{60}=-1.9\ \mathrm{K}/a_{0}^{6}$。
- 图4-54 为两化合物 4.2K、293K 单晶磁化曲线拟合；外场 $\mu_{0}H_{\mathrm{cr}}=20.4\ \mathrm{T}$ 时，Nd₂Co₁₄B 沿 [100] 发生第一类一级磁化异动（Type I FOMP），自发磁化强度从偏向 [001] 的方向跳到靠近 [100] 的方向（#L5319）。

## R₂Co₁₄B 磁性相图

图4-55（数据取自文献[12]）的相图分析（#L5331-#L5341）：

| 化合物 | 判据/特征 | 磁结构 |
|:---|:---|:---|
| Y₂Co₁₄B、La₂Co₁₄B、Gd₂Co₁₄B | 仅 Co 次晶格贡献，$K_{1}^{\mathrm{Co}}<0$ | 整个有序温区平面 |
| Pr₂Co₁₄B | $K_{1}^{\mathrm{Pr}}>0$、$K_{2}^{\mathrm{Pr}}>0$、$K_{3}^{\mathrm{Pr}}<0$；$T\le660\ \mathrm{K}$ 时 $K_{1}^{\mathrm{Co}}+K_{1}^{\mathrm{Pr}}+K_{2}^{\mathrm{Pr}}+K_{3}^{\mathrm{Pr}}>0$ 且 $K_{1}^{\mathrm{Co}}+K_{1}^{\mathrm{Pr}}>0$ | T≤660K 单轴；T>660K 平面（$K_{1}^{\mathrm{Co}}<0$ 与 $K_{1}^{\mathrm{Pr}}>0$ 竞争） |
| Nd₂Co₁₄B | $K_{1}^{\mathrm{Nd}}<0$、$K_{2}^{\mathrm{Nd}}>0$、$K_{3}^{\mathrm{Nd}}<0$；T≤37K 时 $\sin^{2}\theta=\{-K_{2}^{\mathrm{Nd}}\pm[(K_{2}^{\mathrm{Nd}})^{2}-3(K_{1}^{\mathrm{Co}}+K_{1}^{\mathrm{Nd}})K_{3}^{\mathrm{Nd}}]^{1/2}\}/3K_{3}^{\mathrm{Nd}}$ 成立 | T≤37K 磁化强度偏离 c 轴；37K<T<545K 单轴；T≥545K 平面 |
| Sm₂Co₁₄B | Sm³⁺ α_J>0，J 混合态，$K_{1}^{\mathrm{Sm}}<0$ | 整个有序温区平面 |
| Tb₂Co₁₄B | 与 Pr₂Co₁₄B 类似 | T≤795K 单轴；T>795K 平面 |

- Pr₂Co₁₄B、Nd₂Co₁₄B 的 $K_{i}^{\mathrm{R}}$ 由 0K 时 $\{A_{k0}\}$ 代入式(4-96)算出，再由式(4-80)~(4-84)确定一定温度下的磁结构（#L5331-#L5335）。
- 注：#L5335 将“37K<T<545K 单轴”一句的主语误写为“同 Nd₂Co₁₄B 化合物相同”，按上下文应为与其他 R₂Co₁₄B 比较，OCR 待核。
