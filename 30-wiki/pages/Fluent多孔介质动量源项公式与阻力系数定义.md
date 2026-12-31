---
type: concept
title: Fluent多孔介质动量源项公式与阻力系数定义
question: Fluent 多孔介质在动量方程里加什么源项，粘性/惯性阻力系数对应哪个公式，Darcy 和惯性损失怎么退化？
description: 多孔介质以动量汇形式加入源项：一般形式 S_i=−(Σ D_ij μ v_j + Σ C_ij ½ρ|v|v_j)，含粘性损失与惯性损失两部分；简单均匀介质退化为 S_i=−(μ/α v_i + C_2 ½ρ|v|v_i)，D 对角为 1/α、C 对角为 C_2；层流 Darcy 律 ∇p=−(μ/α)v，高流速可仅保留惯性项。
aliases: [多孔介质动量方程, porous media momentum source, Darcy inertial resistance]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.2
    lines: "#L41809-#L41879"
  - book: Ansys Fluent User's Guide
    section: §7.2.3.3
    lines: "#L41881-#L41899"
related: ["[[Fluent多孔介质能量方程与有效导热系数]]", "[[Fluent多孔介质表观速度与物理速度公式差异]]", "[[Fluent多孔跃迁边界压降公式与使用要点]]", "[[Ansys Fluent User's Guide]]", "[[FluentVanWinkle方程推算穿孔板惯性阻力系数]]", "[[Fluent玻璃纤维垫层流渗透率表]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质动量源项公式与阻力系数定义

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.2–§7.2.3.3（#L41809-#L41899），节属 §7.2（#L41501-#L43408）

## 定义

多孔介质通过在标准流体方程中加动量源项建模，源项含两部分：粘性损失项（Darcy，式7.1 右端第一项）与惯性损失项（右端第二项）（《Ansys Fluent User's Guide》§7.2.3.2 #L41817）。默认使用 Superficial Velocity Porous Formulation，即按多孔区体积流量计算表观相/混合物速度（#L41811）。

## 判据/计算

### 一般阻力形式（式7.1）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_{i}=-\left(\sum_{j=1}^{3}D_{ij}\mu v_{j}+\sum_{j=1}^{3}C_{ij}\frac{1}{2}\rho\left|v\right|v_{j}\right)$ | （7.1） |
| **文字式** | $\text{动量源项}_{i,\text{【N/m³】}}=-\left(\sum_{j=1}^{3}\text{粘性阻力矩阵元}_{ij}\times\text{动力黏度}_{\text{【Pa·s】}}\times\text{速度分量}_{j,\text{【m/s】}}+\sum_{j=1}^{3}\text{惯性阻力矩阵元}_{ij}\times\frac{1}{2}\times\text{密度}_{\text{【kg/m³】}}\times\left|\text{速度}\right|\times\text{速度分量}_{j,\text{【m/s】}}\right)$ |  |

$S_i$ 为第 $i$ 个（x、y 或 z）动量方程的源项，$|v|$ 为速度大小；$D$、$C$ 为给定矩阵（OCR：原文“and and are prescribed matrices”处符号缺失，D_ij/C_ij 命名按后文式7.5 的 $1/\alpha_{ij}$ 与式7.7 的 $C_{2,ij}$ 推定，标「OCR 待核」）（#L41819-#L41821）。该动量汇贡献于多孔 cell 内的压力梯度，产生与速度（或其平方）成比例的压力降（#L41821）。

### 简单均匀多孔介质（式7.2）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_{i}=-\left(\dfrac{\mu}{\alpha}v_{i}+C_{2}\dfrac{1}{2}\rho\left|v\right|v_{i}\right)$ | （7.2） |
| **文字式** | $\text{动量源项}_{i,\text{【N/m³】}}=-\left(\dfrac{\text{动力黏度}_{\text{【Pa·s】}}}{\text{渗透率}_{\text{【m²】}}}\times\text{速度分量}_{i,\text{【m/s】}}+\text{惯性阻力系数}_{\text{【1/m】}}\times\dfrac{1}{2}\times\text{密度}_{\text{【kg/m³】}}\times\left|\text{速度}\right|\times\text{速度分量}_{i,\text{【m/s】}}\right)$ |  |

其中 $\alpha$ 为渗透率（permeability），$C_2$ 为惯性阻力系数（inertial resistance factor）；把 $D$ 取为对角阵且对角元 $1/\alpha$、$C$ 取对角阵且对角元 $C_2$（其余元为 0）即得此形式（#L41827-#L41829）。

### 幂律源项（式7.3）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S_{i}=-C_{0}\left|v\right|^{C_{1}}=-C_{0}\left|v\right|^{\left(C_{1}-1\right)}v_{i}$ | （7.3） |
| **文字式** | $\text{动量源项}_{i,\text{【N/m³】}}=-\text{经验系数}_{0}\times\left|\text{速度}_{\text{【m/s】}}\right|^{\text{经验系数}_{1}}=-\text{经验系数}_{0}\times\left|\text{速度}_{\text{【m/s】}}\right|^{\left(\text{经验系数}_{1}-1\right)}\times\text{速度分量}_{i,\text{【m/s】}}$ |  |

$C_0$、$C_1$ 为用户定义经验系数；幂律模型压降各向同性，$C_0$ 用 SI 单位（#L41837-#L41841）。

### Darcy 律（式7.4–7.5）

层流多孔流动压降通常正比于速度，可令 $C_2=0$；忽略对流加速度与扩散后退化为 Darcy 律（#L41845）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\nabla p=-\dfrac{\mu}{\alpha}\vec{v}$ | （7.4） |
| **文字式** | $\text{压力梯度}_{\text{【Pa/m】}}=-\dfrac{\text{动力黏度}_{\text{【Pa·s】}}}{\text{渗透率}_{\text{【m²】}}}\times\text{速度矢量}_{\text{【m/s】}}$ |  |

Fluent 在 x、y、z 三方向算出的压降为（以 x 为例，y、z 同理）（#L41849-#L41857）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta p_{x}=\sum_{j=1}^{3}\dfrac{\mu}{\alpha_{xj}}v_{j}\Delta n_{x}$ | （7.5） |
| **文字式** | $\text{压降}_{x,\text{【Pa】}}=\sum_{j=1}^{3}\dfrac{\text{动力黏度}_{\text{【Pa·s】}}}{\text{渗透率分量}_{xj,\text{【m²】}}}\times\text{速度分量}_{j,\text{【m/s】}}\times\text{介质厚度}_{x,\text{【m】}}$ |  |

$1/\alpha_{ij}$ 为式7.1 矩阵 $D$ 的元素，$v_j$ 为 x、y、z 速度分量；$\Delta n_x$、$\Delta n_y$、$\Delta n_z$ 为介质在对应方向的厚度，即模型中多孔区域的实际厚度；若模型厚度与实际不同，须对输入的 $1/\alpha_{ij}$ 作调整（#L41857-#L41859）。

### 惯性损失（式7.6–7.7）

高流速时 $C_2$ 修正惯性损失，可视为沿流向单位长度的损失系数，使压降可表为动压头的函数；对穿孔板或管束有时可去掉渗透项、只用惯性项（#L41863-#L41865）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\nabla p=-\sum_{j=1}^{3}C_{2ij}\left(\frac{1}{2}\rho v_{j}\left|v\right|\right)$ | （7.6） |
| **文字式** | $\text{压力梯度}_{\text{【Pa/m】}}=-\sum_{j=1}^{3}\text{惯性阻力系数}_{ij,\text{【1/m】}}\times\left(\frac{1}{2}\times\text{密度}_{\text{【kg/m³】}}\times\text{速度分量}_{j,\text{【m/s】}}\times\left|\text{速度}_{\text{【m/s】}}\right|\right)$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\Delta p_{x}\approx\sum_{j=1}^{3}C_{2xj}\Delta n_{x}\frac{1}{2}\rho v_{j}\left|v\right|$ | （7.7） |
| **文字式** | $\text{压降}_{x,\text{【Pa】}}\approx\sum_{j=1}^{3}\text{惯性阻力系数}_{xj,\text{【1/m】}}\times\text{介质厚度}_{x,\text{【m】}}\times\frac{1}{2}\times\text{密度}_{\text{【kg/m³】}}\times\text{速度分量}_{j,\text{【m/s】}}\times\left|\text{速度}_{\text{【m/s】}}\right|$ |  |

y、z 方向压降同式7.7 形式；$\Delta n$ 为模型定义厚度（#L41869-#L41879）。

### 相对黏度（式7.8–7.11）

粘性流中引入有效黏度考虑多孔介质对动量方程扩散项的影响（#L41883）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\mu_{e}=\mu_{r}\mu$ | （7.8） |
| **文字式** | $\text{有效黏度}_{\text{【Pa·s】}}=\text{相对黏度}\times\text{流体黏度}_{\text{【Pa·s】}}$ |  |

| 子模型 | 相对黏度公式 | 式号 | 出处 |
|:---|:---|:---:|:---|
| Brinkman Correction [26] | $\mu_r=(1-\gamma)^{-2.5}$ | （7.9） | #L41889-#L41891 |
| Einstein Formula [25] | $\mu_r=1+2.5(1-\gamma)$ | （7.10） | #L41893-#L41895 |
| Breugem Correlation [24] | $\mu_r=\frac{1}{2}(\gamma-\frac{3}{7})$ 当 $\gamma\ge\frac{3}{7}$；$\mu_r=0$ 当 $\gamma<\frac{3}{7}$ | （7.11） | #L41897-#L41899 |

$\gamma$ 为孔隙率（porosity，§7.2.3.4.2 #L41945）。式7.11 分段形式按 OCR 原样转录，符号疑有排版误差，标「OCR 待核」（#L41899）。

## 适用范围与边界

- 默认表观速度方案能较好复现整体压损，但多孔区内速度与区外相同、不能预测区内速度增大，限制模型精度（§7.2.3.2 #L41815）；需要区内真实速度时用 physical velocity 方案（见 [[Fluent多孔介质表观速度与物理速度公式差异]]）。
- 式7.1 的 $D$、$C$ 矩阵元在一般形式中为张量；简单均匀形式下才退化为对角阵（#L41829）。
- 对穿孔板/管束只用惯性项属于简化形式，原文用“sometimes can eliminate the permeability term”（#L41865）。
- 多孔力的计算基于粘性损失项与惯性损失项（式7.1、式7.2）；给定阻力系数即决定动量汇性质与多孔区受力（#L41823）。
- Eulerian 多相模型下通用多孔方法逐相应用于质量、动量、能量与其他标量方程（#L41813）。

## 相关

- [[Fluent多孔介质能量方程与有效导热系数]]
- [[Fluent多孔介质表观速度与物理速度公式差异]]
- [[Fluent多孔跃迁边界压降公式与使用要点]]
- [[Ansys Fluent User's Guide]]
