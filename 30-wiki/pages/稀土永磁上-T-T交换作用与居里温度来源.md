---
type: concept
title: 稀土永磁上-T-T交换作用与居里温度来源
question: 为什么Y-Fe化合物的居里温度随Fe-Fe间距增大而升高，而Y-Co化合物却相反，间隙原子C、N、H提高Tc又分别靠增强交换还是增大Fe磁矩？
description: T-T交换由同结构非磁性稀土化合物的Tc标定，Tc正比于n_TT、N_T与μ_T²；Y-Co中Co浓度越大Tc越高，Y-Fe中Fe-Fe间距大于0.245nm才呈铁磁交换、膨胀提高n_TT与Tc；间隙C、N、H的效果按膨胀与Fe磁矩贡献分系列说明。
aliases: [T-T交换作用, Fe-Fe交换, Co-Co交换, 间隙原子提高居里温度]
domain: 稀土永磁材料
status: draft
confidence: high
sources:
  - book: 稀土永磁材料（上）_胡伯平、饶晓雷、王亦忠_第1版_2017
    section: 第4章 4.1.4.1 T-T 交换作用
    lines: "#L4149-#L4264"
related: ["[[稀土永磁材料（上）-总览]]", "[[稀土永磁上-分子场模型与交换场系数]]", "[[稀土永磁上-居里温度与交换作用来源分解]]"]
updated: 2026-12-30
---

# 稀土永磁上-T-T交换作用与居里温度来源

## 用非磁性稀土化合物标定 n_TT

- T 次晶格交换场系数 $n_{\mathrm{TT}}$ 由同结构非磁性稀土化合物（Y-T、La-T、Lu-T）的居里温度获得：$n_{\mathrm{TT}}=T_{\mathrm{c}}/[4N_{\mathrm{T}}S_{\mathrm{T}}^{*}(S_{\mathrm{T}}^{*}+1)\mu_{\mathrm{B}}^{2}/(3k_{\mathrm{B}})]$（式4-33，#L4151-#L4153）。
- 设 T 原子平均磁矩 $\mu_{\mathrm{T}}=2S_{\mathrm{T}}^{*}\mu_{\mathrm{B}}$，可把上式改写为（式4-34，#L4157-#L4159）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $T_{\mathrm{c}}=n_{\mathrm{TT}}\dfrac{N_{\mathrm{T}}}{3k_{\mathrm{B}}}\dfrac{S_{\mathrm{T}}^{*}+1}{S_{\mathrm{T}}^{*}}\mu_{\mathrm{T}}^{2}$ | （4-34） |
| **文字式** | $\text{居里温度}=\text{过渡族交换场系数}\times\dfrac{\text{单位体积过渡族原子数}}{3\times\text{玻尔兹曼常数}}\times\dfrac{\text{有效自旋}+1}{\text{有效自旋}}\times\text{过渡族原子磁矩}^{2}$ |  |

  可见 $T_{\mathrm{c}}$ 同 $n_{\mathrm{TT}}$、$N_{\mathrm{T}}$、$\mu_{\mathrm{T}}^{2}$ 三者乘积相关（#L4161-#L4227）。
- 由 YFe₂、YFe₃、Y₆Fe₂₃、Y₂Fe₁₇、Y₂Fe₁₄B 的磁矩与顺磁有效磁矩比较，$\mu_{\mathrm{Fe}}$ 与实验顺磁有效磁矩 $\mu_{\mathrm{eff}}^{\mathrm{Fe}}(\exp)$ 成正比，实验值是计算值 $[(S_{\mathrm{T}}^{*}+1)/S_{\mathrm{T}}^{*}]^{1/2}\mu_{\mathrm{Fe}}$ 的 1.34~1.38 倍（#L4161）。

## Y-Fe 与 Y-Co 的对比

- $T_{\mathrm{c}}$ 随单位体积 T 原子数 $N_{\mathrm{T}}$：Y-Fe 随 $N_{\mathrm{T}}$ 增大而降低；Y-Co 随 $N_{\mathrm{T}}$ 增大而升高（图4-11，#L4163）。
- $T_{\mathrm{c}}$ 随 $n_{\mathrm{TT}}$：Y-Fe 的 $T_{\mathrm{c}}$ 与 $n_{\mathrm{TT}}$ 近似成正比；Y-Co 的 $T_{\mathrm{c}}$ 与 $n_{\mathrm{TT}}$ 关系不同（原文该句 OCR 截断，#L4173）。
- $T_{\mathrm{c}}$ 随 $\mu_{\mathrm{T}}^{2}$：Y-Fe 数据在 300~600K 间跳跃，Y-Fe 二元化合物 $T_{\mathrm{c}}$ 随 $\mu_{\mathrm{Fe}}^{2}$ 增大而下降，依赖关系比 Y-Co 弱得多；Y-Co 的 $T_{\mathrm{c}}-\mu_{\mathrm{Co}}^{2}$ 为线性关系，Co 原子磁矩越大 $T_{\mathrm{c}}$ 越高（#L4179）。1974 年 Givord 和 Lemaire 率先讨论 $T_{\mathrm{c}}-\mu_{\mathrm{T}}^{2}$ 依赖（#L4179-#L4183）。
- 两类化合物 $n_{\mathrm{TT}}$ 随 $N_{\mathrm{T}}$ 或 $\mu_{\mathrm{T}}^{2}$ 的依赖基本相同：随 $N_{\mathrm{T}}$ 减小或 $\mu_{\mathrm{T}}$ 增大，$n_{\mathrm{TT}}$ 单调下降；且 $\mu_{\mathrm{T}}^{2}$ 随 $N_{\mathrm{T}}$ 增大而变大（图4-14~4-16，#L4189）。
- 归纳（#L4205）：
  - Y-Co：$N_{\mathrm{Co}}$ 越大 → $\mu_{\mathrm{Co}}$ 越大 → Co-Co 交换变弱（$n_{\mathrm{CoCo}}$ 变小）→ $T_{\mathrm{c}}$ 升高；
  - Y-Fe：$N_{\mathrm{Fe}}$ 越小 → $\mu_{\mathrm{Fe}}$ 越小 → Fe-Fe 交换变强（$n_{\mathrm{FeFe}}$ 变大）→ $T_{\mathrm{c}}$ 升高。
- 平均原子体积 $\langle V_{a}\rangle$ 增大时 Y-Fe 的 $T_{\mathrm{c}}$ 升高，Y-Co 的 $T_{\mathrm{c}}$ 减小（图4-17，#L4207）。Y 原子体积约为 Fe、Co 的三倍，Y 浓度增大对应 $N_{\mathrm{Fe}}$、$N_{\mathrm{Co}}$ 减小与 $\langle V_{a}\rangle$ 增大（#L4207）。

## Fe-Fe 间距与交换符号

- Givord 和 Lemaire 提出 Y-Fe 化合物的交换作用与 Fe-Fe 原子间距 $d_{\mathrm{FeFe}}$ 密切相关：$d_{\mathrm{FeFe}}>0.245\ \mathrm{nm}$ 时 Fe-Fe 交换为“+”，小于 $0.245\ \mathrm{nm}$ 时为“−”（#L4215）。
- 同构 Y₂Fe₁₇ 的 $T_{\mathrm{c}}$ 比 Lu₂Fe₁₇ 高 40K，晶胞体积大 $\Delta V/V=2.1\%$，$dT_{\mathrm{c}}/d\lg V\approx1900\ \mathrm{K}$（#L4215）。间隙 R-T 化合物的发现进一步证明：同结构 R-Fe 化合物晶胞体积（Fe-Fe 平均间距）越大，居里温度越高（#L4215）。

## 间隙原子对 T-T 交换的调控实例

| 体系 | 间隙量与Tc变化 | 膨胀与每个间隙原子效应 | 主导因素 |
|:---|:---|:---|:---|
| Y₂Fe₁₇C_y | y=2：Tc 673K，比 Y₂Fe₁₇ 高 349K，ΔTc/Tc=108% | ΔV/V=7.7%，每个C使体积膨胀3.8%、Tc提高175K，dTc/dlgV≈4530K；n_FeFe 由118μ₀（y=0）升至282μ₀（y=2），每C提高82μ₀ | 晶格膨胀、Fe-Fe间距增大使 n_FeFe 线性提高；Fe磁矩略降约3%（μ²降约6%），N_Fe降约7% |
| Y₂Fe₁₇N₂.₆ | n_FeFe=288μ₀，每N提高65.4μ₀ | 每个N使体积膨胀2.7%、Tc提高142K，dTc/dlgV≈5230K | 同C，N原子比C膨胀更有效地提高Tc |
| Y(Fe₁₁Ti)C₀.₉ | Tc 678K（母体 524K），ΔTc/Tc=29.4% | ΔV/V=2.0%，每C：体积+2.2%、Tc+154K，dTc/dlgV≈7000K；n_FeFe 231→251μ₀ | 交换场系数增大不足9%，μ_Fe² 高约30%、N_Fe降约2%：主要靠Fe原子磁矩增大 |
| Y(Fe₁₁Ti)N₀.₈ | Tc 742K，ΔTc/Tc=41.6% | ΔV/V=2.1%，每N：体积+2.6%、Tc+218K，dTc/dlgV≈10380K；n_FeFe=234μ₀ | 同C：主要靠Fe原子磁矩增大 |
| Y₃(Fe₂₈.₁Mo₀.₉)N_x（3.7≤x≤4.0） | Tc 659K（母体 376K），ΔTc/Tc=75.3% | ΔV/V=5.3%，每N：体积+1.4%、Tc+73K，dTc/dlgV≈5340K；n_FeFe 161→232μ₀（+43.4%） | μ_Fe² 高28.6%、N_Fe降5%：交换增强与Fe磁矩增大共同作用 |
| Y₂Fe₁₄BH₃ | Tc 662K（母体 +74K），ΔTc/Tc=12.6% | ΔV/V=2.7%，每个H：体积+0.9%、Tc+25K，dTc/dlgV≈2770K；n_FeFe 232→241μ₀ 变化很小 | μ_Fe增大5.7%（μ²+11.1%）、N_Fe降1.7%：主要靠Fe原子磁矩增大；H体积仅N的1/16、C的1/14，膨胀作用弱 |

（表内数据依次见 #L4217-#L4227、#L4233-#L4241、#L4243、#L4249-#L4263。）

- 说明：R₂Fe₁₄B 无间隙碳化物报道，间隙氮化物的真实性也无定论（#L4245）；Y(Fe₁₁Ti) 的母体 $T_{\mathrm{c}}=524\ \mathrm{K}$（#L4233）。
- 对 Y(Fe₁₁Ti) 的 C/N 化物与 Y₃(Fe₂₈.₁Mo₀.₉)N_x，因母体 Fe-Fe 交换已改善，间隙原子带来的 Tc 总提升小于 Y₂Fe₁₇，但单个原子的提升幅度更大（#L4241-#L4243）。
