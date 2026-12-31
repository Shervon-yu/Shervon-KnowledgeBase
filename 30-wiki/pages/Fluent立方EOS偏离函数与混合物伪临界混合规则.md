---
type: concept
title: Fluent立方EOS偏离函数与混合物伪临界混合规则
question: 立方状态方程如何由理想气体性质加偏离函数得到焓、内能、比热和熵，混合物伪临界常数有哪三种混合规则？
description: 依据 §8.16.3.3 与 §8.16.3.5，给出偏离函数定义 eq8.88、焓/内能/比热/熵公式 eq8.89–8.96，以及 mole-weighted 与 one-fluid van der Waals 伪临界公式 eq8.97–8.103。
aliases: [偏离函数, departure function, 伪临界, one-fluid van der Waals, 混合物临界常数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.16.3.3
    lines: "#L51982-#L52085"
  - book: Ansys Fluent User's Guide
    section: §8.16.3.5
    lines: "#L52100-#L52171"
related: ["[[Fluent立方状态方程真实气体-四种EOS与限制]]", "[[Fluent立方EOS真实气体-输入步骤与亚临界相态]]", "[[Fluent标准态焓熵与未燃热扩散率-反应与预混输入]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent立方EOS偏离函数与混合物伪临界混合规则

## 偏离函数（§8.16.3.3，`#L51982-#L52085`）

真实气体焓、熵、比热由**理想气体性质 + 偏离函数**计算：$F_{dep}=F_{ideal}(T,P)-F(T,P)$（8.88）。

- 焓 $H=H_{ideal}-H_{dep}/MW$（8.89）；$H_{dep}=-PV+RT-\dfrac{T\partial a/\partial T-a}{\Delta}\ln\!\left[\dfrac{2V+\delta+\Delta}{2V+\delta-\Delta}\right]$（8.90），$\Delta=(\delta^2-4\varepsilon)^{0.5}$（8.91）；$H_{ideal}$ 为温度 T 的理想气体焓（J/kg），$H_{dep}$ 偏离焓（J/kmol），MW=平均分子量 kg/kmol。
- 偏离内能 $U_{dep}=-\dfrac{T\partial a/\partial T-a}{\Delta}\ln\!\left[\dfrac{2V+\delta+\Delta}{2V+\delta-\Delta}\right]$（8.92）。
- 比热 $c_p=c_{p,ideal}-\dfrac{c_{p,dep}}{MW}$（8.93）；$c_{p,dep}=c_{v,dep}-R-T\dfrac{(\partial V/\partial T)^2}{\partial V/\partial P}$（8.94）；$c_{v,dep}$ 由式 8.92 对 T 求导，体积偏导由式 8.76 求得。
- 熵 $S=S_{ideal,0}-\dfrac{S_{dep}}{MW}$（8.95）；$S_{dep}=-R\ln\!\left(\dfrac{V-b+c}{V_0}\right)-\dfrac{da/dT}{\Delta}\ln\!\left[\dfrac{2V+\delta+\Delta}{2V+\delta-\Delta}\right]$（8.96）；$S_{ideal,0}$ 为 T 与参考压力下理想气体熵，$V_0$ 为同条件下理想气体摩尔体积；压力项相消。α、δ、ε 按所选 EOS 的式 8.77–8.87 计算。

## 混合物：伪临界法（§8.16.3.5，`#L52100-#L52171`）

把混合物视为纯组分，用伪临界常数 $T_{cm},P_{cm},V_{cm},\omega_m$ 替换式 8.76–8.96 中对应常数；伪临界常数可能不同于实验混合临界值，但用于计算。三种方法：

| 方法 | 公式 | 适用（`#L52102-#L52125`） |
|---|---|---|
| mole-weighted-mixing-law（摩尔分数平均） | $C_{cm}=\sum_{i=1}^{k}x_i C_{ci}$（8.97），C 为 Tc、Pc、Vc 或 ω | 各纯组分临界性质差异不大的混合物推荐；最简单 |
| one-fluid-van-der-Waals-mixing-law（单流体 vdW 混合规则） | $(\alpha_m)^{0.5}=\sum_i x_i(\alpha_i)^{0.5}$（8.98）；$b_m=\sum_i x_i b_i$（8.99）；T_cm：SRK/PR 式（8.100）$T_{cm}=\dfrac{[\sum_i x_i T_{ci}/P_{ci}^{0.5}]^2}{\sum_i x_i T_{ci}/P_{ci}}$；RK/ARK 式（8.101）$T_{cm}^{1+n}=\dfrac{[\sum_i x_i\sqrt{T_{ci}^{(2+n)}/P_{ci}}]^2}{\sum_i x_i T_{ci}/P_{ci}}$；$P_{cm}=\dfrac{T_{cm}}{\sum_i(x_i T_{ci}/P_{ci})^2}$（8.102，原文分母括号位置 OCR 存疑）；$V_{cm}=\sum_i\dfrac{x_i P_{ci}V_{ci}}{T_{ci}}\left(\dfrac{T_{cm}}{P_{cm}}\right)$（8.103） | 由混合规则导出，作为 EOS 对混合物的直接表达；ω_m 用于计算式 8.81/8.84/8.86 的 n |

## 边界提示

- 纯组分临界常数缺失时 Fluent 用 CRANIUM/Joback 修正等估计；煤挥发分、柴油等有特定替代规则（§8.16.3.4，`#L52086-#L52099`）。
- 出处：[[Ansys Fluent User's Guide]] §8.16.3.3、§8.16.3.5；输入见 [[Fluent立方EOS真实气体-输入步骤与亚临界相态]]。
