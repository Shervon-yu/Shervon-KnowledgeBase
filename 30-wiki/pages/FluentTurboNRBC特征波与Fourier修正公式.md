---
type: concept
title: FluentTurboNRBC特征波与Fourier修正公式
question: Turbo-specific NRBC 如何用特征变量和 Fourier 分解修正边界解，亚声速入口/出口哪些特征波由外推决定、平均特征谐波如何算，边界流变量如何更新？
description: Turbo NRBC 将线性化 Euler 方程化为 δC=TδQ；亚声速入口 δC5、出口 δC1–4 由流场外推；入射特征分平均与谐波，按 δC_new=δC̄i+δC_iL 与欠松弛更新；入口平均残余 R1–R4 强加熵、气流角、滞止焓，出口 δC̄5=−2(p̄−p_out)；δQ=T⁻¹δC 更新 p、u、T。
aliases: [Turbo NRBC公式, Fluent turbo NRBC theory, 透平无反射边界公式]
domain: 计算流体力学
status: stable
confidence: medium
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.1.3
    lines: "#L47694-#L47876"
related: ["[[FluentTurbo特定NRBC设置流程]]", "[[Fluent声学边界无反射模型选型]]", "[[Fluent通用NRBC特征波幅与松弛系数公式]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentTurboNRBC特征波与Fourier修正公式

> 覆盖：《Ansys Fluent User's Guide》§7.7.1.3（#L47694-#L47876）。页型：P-01 单点断言页。

## 单点断言

Turbo-specific NRBC 把线性化 Euler 方程变换为特征变量形式 $\tilde Q=T^{-1}C$（式7.153），借 $\delta C=T\,\delta Q$（式7.155）由特征增量求流变量增量；出射特征由内部外推，入射特征按周向 Fourier 分解拆成“平均变化 + 局部谐波”，经式7.157–7.158 欠松弛后施加，再由式7.192–7.195 更新边界流变量（《Ansys Fluent User's Guide》#L47700-#L47876）。

## 关键依据

### 特征变量与更新式

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\tilde Q=T^{-1}C,\qquad \delta C=T\,\delta Q$ | （7.153）（7.155） |
| **文字式** | $\text{扰动解向量}=\text{变换矩阵}^{-1}\times\text{特征变量},\qquad \text{特征变量增量}=\text{变换矩阵}\times\text{扰动解增量}$ |  |

- $\tilde Q=(\tilde\rho,\tilde u_a,\tilde u_t,\tilde u_r,\tilde p)^T$（原文排印多一 u_r 行，OCR）；上划线量为沿 pitchwise 平均，分析用圆柱坐标系；$\bar a$ 为边界 zone 平均声速（#L47708-#L47712）。
- 出射特征：亚声速入口 1 个（$\delta C_5$）、亚声速出口 4 个（$\delta C_1$–$\delta C_4$），由式7.155 用外推流场算；入射特征：入口 4 个（$\delta C_1$–$\delta C_4$）、出口 1 个（$\delta C_5$），拆为平均 $\delta\bar C_i$ 与局部 $\delta C_{iL}$（#L47722-#L47724）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\delta C_{i,j}=\delta C_{i,old,j}+\sigma\left(\delta C_{i,new,j}-\delta C_{i,old,j}\right)$ | （7.157） |
| **文字式** | $\text{当前特征增量}=\text{旧特征增量}+\text{欠松弛因子}\times\left(\text{新特征增量}-\text{旧特征增量}\right)$ |  |
| **符号式** | $\delta C_{i,new,j}=\delta\bar C_i+\delta C_{iL,j}$ | （7.158） |
| **文字式** | $\text{新特征增量}=\text{平均特征增量}+\text{局部特征增量}$ |  |

其中 i=1,2,3,4（入口）或 i=5（出口）；j=1,…,N 为 pitchwise 网格下标，含周期点一次；σ 为欠松弛因子（原文默认值缺失，OCR 待核）；方法假设 pitchwise 周期解。0 阶 Fourier 模=周向平均按标准 1D 特征理论，其余谐波按 2D NRBC 处理（#L47730-#L47736）。

### 入口（亚声速）

平均入射特征由“入口给定熵、径向角 α_r、切向角 α_t 与滞止焓 h0”要求确定：入口给 p0、T0 可算 s_in、h0_in；令四个残差为零（#L47740-#L47748）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $R_1=\bar p(\bar s-s_{in}),\quad R_2=\bar\rho\bar a(\bar u_t-\bar u_a\tan\alpha_t)$ | （7.159）（7.160） |
| **文字式** | $\text{熵残差}=\text{平均压力}\times(\text{平均熵}-\text{入口熵}),\quad\text{切向残差}=\text{平均密度}\times\text{平均声速}\times(\text{平均切向速度}-\text{平均轴向速度}\times\tan\alpha_t)$ |  |
| **符号式** | $R_3=\bar\rho\bar a(\bar u_r-\bar u_a\tan\alpha_r),\quad R_4=\bar\rho\left(\bar h_0-h_{0,in}\right)$ | （7.161）（7.162） |
| **文字式** | $\text{径向残差}=\text{平均密度}\times\text{平均声速}\times(\text{平均径向速度}-\text{平均轴向速度}\times\tan\alpha_r),\quad\text{焓残差}=\text{平均密度}\times(\text{平均滞止焓}-\text{入口滞止焓})$ |  |
| **符号式** | $s_{in}=\gamma\ln(T_{0,in})-(\gamma-1)\ln(p_{0,in}),\qquad h_{0,in}=c_p T_{0,in}$ | （7.163）（7.164） |
| **文字式** | $\text{入口熵}=\text{比热比}\times\ln(\text{入口总温})-(\text{比热比}-1)\times\ln(\text{入口总压}),\qquad\text{入口滞止焓}=\text{定压比热}\times\text{入口总温}$ |  |

（熵式原文为无量纲压/温形式；单位按原文未标。）平均特征增量 $\delta\bar C_1$–$\delta\bar C_4$ 由残差线性化式7.165 的 4×4 矩阵给出；矩阵与 M_a=ū_a/ā（7.166）、M_t（7.167）、M_r（7.168）、M=1+M_a−M_t tanα_t+M_r tanα_r（7.169）、M1=−1−M_a−M_r tanα_r（7.170）、M2=−1−M_a−M_t tanα_t（7.171）为依据，原文矩阵部分项排版疑似符号/分母误（OCR 待核）；tanα_t=e_t/e_a（7.176）、tanα_r=e_r/e_a（7.177），e_i=u_i/|u|（7.172–7.175）（#L47758-#L47796）。局部特征 $\delta C_{1L,j}=\bar p(s_j-\bar s)$、$\delta C_{2L,j}=C'_{2,j}-\bar\rho\bar a(u_{t,j}-\bar u_t)$、$\delta C_{3L,j}=-\bar\rho\bar a(u_{r,j}-\bar u_r)$、$\delta C_{4L,j}$ 为含 $\delta C_{1L}$–$\delta C_{3L}$ 与 $\bar\rho(h_{0,j}-\bar h_0)$ 的式7.178；第一、第四局部特征强迫局部熵与滞止焓等于平均稳态值。$C'_{2,j}$ 由第二特征逆 DFT 式7.179 得，其 Fourier 系数 $\hat C_{2,n}$ 由等距化第五特征 $C^*_{5,j}$ 按式7.180–7.182 得：β>0 分支含 $B=i\sqrt\beta$，β<0 时 $B=-sign(\bar u_t)\sqrt{|\beta|}$、β=ā²−ū_a²−ū_t²；$C^*_{5,j}$ 由任意分布的 $C_{5,j}=-\bar\rho\bar a(u_{a,j}-\bar u_a)+(p_j-\bar p)$（7.183）三次样条插值（#L47800-#L47824）。超声速入口：用户给静压 $p_{s,in}$、总压 $p_{0,in}$、总温 $T_{0,in}$ 足以定入口流（#L47826）。

### 出口（亚声速）与变量更新

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\delta\bar C_5=-2\left(\bar p-p_{out}\right)$ | （7.184） |
| **文字式** | $\text{平均第五特征增量}=-2\times(\text{出口面当前平均压力}-\text{期望平均出口压力})$ |  |

p_out 单叶道由用户指定，mixing-plane 计算由所赋 profile 得；局部 $\delta C_{5L,j}=C'_{5,j}+\bar\rho\bar a(u_{a,j}-\bar u_a)-(p_j-\bar p)$（7.185），$C'_{5,j}$ 由式7.186 逆 DFT，$\hat C_{5,n}$ 由等距化 $C^*_{2,j}$、$C^*_{4,j}$ 按式7.187–7.191 得（β>0 用 Fourier 和，β<0 用代数式；A2=2ū_a/(B−ū_t)，A4=(B+ū_t)/(B−ū_t)；C2j=ρ̄ā(u_tj−ū_t)，C4j=ρ̄ā(u_aj−ū_a)+(p_j−p̄)，由三次样条等距化）；超声速出口全部变量由内部外推（#L47830-#L47860）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $p_f=p_j+\delta p,\quad u_{a,f}=u_{a,j}+\delta u_a,\quad u_{t,f}=u_{t,j}+\delta u_t$ | （7.192）–（7.194） |
| **文字式** | $\text{面压力}=\text{节点压力}+\text{压力增量},\quad\text{面轴向速度}=\text{节点轴向速度}+\text{轴向速度增量},\quad\text{面切向速度}=\text{节点切向速度}+\text{切向速度增量}$ |  |
| **符号式** | $u_{r,f}=u_{r,j}+\delta u_r,\qquad T_f=T_j+\delta T$ | （7.195）及其前式 |
| **文字式** | $\text{面径向速度}=\text{节点径向速度}+\text{径向速度增量},\qquad\text{面温度}=\text{节点温度}+\text{温度增量}$ |  |

$\delta Q=T^{-1}\delta C$（由式7.155 反解）（#L47864-#L47876）。

## 适用范围与边界

- 以上公式仅对 turbo-specific NRBC 有效；适用求解器、网格、边界限制见 [[FluentTurbo特定NRBC设置流程]]。
- 原文多处 OCR 损坏：$\tilde Q$ 维数（排印六行）、$\delta Q$ 定义串、式7.157 默认 σ 数值空白、式7.165 矩阵与式7.180/7.187 的 β 分支下标排版异常——本页对疑似错误标“OCR 待核”，未擅自改写物理结论。
- 式7.163 熵为无量纲形式，原文未标单位；温度 K、焓 J/kg（由 h0=cpT0 对应，原文未逐项标单位）。

## 相关

- [[FluentTurbo特定NRBC设置流程]]
- [[Fluent声学边界无反射模型选型]]
- [[Fluent通用NRBC特征波幅与松弛系数公式]]
- [[Ansys Fluent User's Guide]]
