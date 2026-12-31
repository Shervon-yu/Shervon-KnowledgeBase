---
type: concept
title: Fluent非灰辐射-波段数默认值与等效截止波长
question: P-1 与 DO 的非灰模型波段数默认是多少，波段边界为什么按真空波长填写，穿过不同折射率介质时截止波长怎样换算？
description: 依据 §16.3.2 与 §16.3.5.2，非灰 Number of Bands 默认 0 即仅灰辐射，成本随波段数线性增长；波段 Start/End 以真空波长 m 给出，介质中 n1λ1=n2λ2 守恒，故折射率 n_g 的玻璃在真空等效介质的截止波长为 n_g·λ_c；覆盖全谱取 λ_min=0 且 n·λ_max·T_min≥50000。
aliases: [Number of Bands, 非灰辐射波段, 等效截止波长, n1λ1=n2λ2, 灰带模型 gray-band]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.2 Setting Up the P-1 Model with Non-Gray Radiation
    lines: "#L64810-#L64822"
  - book: Ansys Fluent User's Guide
    section: §16.3.5.2 Defining Non-Gray Radiation for the DO Model
    lines: "#L65218-#L65240"
related:
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
  - "[[FluentDO模型-角度离散与像素化设置]]"
  - "[[Fluent辐射物性-各模型需定义的系数与折射率]]"
supersedes: []
updated: 2026-12-31
---

# Fluent非灰辐射-波段数默认值与等效截止波长

## 单点结论

在 P-1 或 DO 的扩展 Radiation Model 对话框中，`Non-Gray Model` 的 `Number of Bands` **默认值为 0**，表示只建模灰辐射；填入非零波段数后对话框展开 Wavelength Intervals，每个波段填写 Name、Start、End，**波长以 m 为单位且按真空（n=1）等效介质给出**（§16.3.2 `#L64812-#L64816`；§16.3.5.2 `#L65220-#L65224`）。

## 依据与判据

- 计算成本随波段数**直接（线性）增加**，应尽量减少波段数；温度范围内吸收系数或壁面发射率实际上近似恒定时，灰 DO 模型精度损失很小；典型玻璃通常 **2–3 个波段**足够（`#L65220`）。
- 半透明界面两侧辐射**频率不变**，波长随折射率变化，满足（原文式 16.3，`#L65228-#L65230`）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $n_{1}\lambda_{1}=n_{2}\lambda_{2}$ | （16-3） |
| **文字式** | $\text{折射率}_{1}\times\text{波长}_{1}=\text{折射率}_{2}\times\text{波长}_{2}$ |  |

- 例：玻璃折射率 $n_g$、吸收系数在 $\lambda_c$ 处阶跃（$\lambda\le\lambda_c$ 为 $a_1$，$\lambda>\lambda_c$ 为 $a_2$）；真空等效介质的截止波长为 $n_g\lambda_c$，应选两个波段：`0` 到 $n_g\lambda_c$、$n_g\lambda_c$ 到 `100`（上限取大数 100 以覆盖全谱）；多材料时把所有截止波长都换算为真空等效值再划波段边界（`#L65232-#L65234`）。
- 覆盖全谱的选法：$\lambda_{\min}=0$ 且 $n\lambda_{\max}T_{\min}\ge 50000$（$T_{\min}$ 为域内预期最低温度）（`#L65238`）。
- 多波段可不等宽、可不连续（`#L65238`）。

## 非灰 DO 的方向数

- 非灰 DO：2D 解 $4N_\theta N_\phi N$ 个方向、3D 解 $8N_\theta N_\phi N$ 个方向（$N$ 为波段数）；2D 因对称只解 4 个八分域，3D 解 8 个（`#L65220`）。
- 非灰发射加权因子 $F(0\to n\lambda_2 T)-F(0\to n\lambda_1 T)$ 默认取标准 Planck 分布黑体发射因子，可用 UDF 修改（`#L64822`、`#L65240`）。

## 边界

- DO 的 WSGGM 吸收系数在所有波段取同一值、非灰每波段不能算组分相关吸收系数；每波段可给不同常数吸收系数或折射率（见 [[Fluent辐射物性-各模型需定义的系数与折射率]]）。
- 公式 (16.3) 编号沿用原文；符号为折射率与波长，单位口径原文未再展开。

## 相关

- [[Fluent辐射模型-启用入口与六种可选模型]]
- [[FluentDO模型-角度离散与像素化设置]]
- [[Fluent辐射物性-各模型需定义的系数与折射率]]
